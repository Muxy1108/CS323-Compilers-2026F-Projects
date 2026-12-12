package impl;

import java.math.BigInteger;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Function-level optimization over the restricted typed IR emitted for SPL. */
final class ScalarOptimizer {
    private static final Pattern NAME = Pattern.compile("%(?:v|merge)[0-9]+\\b");
    private static final Pattern BRANCH_TARGET = Pattern.compile("label %([^, ]+)");

    private record Edge(String from, String to) {}
    private record Fact(Long constant) {}
    private static final Fact VARIABLE = new Fact(null);

    private boolean rewriteSucceeded;
    private final Map<String, List<IrInstruction>> blocks = new LinkedHashMap<>();
    private final Map<String, Fact> facts = new HashMap<>();
    private final Set<Edge> edges = new HashSet<>();
    private final Set<String> reachable = new HashSet<>();

    static String optimize(String body) {
        var pass = new ScalarOptimizer();
        List<IrInstruction> block = null;
        for (String line : body.split("\n")) {
            String stripped = line.strip();
            if (stripped.isEmpty()) continue;
            if (stripped.endsWith(":")) {
                block = new ArrayList<>();
                pass.blocks.put(stripped.substring(0, stripped.length() - 1), block);
            } else {
                block.add(IrInstruction.parse(stripped));
            }
        }
        pass.promoteAggregateSlots();
        pass.propagate();
        pass.rewrite();
        if (pass.rewriteSucceeded) {
            pass.cleanControlFlow();
            pass.hoistLoopInvariantExpressions();
            pass.strengthReduceLoopAddresses();
            pass.eliminateCommonExpressions();
            pass.forwardBlockLoads();
        }
        return pass.removeDeadDefinitions();
    }

    private Fact value(String token) {
        if (NAME.matcher(token).matches()) return facts.get(token);
        if (token.equals("true")) return new Fact(1L);
        if (token.equals("false")) return new Fact(0L);
        try {
            return new Fact(Long.parseLong(token));
        } catch (NumberFormatException ignored) {
            return VARIABLE;
        }
    }

    private static Fact join(Fact a, Fact b) {
        if (a == null) return b;
        if (b == null || a.equals(b)) return a;
        return VARIABLE;
    }

    private void propagate() {
        reachable.add("entry");
        boolean changed;
        do {
            changed = false;
            for (var entry : blocks.entrySet()) {
                String label = entry.getKey();
                if (!reachable.contains(label)) continue;
                for (IrInstruction instruction : entry.getValue()) {
                    if (instruction.result != null) {
                        Fact old = facts.get(instruction.result);
                        Fact updated = join(old, evaluate(label, instruction));
                        if (!java.util.Objects.equals(old, updated)) {
                            facts.put(instruction.result, updated);
                            changed = true;
                        }
                    } else if (instruction.opcode == IrInstruction.Opcode.BR) {
                        for (String target : targets(instruction)) {
                            changed |= edges.add(new Edge(label, target));
                            reachable.add(target);
                        }
                    }
                }
            }
        } while (changed);
    }

    private List<String> targets(IrInstruction branch) {
        if (branch.successors.size() == 1) return branch.successors;
        String condition = branch.operands.get(0).value();
        Fact bit = value(condition);
        if (bit == null) return List.of();
        if (bit.constant == null) return branch.successors;
        return List.of(branch.successors.get(bit.constant != 0 ? 0 : 1));
    }

    private Fact evaluate(String label, IrInstruction instruction) {
        if (instruction.opcode == IrInstruction.Opcode.PHI) {
            Fact result = null;
            for (IrInstruction.PhiInput input : instruction.phiInputs) {
                if (edges.contains(new Edge(input.predecessor(), label))) {
                    result = join(result, value(input.value().value()));
                }
            }
            return result;
        }
        if (instruction.opcode == IrInstruction.Opcode.SEXT
                || instruction.opcode == IrInstruction.Opcode.TRUNC
                || instruction.opcode == IrInstruction.Opcode.ZEXT) {
            Fact operand = value(instruction.operands.get(0).value());
            if (operand == null || operand.constant == null) return operand;
            return new Fact((long) operand.constant.intValue());
        }
        if (instruction.opcode == IrInstruction.Opcode.SELECT) {
            Fact condition = value(instruction.operands.get(0).value());
            if (condition == null) return null;
            if (condition.constant == null) {
                Fact left = value(instruction.operands.get(1).value());
                Fact right = value(instruction.operands.get(2).value());
                return left == null || right == null ? null : join(left, right);
            }
            return value(instruction.operands.get(condition.constant != 0 ? 1 : 2).value());
        }
        if (!instruction.pure()
                || instruction.opcode == IrInstruction.Opcode.GEP
                || instruction.opcode == IrInstruction.Opcode.EXTRACT_VALUE
                || instruction.opcode == IrInstruction.Opcode.INSERT_VALUE) {
            return VARIABLE;
        }

        Fact a = value(instruction.operands.get(0).value());
        Fact b = value(instruction.operands.get(1).value());
        if (VARIABLE.equals(a) || VARIABLE.equals(b)) return VARIABLE;
        if (a == null || b == null) return null;
        long x = a.constant;
        long y = b.constant;
        boolean wide = instruction.type.text().equals("i64");
        if ((instruction.opcode == IrInstruction.Opcode.SDIV
                || instruction.opcode == IrInstruction.Opcode.SREM)
                && (y == 0 || (x == Integer.MIN_VALUE && y == -1))) {
            return VARIABLE;
        }
        if ((instruction.opcode == IrInstruction.Opcode.ASHR
                || instruction.opcode == IrInstruction.Opcode.LSHR)
                && (y < 0 || y >= (wide ? 64 : 32))) {
            return VARIABLE;
        }
        long result = switch (instruction.opcode) {
            case ADD -> x + y;
            case SUB -> x - y;
            case MUL -> x * y;
            case AND -> x & y;
            case ASHR -> x >> y;
            case LSHR -> wide ? x >>> y : (int) x >>> y;
            case SDIV -> x / y;
            case SREM -> x % y;
            case ICMP -> switch (instruction.predicate) {
                case "eq" -> x == y ? 1 : 0;
                case "ne" -> x != y ? 1 : 0;
                case "slt" -> x < y ? 1 : 0;
                case "sle" -> x <= y ? 1 : 0;
                case "sgt" -> x > y ? 1 : 0;
                case "sge" -> x >= y ? 1 : 0;
                default -> throw new IllegalStateException(instruction.rhs);
            };
            default -> throw new IllegalStateException(instruction.rhs);
        };
        return new Fact(wide ? result : (int) result);
    }

    private void rewrite() {
        // Unknown branch conditions can occur on undefined input paths. Keep
        // the original CFG in that case rather than guessing a successor.
        for (String label : reachable) {
            List<IrInstruction> instructions = blocks.get(label);
            IrInstruction last = instructions.get(instructions.size() - 1);
            if (last.opcode == IrInstruction.Opcode.BR && targets(last).isEmpty()) {
                return;
            }
        }
        rewriteSucceeded = true;
        blocks.keySet().retainAll(reachable);
        for (var entry : blocks.entrySet()) {
            List<IrInstruction> rewritten = new ArrayList<>();
            for (IrInstruction instruction : entry.getValue()) {
                if (instruction.result == null) {
                    if (instruction.opcode == IrInstruction.Opcode.BR) {
                        List<String> next = targets(instruction);
                        rewritten.add(next.size() == 1
                                ? IrInstruction.parse("br label %" + next.get(0))
                                : instruction.withRhs(substitute(instruction.rhs)));
                    } else {
                        rewritten.add(instruction.withRhs(substitute(instruction.rhs)));
                    }
                    continue;
                }
                if (instruction.opcode == IrInstruction.Opcode.PHI) {
                    var live = new ArrayList<IrInstruction.PhiInput>();
                    for (IrInstruction.PhiInput input : instruction.phiInputs) {
                        if (edges.contains(new Edge(input.predecessor(), entry.getKey()))) {
                            live.add(new IrInstruction.PhiInput(
                                    new IrInstruction.Operand(input.value().type(),
                                            substitute(input.value().value())),
                                    input.predecessor()));
                        }
                    }
                    rewritten.add(instruction.withPhiInputs(live));
                } else {
                    rewritten.add(instruction.withRhs(substitute(instruction.rhs)));
                }
            }
            entry.setValue(rewritten);
        }
    }

    private static List<String> successors(List<IrInstruction> instructions) {
        if (instructions.isEmpty()) return List.of();
        IrInstruction last = instructions.get(instructions.size() - 1);
        return last.opcode == IrInstruction.Opcode.BR ? last.successors : List.of();
    }

    private Map<String, Set<String>> predecessors() {
        var result = new LinkedHashMap<String, Set<String>>();
        blocks.keySet().forEach(label -> result.put(label, new HashSet<>()));
        blocks.forEach((label, instructions) ->
                successors(instructions).forEach(target -> result.get(target).add(label)));
        return result;
    }

    private void cleanControlFlow() {
        boolean changed;
        do {
            changed = simplifyPhi() || removeBlock(predecessors());
        } while (changed);
    }

    private boolean simplifyPhi() {
        for (List<IrInstruction> instructions : blocks.values()) {
            for (int i = 0; i < instructions.size(); i++) {
                IrInstruction instruction = instructions.get(i);
                if (instruction.opcode != IrInstruction.Opcode.PHI) break;
                String common = null;
                boolean same = true;
                for (IrInstruction.PhiInput input : instruction.phiInputs) {
                    String operand = input.value().value();
                    if (operand.equals(instruction.result)) continue;
                    if (common != null && !common.equals(operand)) {
                        same = false;
                        break;
                    }
                    common = operand;
                }
                if (same && common != null) {
                    instructions.remove(i);
                    replaceUses(instruction.result, common);
                    return true;
                }
            }
        }
        return false;
    }

    private void replaceUses(String name, String replacement) {
        blocks.values().forEach(instructions -> instructions.replaceAll(instruction ->
                instruction.withRhs(replaceNames(instruction.rhs, Map.of(name, replacement)))));
    }

    private boolean removeBlock(Map<String, Set<String>> predecessors) {
        for (var entry : blocks.entrySet()) {
            String label = entry.getKey();
            List<IrInstruction> instructions = entry.getValue();
            List<String> next = successors(instructions);
            if (next.size() != 1 || next.get(0).equals(label) || next.get(0).equals("entry")) continue;
            String target = next.get(0);
            List<IrInstruction> destination = blocks.get(target);
            if (predecessors.get(target).equals(Set.of(label))
                    && destination.get(0).opcode != IrInstruction.Opcode.PHI) {
                instructions.remove(instructions.size() - 1);
                instructions.addAll(destination);
                blocks.remove(target);
                successors(instructions).forEach(successor ->
                        rewritePhiPredecessor(successor, target, Set.of(label)));
                return true;
            }
            Set<String> incoming = predecessors.get(label);
            if (instructions.size() != 1 || label.equals("entry")
                    || incoming.contains(label)
                    || !java.util.Collections.disjoint(incoming, predecessors.get(target))) {
                continue;
            }
            for (String pred : incoming) {
                List<IrInstruction> source = blocks.get(pred);
                int last = source.size() - 1;
                IrInstruction terminator = source.get(last);
                source.set(last, terminator.withRhs(BRANCH_TARGET.matcher(terminator.rhs)
                        .replaceAll(match -> match.group(1).equals(label)
                                ? "label %" + target : match.group())));
            }
            rewritePhiPredecessor(target, label, incoming);
            blocks.remove(label);
            return true;
        }
        return false;
    }

    private void rewritePhiPredecessor(String block, String old, Set<String> replacements) {
        List<IrInstruction> instructions = blocks.get(block);
        for (int i = 0; i < instructions.size(); i++) {
            IrInstruction instruction = instructions.get(i);
            if (instruction.opcode != IrInstruction.Opcode.PHI) break;
            var rewritten = new ArrayList<IrInstruction.PhiInput>();
            for (IrInstruction.PhiInput input : instruction.phiInputs) {
                if (input.predecessor().equals(old)) {
                    for (String predecessor : replacements) {
                        rewritten.add(new IrInstruction.PhiInput(input.value(), predecessor));
                    }
                } else {
                    rewritten.add(input);
                }
            }
            instructions.set(i, instruction.withPhiInputs(rewritten));
        }
    }

    private void eliminateCommonExpressions() {
        var predecessors = predecessors();
        var dominators = dominators(predecessors);

        record Definition(String block, String name) {}
        var known = new HashMap<String, List<Definition>>();
        var replacements = new LinkedHashMap<String, String>();
        var order = new ArrayList<>(blocks.keySet());
        order.sort(java.util.Comparator.comparingInt(label -> dominators.get(label).size()));
        for (String label : order) {
            var instructions = blocks.get(label).listIterator();
            while (instructions.hasNext()) {
                IrInstruction original = instructions.next();
                IrInstruction instruction = original.withRhs(
                        replaceNames(original.rhs, replacements));
                instructions.set(instruction);
                String key = instruction.cseKey();
                if (key == null) continue;
                var candidates = known.computeIfAbsent(key, ignored -> new ArrayList<>());
                var previous = candidates.stream()
                        .filter(candidate -> dominators.get(label).contains(candidate.block()))
                        .findFirst();
                if (previous.isPresent()) {
                    replacements.put(instruction.result, previous.get().name());
                    instructions.remove();
                } else {
                    candidates.add(new Definition(label, instruction.result));
                }
            }
        }
        if (!replacements.isEmpty()) {
            blocks.values().forEach(instructions -> instructions.replaceAll(instruction ->
                    instruction.withRhs(replaceNames(instruction.rhs, replacements))));
        }
    }

    private Map<String, Set<String>> dominators(Map<String, Set<String>> predecessors) {
        var dominators = new HashMap<String, Set<String>>();
        for (String label : blocks.keySet()) {
            dominators.put(label, label.equals("entry")
                    ? Set.of(label) : new HashSet<>(blocks.keySet()));
        }
        boolean changed;
        do {
            changed = false;
            for (String label : blocks.keySet()) {
                if (label.equals("entry")) continue;
                var incoming = predecessors.get(label).iterator();
                var common = incoming.hasNext() ? new HashSet<>(dominators.get(incoming.next()))
                        : new HashSet<String>();
                incoming.forEachRemaining(pred -> common.retainAll(dominators.get(pred)));
                common.add(label);
                changed |= !common.equals(dominators.put(label, common));
            }
        } while (changed);
        return dominators;
    }

    private void promoteAggregateSlots() {
        while (promoteOneAggregateSlot()) {
            // Promote each independent non-escaping aggregate before scalar passes.
        }
        boolean hasScopedAllocation = blocks.entrySet().stream()
                .filter(entry -> !entry.getKey().equals("entry"))
                .flatMap(entry -> entry.getValue().stream())
                .anyMatch(instruction -> instruction.opcode == IrInstruction.Opcode.ALLOCA);
        if (!hasScopedAllocation) {
            blocks.values().forEach(block -> block.removeIf(instruction ->
                    instruction.opcode == IrInstruction.Opcode.CALL
                            && (instruction.rhs.startsWith("call ptr @llvm.stacksave.p0(")
                            || instruction.rhs.startsWith("call void @llvm.stackrestore.p0("))));
        }
    }

    private static final int MAX_SCALARIZED_ELEMENTS = 16;

    private boolean promoteOneAggregateSlot() {
        for (List<IrInstruction> instructions : blocks.values()) {
            for (IrInstruction allocation : instructions) {
                if (allocation.opcode != IrInstruction.Opcode.ALLOCA) continue;
                String type = allocation.type.text();
                if (!type.startsWith("%struct.") && !smallArray(type)) continue;
                var paths = aggregatePaths(allocation.result);
                if (promoteAggregate(allocation, paths)) return true;
            }
        }
        return false;
    }

    private static boolean smallArray(String type) {
        if (!type.startsWith("[")) return false;
        int remaining = MAX_SCALARIZED_ELEMENTS;
        while (type.startsWith("[")) {
            int separator = type.indexOf(" x ");
            BigInteger count = new BigInteger(type.substring(1, separator));
            if (count.signum() <= 0 || count.compareTo(BigInteger.valueOf(remaining)) > 0) return false;
            remaining /= count.intValue();
            type = type.substring(separator + 3, type.length() - 1);
        }
        return true;
    }

    private Map<String, List<Integer>> aggregatePaths(String root) {
        var paths = new LinkedHashMap<String, List<Integer>>();
        paths.put(root, List.of());
        boolean changed;
        do {
            changed = false;
            for (List<IrInstruction> block : blocks.values()) {
                for (IrInstruction instruction : block) {
                    if (instruction.opcode != IrInstruction.Opcode.GEP
                            || instruction.operands.size() != 3
                            || !instruction.operands.get(1).value().equals("0")
                            || paths.containsKey(instruction.result)) continue;
                    List<Integer> parent = paths.get(instruction.operands.get(0).value());
                    String indexText = instruction.operands.get(2).value();
                    if (parent == null || !isIntegerConstant(indexText)) continue;
                    long number = Long.parseLong(indexText);
                    if (number < 0 || number > Integer.MAX_VALUE) continue;
                    int index = (int) number;
                    String type = instruction.type.text();
                    if (type.startsWith("[") && BigInteger.valueOf(index).compareTo(
                            new BigInteger(type.substring(1, type.indexOf(' ')))) >= 0) continue;
                    if (!type.startsWith("[") && !type.startsWith("%struct.")) continue;
                    var path = new ArrayList<>(parent);
                    path.add(index);
                    paths.put(instruction.result, List.copyOf(path));
                    changed = true;
                }
            }
        } while (changed);
        return paths;
    }

    private static List<Integer> accessedPath(IrInstruction instruction, Map<String, List<Integer>> paths) {
        return switch (instruction.opcode) {
            case LOAD -> paths.get(instruction.operands.get(0).value());
            case STORE -> paths.get(instruction.operands.get(1).value());
            default -> null;
        };
    }

    private boolean promoteAggregate(IrInstruction allocation, Map<String, List<Integer>> paths) {
        var leaves = new LinkedHashSet<List<Integer>>();
        boolean scalar = true;
        for (List<IrInstruction> block : blocks.values()) {
            for (IrInstruction instruction : block) {
                if (instruction == allocation || (instruction.opcode == IrInstruction.Opcode.GEP
                        && paths.containsKey(instruction.result))) continue;
                List<Integer> path = accessedPath(instruction, paths);
                if (path == null) {
                    if (containsTrackedValue(instruction.rhs, paths.keySet())) return false;
                    continue;
                }
                if (instruction.opcode == IrInstruction.Opcode.STORE
                        && paths.containsKey(instruction.operands.get(0).value())) return false;
                String type = instruction.opcode == IrInstruction.Opcode.LOAD
                        ? instruction.type.text() : instruction.operands.get(0).type().text();
                scalar &= !path.isEmpty() && type.equals("i32");
                leaves.add(path);
            }
        }
        if ((!scalar && allocation.type.text().startsWith("["))
                || (scalar && leaves.size() > MAX_SCALARIZED_ELEMENTS)) return false;

        var incoming = predecessors();
        var states = new LinkedHashMap<List<Integer>, AggregateState>();
        for (List<Integer> path : scalar ? leaves : Set.of(List.<Integer>of())) {
            states.put(path, new AggregateState(scalar ? "i32" : allocation.type.text()));
        }
        int[] next = {nextValueNumber()};
        var aliases = new HashMap<String, String>();
        for (var entry : blocks.entrySet()) {
            String label = entry.getKey();
            var instructions = entry.getValue().listIterator();
            while (instructions.hasNext()) {
                IrInstruction instruction = instructions.next();
                if (instruction == allocation || (instruction.opcode == IrInstruction.Opcode.GEP
                        && paths.containsKey(instruction.result))) {
                    if (instruction == allocation) {
                        states.values().forEach(state -> state.outgoing.put(label, "undef"));
                    }
                    instructions.remove();
                    continue;
                }

                List<Integer> path = accessedPath(instruction, paths);
                if (path == null) continue;
                AggregateState state = states.get(scalar ? path : List.of());
                boolean whole = scalar || path.isEmpty();
                if (instruction.opcode == IrInstruction.Opcode.STORE && whole) {
                    state.outgoing.put(label, instruction.operands.get(0).value());
                    instructions.remove();
                    continue;
                }
                String current = state.valueAt(label, incoming, next);
                if (instruction.opcode == IrInstruction.Opcode.LOAD && whole) {
                    aliases.put(instruction.result, current);
                    instructions.remove();
                    continue;
                }

                String indices = path.stream().map(String::valueOf)
                        .collect(java.util.stream.Collectors.joining(", "));
                if (instruction.opcode == IrInstruction.Opcode.STORE) {
                    var value = instruction.operands.get(0);
                    String name = "%v" + next[0]++;
                    instructions.set(IrInstruction.parse(name + " = insertvalue " + state.type
                            + " " + current + ", " + value.type().text() + " " + value.value() + ", " + indices));
                    state.outgoing.put(label, name);
                } else {
                    instructions.set(IrInstruction.parse(instruction.result + " = extractvalue "
                            + state.type + " " + current + ", " + indices));
                }
            }
        }
        for (AggregateState state : states.values()) {
            var pending = new ArrayDeque<>(state.inputs.keySet());
            while (!pending.isEmpty()) {
                String label = pending.removeFirst();
                var operands = new java.util.StringJoiner(", ");
                for (String predecessor : incoming.get(label)) {
                    if (!state.outgoing.containsKey(predecessor) && !state.inputs.containsKey(predecessor)
                            && !incoming.get(predecessor).isEmpty()) pending.add(predecessor);
                    operands.add("[ " + state.valueAt(predecessor, incoming, next)
                            + ", %" + predecessor + " ]");
                }
                blocks.get(label).add(0, IrInstruction.parse(state.inputs.get(label)
                        + " = phi " + state.type + " " + operands));
            }
        }
        for (var alias : aliases.entrySet()) {
            String value = alias.getValue();
            while (aliases.containsKey(value)) value = aliases.get(value);
            alias.setValue(value);
        }
        blocks.values().forEach(instructions -> instructions.replaceAll(
                instruction -> instruction.withRhs(replaceNames(instruction.rhs, aliases))));
        return true;
    }

    private static final class AggregateState {
        final String type;
        final Map<String, String> outgoing = new HashMap<>();
        final Map<String, String> inputs = new LinkedHashMap<>();

        AggregateState(String type) {
            this.type = type;
        }

        String valueAt(String block, Map<String, Set<String>> predecessors, int[] next) {
            String value = outgoing.get(block);
            if (value != null) return value;
            if (predecessors.get(block).isEmpty()) return "undef";
            return inputs.computeIfAbsent(block, key -> "%v" + next[0]++);
        }
    }

    private static boolean containsTrackedValue(String text, Set<String> names) {
        Matcher matcher = NAME.matcher(text);
        while (matcher.find()) {
            if (names.contains(matcher.group())) return true;
        }
        return false;
    }

    private void hoistLoopInvariantExpressions() {
        var predecessors = predecessors();
        var dominators = dominators(predecessors);
        boolean moved;
        do {
            moved = false;
            var definitions = new HashMap<String, String>();
            var instructionsByName = new HashMap<String, IrInstruction>();
            blocks.forEach((label, instructions) -> instructions.stream()
                    .filter(instruction -> instruction.result != null)
                    .forEach(instruction -> {
                        definitions.put(instruction.result, label);
                        instructionsByName.put(instruction.result, instruction);
                    }));

            for (var entry : blocks.entrySet()) {
                String latch = entry.getKey();
                for (String header : successors(entry.getValue())) {
                    if (!dominators.get(latch).contains(header)) continue;
                    Set<String> loop = naturalLoop(header, latch, predecessors);
                    var outside = new HashSet<>(predecessors.get(header));
                    outside.removeAll(loop);
                    if (outside.size() != 1) continue;
                    String preheaderLabel = outside.iterator().next();
                    List<IrInstruction> preheader = blocks.get(preheaderLabel);
                    List<IrInstruction> candidates = new ArrayList<>();
                    for (String label : blocks.keySet()) {
                        // Hoist only expressions executed on every loop iteration.
                        // Moving work out of a cold conditional branch can increase cost.
                        if (!loop.contains(label) || !dominators.get(latch).contains(label)) continue;
                        List<IrInstruction> instructions = blocks.get(label);
                        for (int i = 0; i < instructions.size(); i++) {
                            IrInstruction instruction = instructions.get(i);
                            if (!safeToHoist(instruction, loop, instructionsByName)
                                    || referencesLoopDefinition(instruction, loop, definitions)) {
                                continue;
                            }
                            instructions.remove(i--);
                            candidates.add(instruction);
                        }
                    }
                    if (!candidates.isEmpty()) {
                        preheader.addAll(preheader.size() - 1, candidates);
                        moved = true;
                        break;
                    }
                }
                if (moved) break;
            }
        } while (moved);
    }

    private static Set<String> naturalLoop(String header, String latch,
                                           Map<String, Set<String>> predecessors) {
        var loop = new HashSet<String>();
        var pending = new ArrayDeque<String>();
        pending.add(latch);
        while (!pending.isEmpty()) {
            String block = pending.removeFirst();
            if (!loop.add(block)) continue;
            if (!block.equals(header)) predecessors.get(block).forEach(pending::addLast);
        }
        loop.add(header);
        return loop;
    }

    private boolean safeToHoist(IrInstruction instruction, Set<String> loop,
                                Map<String, IrInstruction> instructionsByName) {
        if (instruction.result == null) return false;
        if (instruction.opcode == IrInstruction.Opcode.LOAD) {
            return loadIsIndependentOfLoopWrites(instruction, loop, instructionsByName);
        }
        return switch (instruction.opcode) {
            case GEP, EXTRACT_VALUE, INSERT_VALUE, ADD, SUB, MUL, AND, ASHR, LSHR,
                    ICMP, SEXT, ZEXT, TRUNC, SELECT -> true;
            default -> false;
        };
    }

    private boolean loadIsIndependentOfLoopWrites(
            IrInstruction load, Set<String> loop,
            Map<String, IrInstruction> instructionsByName) {
        MemoryLocation location = memoryLocation(load.operands.get(0).value(), instructionsByName);
        if (location.root == null) return false;
        for (String label : loop) {
            for (IrInstruction instruction : blocks.get(label)) {
                if (instruction.opcode == IrInstruction.Opcode.CALL) {
                    return false;
                }
                if (instruction.opcode != IrInstruction.Opcode.STORE) continue;
                if (location.mayOverlap(memoryLocation(instruction.operands.get(1).value(),
                        instructionsByName))) {
                    return false;
                }
            }
        }
        return true;
    }

    private record MemoryLocation(String root, List<Subobject> path) {
        boolean mayOverlap(MemoryLocation other) {
            return root == null || other.root == null
                    || (root.equals(other.root) && !disjointSubobjects(path, other.path));
        }
    }

    private record AvailableLoad(MemoryLocation location, String value) {}

    private static MemoryLocation memoryLocation(String pointer,
                                                 Map<String, IrInstruction> definitions) {
        String root = pointerRoot(pointer, definitions, new HashSet<>());
        return new MemoryLocation(root, root == null ? List.of() : subobjectPath(pointer, root, definitions));
    }

    private void forwardBlockLoads() {
        var definitions = new HashMap<String, IrInstruction>();
        for (List<IrInstruction> block : blocks.values()) {
            for (IrInstruction instruction : block) {
                if (instruction.result != null) definitions.put(instruction.result, instruction);
            }
        }
        var replacements = new HashMap<String, String>();
        for (List<IrInstruction> block : blocks.values()) {
            var available = new HashMap<String, AvailableLoad>();
            var instructions = block.listIterator();
            while (instructions.hasNext()) {
                IrInstruction instruction = instructions.next();
                switch (instruction.opcode) {
                    case LOAD -> {
                        if (!instruction.type.text().equals("i32")) continue;
                        String pointer = instruction.operands.get(0).value();
                        AvailableLoad previous = available.get(pointer);
                        if (previous == null) {
                            available.put(pointer, new AvailableLoad(
                                    memoryLocation(pointer, definitions), instruction.result));
                        } else {
                            replacements.put(instruction.result, previous.value);
                            instructions.remove();
                        }
                    }
                    case STORE -> {
                        String pointer = instruction.operands.get(1).value();
                        MemoryLocation write = memoryLocation(pointer, definitions);
                        available.values().removeIf(load -> write.mayOverlap(load.location));
                        IrInstruction.Operand operand = instruction.operands.get(0);
                        if (operand.type().text().equals("i32")) {
                            String value = replacements.getOrDefault(operand.value(), operand.value());
                            available.put(pointer, new AvailableLoad(write, value));
                        }
                    }
                    case CALL, OTHER -> available.clear();
                    default -> { }
                }
            }
        }
        if (!replacements.isEmpty()) {
            // Blocks are stored in emission order. A forwarded value can
            // itself be replaced later when visiting a dominating block.
            for (var entry : replacements.entrySet()) {
                String value = entry.getValue();
                while (replacements.containsKey(value)) value = replacements.get(value);
                entry.setValue(value);
            }
            blocks.values().forEach(block -> block.replaceAll(instruction ->
                    instruction.withRhs(replaceNames(instruction.rhs, replacements))));
        }
    }

    private record Subobject(String parentType, int index) {}

    // Only follow SPL's typed, zero-base GEPs. Each step must stay inside
    // its parent so a different field or element proves disjoint storage.
    private static List<Subobject> subobjectPath(String pointer, String root,
                                                Map<String, IrInstruction> definitions) {
        var path = new ArrayList<Subobject>();
        while (!pointer.equals(root)) {
            IrInstruction address = definitions.get(pointer);
            if (address == null || address.opcode != IrInstruction.Opcode.GEP
                    || address.operands.size() != 3
                    || !address.operands.get(1).value().equals("0")) return List.of();
            String type = address.type.text();
            String indexText = address.operands.get(2).value();
            try {
                int index = Integer.parseInt(indexText);
                if (index < 0) return List.of();
                if (type.startsWith("[")) {
                    int length = Integer.parseInt(type.substring(1, type.indexOf(' ')));
                    if (index >= length) return List.of();
                } else if (!type.startsWith("%struct.")) {
                    return List.of();
                }
                path.add(new Subobject(type, index));
            } catch (NumberFormatException ignored) {
                return List.of();
            }
            pointer = address.operands.get(0).value();
        }
        java.util.Collections.reverse(path);
        return path;
    }

    private static boolean disjointSubobjects(List<Subobject> left, List<Subobject> right) {
        for (int i = 0; i < Math.min(left.size(), right.size()); i++) {
            Subobject a = left.get(i);
            Subobject b = right.get(i);
            if (!a.parentType.equals(b.parentType)) return false;
            if (a.index != b.index) return true;
        }
        return false; // Identical paths and ancestor/descendant paths may overlap.
    }

    private static String pointerRoot(String pointer, Map<String, IrInstruction> instructionsByName,
                                      Set<String> visiting) {
        if (pointer.startsWith("@")) return pointer;
        if (!visiting.add(pointer)) return null;
        IrInstruction definition = instructionsByName.get(pointer);
        if (definition == null) return null;
        String root = switch (definition.opcode) {
            case ALLOCA -> definition.result;
            case GEP -> pointerRoot(definition.operands.get(0).value(),
                    instructionsByName, visiting);
            case PHI -> {
                String common = null;
                for (IrInstruction.PhiInput input : definition.phiInputs) {
                    String inputRoot = pointerRoot(input.value().value(), instructionsByName, visiting);
                    if (inputRoot == null || (common != null && !common.equals(inputRoot))) {
                        yield null;
                    }
                    common = inputRoot;
                }
                yield common;
            }
            default -> null;
        };
        visiting.remove(pointer);
        return root;
    }

    private static boolean referencesLoopDefinition(IrInstruction instruction,
                                                    Set<String> loop,
                                                    Map<String, String> definitions) {
        // Phi nodes can carry the induction variable and must remain in place.
        if (instruction.opcode == IrInstruction.Opcode.PHI) return true;
        for (IrInstruction.Operand operand : instruction.operands) {
            Matcher names = NAME.matcher(operand.value());
            while (names.find()) {
                if (loop.contains(definitions.get(names.group()))) return true;
            }
        }
        return false;
    }

    private record LoopInfo(String header, String latch, Set<String> blocks,
                            String preheader) {}

    private record AddressInduction(String block, IrInstruction address,
                                    String indexValue, String indexPhi,
                                    String initialIndex, int offset,
                                    String recurrenceBlock, String step,
                                    String pointeeType) {}
    private record AffineIndex(String phi, int offset) {}

    private void strengthReduceLoopAddresses() {
        var predecessors = predecessors();
        var dominators = dominators(predecessors);
        for (LoopInfo loop : findNaturalLoops(predecessors, dominators)) {
            var definitions = new HashMap<String, Definition>();
            blocks.forEach((label, instructions) -> instructions.stream()
                    .filter(instruction -> instruction.result != null)
                    .forEach(instruction -> definitions.put(instruction.result,
                            new Definition(label, instruction))));

            var candidates = new ArrayList<AddressInduction>();
            for (String label : loop.blocks) {
                if (!dominators.get(loop.latch).contains(label)) continue;
                for (IrInstruction instruction : blocks.get(label)) {
                    if (instruction.opcode != IrInstruction.Opcode.GEP
                            || instruction.operands.size() != 3) {
                        continue;
                    }
                    // The seed GEP is emitted in the preheader. A nested indexing
                    // step can depend on a row address computed inside this loop.
                    String base = instruction.operands.get(0).value();
                    Definition baseDefinition = definitions.get(base);
                    if (baseDefinition != null
                            && (loop.blocks.contains(baseDefinition.block)
                            || !dominators.get(loop.preheader).contains(baseDefinition.block))) {
                        continue;
                    }
                    String indexValue = instruction.operands.get(2).value();
                    AffineIndex affine = affineIndex(indexValue, loop.header, definitions);
                    if (affine == null) continue;
                    String indexPhi = affine.phi();
                    Definition indexDefinition = definitions.get(indexPhi);
                    if (indexDefinition == null
                            || indexDefinition.instruction.opcode != IrInstruction.Opcode.PHI) {
                        continue;
                    }
                    var phiInputs = indexDefinition.instruction.phiInputs;
                    if (phiInputs.size() != 2) continue;
                    String initial = null;
                    String next = null;
                    for (IrInstruction.PhiInput input : phiInputs) {
                        if (input.predecessor().equals(loop.preheader)) {
                            initial = input.value().value();
                        } else if (input.predecessor().equals(loop.latch)) {
                            next = input.value().value();
                        }
                    }
                    if (initial == null || next == null) continue;
                    Definition recurrence = definitions.get(next);
                    if (recurrence == null
                            || !loop.blocks.contains(recurrence.block)
                            || (recurrence.instruction.opcode != IrInstruction.Opcode.ADD
                            && recurrence.instruction.opcode != IrInstruction.Opcode.SUB)) {
                        continue;
                    }
                    var operands = recurrence.instruction.operands;
                    String step = null;
                    if (operands.get(0).value().equals(indexPhi)) {
                        step = operands.get(1).value();
                    } else if (recurrence.instruction.opcode == IrInstruction.Opcode.ADD
                            && operands.get(1).value().equals(indexPhi)) {
                        step = operands.get(0).value();
                    }
                    if (!isIntegerConstant(step)) continue;
                    String pointeeType = arrayElementType(instruction.type.text());
                    if (pointeeType == null
                            || !instruction.operands.get(1).value().equals("0")) {
                        continue;
                    }
                    if (recurrence.instruction.opcode == IrInstruction.Opcode.SUB) {
                        step = negateInteger(step);
                    }
                    candidates.add(new AddressInduction(label, instruction, indexValue, indexPhi,
                            initial, affine.offset(), recurrence.block, step, pointeeType));
                }
            }
            if (!candidates.isEmpty()) {
                applyAddressInduction(loop, candidates);
            }
        }
    }

    private record Definition(String block, IrInstruction instruction) {}

    private static AffineIndex affineIndex(String value, String header,
                                           Map<String, Definition> definitions) {
        Definition definition = definitions.get(value);
        if (definition == null) return null;
        if (definition.block.equals(header)
                && definition.instruction.opcode == IrInstruction.Opcode.PHI) {
            return new AffineIndex(value, 0);
        }
        if (definition.instruction.opcode != IrInstruction.Opcode.ADD
                && definition.instruction.opcode != IrInstruction.Opcode.SUB) {
            return null;
        }
        var operands = definition.instruction.operands;
        Definition left = definitions.get(operands.get(0).value());
        Definition right = definitions.get(operands.get(1).value());
        boolean leftPhi = left != null && left.block.equals(header)
                && left.instruction.opcode == IrInstruction.Opcode.PHI;
        boolean rightPhi = right != null && right.block.equals(header)
                && right.instruction.opcode == IrInstruction.Opcode.PHI;
        if (leftPhi && isIntegerConstant(operands.get(1).value())) {
            int offset = Integer.parseInt(operands.get(1).value());
            return new AffineIndex(operands.get(0).value(),
                    definition.instruction.opcode == IrInstruction.Opcode.SUB ? -offset : offset);
        }
        if (definition.instruction.opcode == IrInstruction.Opcode.ADD
                && rightPhi && isIntegerConstant(operands.get(0).value())) {
            return new AffineIndex(operands.get(1).value(),
                    Integer.parseInt(operands.get(0).value()));
        }
        return null;
    }

    private List<LoopInfo> findNaturalLoops(Map<String, Set<String>> predecessors,
                                            Map<String, Set<String>> dominators) {
        var loops = new ArrayList<LoopInfo>();
        for (var entry : blocks.entrySet()) {
            String latch = entry.getKey();
            for (String header : successors(entry.getValue())) {
                if (!dominators.get(latch).contains(header)) continue;
                Set<String> loop = naturalLoop(header, latch, predecessors);
                var outside = new HashSet<>(predecessors.get(header));
                outside.removeAll(loop);
                if (outside.size() == 1) {
                    loops.add(new LoopInfo(header, latch, loop, outside.iterator().next()));
                }
            }
        }
        return loops;
    }

    private void applyAddressInduction(LoopInfo loop, List<AddressInduction> candidates) {
        int next = nextValueNumber();
        List<IrInstruction> preheader = blocks.get(loop.preheader);
        List<IrInstruction> header = blocks.get(loop.header);
        List<IrInstruction> latch = blocks.get(loop.latch);
        var initials = new ArrayList<IrInstruction>();
        var phis = new ArrayList<IrInstruction>();
        var increments = new ArrayList<IrInstruction>();
        var initialPointers = new HashMap<String, String>();
        var nextPointers = new HashMap<String, String>();
        for (AddressInduction candidate : candidates) {
            String initialAddressIndex = candidate.initialIndex();
            if (candidate.offset() != 0) {
                initialAddressIndex = "%v" + next++;
                initials.add(IrInstruction.parse(initialAddressIndex + " = "
                        + (candidate.offset() < 0 ? "sub" : "add") + " i32 "
                        + candidate.initialIndex() + ", " + Math.abs(candidate.offset())));
            }
            String initial = "%v" + next++;
            String pointerPhi = "%v" + next++;
            String pointerNext = "%v" + next++;
            initialPointers.putIfAbsent(candidate.indexPhi(), initial);
            nextPointers.putIfAbsent(candidate.indexPhi(), pointerNext);
            String initialRhs = replaceNames(candidate.address().rhs,
                    Map.of(candidate.indexValue(), initialAddressIndex));
            initials.add(IrInstruction.parse(initial + " = " + initialRhs));
            phis.add(IrInstruction.parse(pointerPhi + " = phi ptr [ " + initial
                    + ", %" + loop.preheader() + " ], [ " + pointerNext + ", %"
                    + loop.latch() + " ]"));
            increments.add(IrInstruction.parse(pointerNext + " = getelementptr "
                    + candidate.pointeeType() + ", ptr " + pointerPhi + ", i32 "
                    + candidate.step()));
            blocks.get(candidate.block()).remove(candidate.address());
            replaceUsesInLoop(loop.blocks, candidate.address().result, pointerPhi);
        }
        preheader.addAll(preheader.size() - 1, initials);
        int phiEnd = 0;
        while (phiEnd < header.size()
                && header.get(phiEnd).opcode == IrInstruction.Opcode.PHI) {
            phiEnd++;
        }
        header.addAll(phiEnd, phis);
        latch.addAll(latch.size() - 1, increments);
        replacePointerTermination(loop, candidates, initialPointers, nextPointers, next);
    }

    private void replacePointerTermination(LoopInfo loop,
                                           List<AddressInduction> candidates,
                                           Map<String, String> initialPointers,
                                           Map<String, String> nextPointers,
                                           int nextValue) {
        AddressInduction candidate = candidates.stream()
                .filter(item -> item.step().equals("1") && isIntegerConstant(item.initialIndex()))
                .findFirst().orElse(null);
        if (candidate == null) return;

        var definitions = new HashMap<String, Definition>();
        blocks.forEach((label, instructions) -> instructions.stream()
                .filter(instruction -> instruction.result != null)
                .forEach(instruction -> definitions.put(instruction.result,
                        new Definition(label, instruction))));
        Definition index = definitions.get(candidate.indexPhi());
        String nextIndex = index == null ? null : index.instruction.phiInputs.stream()
                .filter(input -> input.predecessor().equals(loop.latch()))
                .map(input -> input.value().value()).findFirst().orElse(null);
        String predicate = "slt";
        Definition condition = null;
        for (String label : loop.blocks) {
            for (IrInstruction instruction : blocks.get(label)) {
                if (instruction.opcode == IrInstruction.Opcode.ICMP
                        && instruction.predicate.equals(predicate)
                        && instruction.operands.get(0).value().equals(nextIndex)) {
                    condition = new Definition(label, instruction);
                }
            }
        }
        if (condition == null) return;
        if (!condition.block.equals(loop.latch)) return;
        String limit = condition.instruction.operands.get(1).value();
        Definition limitDefinition = definitions.get(limit);
        if (limitDefinition != null && loop.blocks.contains(limitDefinition.block)) return;

        String endPointer = "%v" + nextValue++;
        String pointerCondition = "%v" + nextValue++;
        String endOffset = limit;
        List<IrInstruction> preheader = blocks.get(loop.preheader());
        List<IrInstruction> latch = blocks.get(loop.latch());
        int initial = Integer.parseInt(candidate.initialIndex());
        if (initial != 0) {
            String difference = "%v" + nextValue++;
            preheader.add(preheader.size() - 1, IrInstruction.parse(difference
                    + " = sub i32 " + limit + ", " + initial));
            endOffset = difference;
        }
        preheader.add(preheader.size() - 1, IrInstruction.parse(endPointer
                + " = getelementptr " + candidate.pointeeType() + ", ptr "
                + initialPointers.get(candidate.indexPhi()) + ", i32 " + endOffset));
        latch.add(latch.size() - 1, IrInstruction.parse(pointerCondition
                + " = icmp ne ptr " + nextPointers.get(candidate.indexPhi())
                + ", " + endPointer));
        replaceUsesInLoop(loop.blocks, condition.instruction.result, pointerCondition);
    }

    private void replaceUsesInLoop(Set<String> loop, String oldName, String newName) {
        for (String label : loop) {
            List<IrInstruction> instructions = blocks.get(label);
            instructions.replaceAll(instruction ->
                    instruction.withRhs(replaceNames(instruction.rhs, Map.of(oldName, newName))));
        }
    }

    private int nextValueNumber() {
        int highest = 0;
        Pattern valueName = Pattern.compile("%v([0-9]+)");
        for (List<IrInstruction> instructions : blocks.values()) {
            for (IrInstruction instruction : instructions) {
                Matcher matcher = valueName.matcher(instruction.rhs);
                while (matcher.find()) {
                    highest = Math.max(highest, Integer.parseInt(matcher.group(1)));
                }
                if (instruction.result != null) {
                    matcher = valueName.matcher(instruction.result);
                    if (matcher.matches()) {
                        highest = Math.max(highest, Integer.parseInt(matcher.group(1)));
                    }
                }
            }
        }
        return highest + 1;
    }

    private static boolean isIntegerConstant(String value) {
        if (value == null) return false;
        try {
            Long.parseLong(value);
            return true;
        } catch (NumberFormatException ignored) {
            return false;
        }
    }

    private static String negateInteger(String value) {
        long number = Long.parseLong(value);
        return Long.toString(number == Long.MIN_VALUE ? number : -number);
    }

    private static String arrayElementType(String type) {
        if (!type.startsWith("[") || !type.endsWith("]")) return null;
        int separator = type.indexOf(" x ");
        return separator < 0 ? null : type.substring(separator + 3, type.length() - 1).strip();
    }

    private String substitute(String text) {
        return NAME.matcher(text).replaceAll(match -> {
            Fact fact = facts.get(match.group());
            return fact == null || fact.constant == null
                    ? Matcher.quoteReplacement(match.group())
                    : fact.constant.toString();
        });
    }

    private static String replaceNames(String text, Map<String, String> replacements) {
        if (replacements.isEmpty()) return text;
        return NAME.matcher(text).replaceAll(match ->
                Matcher.quoteReplacement(replacements.getOrDefault(match.group(), match.group())));
    }

    private String removeDeadDefinitions() {
        var definitions = new HashMap<String, IrInstruction>();
        var pending = new ArrayDeque<String>();
        for (List<IrInstruction> block : blocks.values()) {
            for (IrInstruction instruction : block) {
                if (instruction.result != null && instruction.pure()) {
                    definitions.put(instruction.result, instruction);
                } else {
                    pending.add(instruction.rhs);
                }
            }
        }
        var live = new HashSet<String>();
        while (!pending.isEmpty()) {
            var tokens = NAME.matcher(pending.removeFirst());
            while (tokens.find()) {
                String name = tokens.group();
                IrInstruction definition = definitions.get(name);
                if (definition != null && live.add(name)) {
                    pending.add(definition.rhs);
                }
            }
        }
        var output = new StringBuilder();
        blocks.forEach((label, instructions) -> {
            output.append(label).append(":\n");
            for (IrInstruction instruction : instructions) {
                if (instruction.result == null
                        || !definitions.containsKey(instruction.result)
                        || live.contains(instruction.result)) {
                    output.append("  ");
                    if (instruction.result != null) {
                        output.append(instruction.result).append(" = ");
                    }
                    output.append(instruction.rhs).append('\n');
                }
            }
        });
        return output.toString();
    }
}
