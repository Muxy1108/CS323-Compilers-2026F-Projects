package impl;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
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
            pass.versionAffineOffsetLoop();
            pass.strengthReduceLoopAddresses();
            pass.eliminateCommonExpressions();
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
            boolean scopedAllocation = label.equals("entry") && destination.stream()
                    .anyMatch(instruction -> instruction.opcode == IrInstruction.Opcode.ALLOCA);
            if (!scopedAllocation && predecessors.get(target).equals(Set.of(label))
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
    }

    private boolean promoteOneAggregateSlot() {
        List<IrInstruction> entry = blocks.get("entry");
        if (entry == null) return false;
        for (int allocationIndex = 0; allocationIndex < entry.size(); allocationIndex++) {
            IrInstruction allocation = entry.get(allocationIndex);
            if (allocation.opcode != IrInstruction.Opcode.ALLOCA
                    || !allocation.type.text().startsWith("%struct.")) {
                continue;
            }

            var paths = new HashMap<String, List<Integer>>();
            paths.put(allocation.result, List.of());
            boolean changed;
            do {
                changed = false;
                for (IrInstruction instruction : entry) {
                    if (instruction.opcode != IrInstruction.Opcode.GEP
                            || !typedSubobject(instruction)
                            || paths.containsKey(instruction.result)
                            || !paths.containsKey(instruction.operands.get(0).value())) {
                        continue;
                    }
                    var path = new ArrayList<>(paths.get(instruction.operands.get(0).value()));
                    path.add(Integer.parseInt(instruction.operands.get(2).value()));
                    paths.put(instruction.result, List.copyOf(path));
                    changed = true;
                }
            } while (changed);

            if (escapesAggregateSlot(allocation.result, paths)) continue;

            int nextValue = nextValueNumber();
            var aliases = new LinkedHashMap<String, String>();
            String aggregate = "undef";
            int lastStore = -1;
            int firstAggregateLoad = Integer.MAX_VALUE;
            for (int i = 0; i < entry.size(); i++) {
                IrInstruction instruction = entry.get(i);
                if (instruction.opcode == IrInstruction.Opcode.STORE
                        && paths.containsKey(instruction.operands.get(1).value())) {
                    lastStore = Math.max(lastStore, i);
                } else if (instruction.opcode == IrInstruction.Opcode.LOAD
                        && paths.containsKey(instruction.operands.get(0).value())
                        && instruction.type.text().startsWith("%struct.")) {
                    firstAggregateLoad = Math.min(firstAggregateLoad, i);
                }
            }
            if (firstAggregateLoad < lastStore) continue;

            for (int i = 0; i < entry.size(); ) {
                IrInstruction instruction = entry.get(i);
                if (instruction == allocation
                        || (instruction.opcode == IrInstruction.Opcode.GEP
                        && paths.containsKey(instruction.result))) {
                    entry.remove(i);
                    continue;
                }
                if (instruction.opcode == IrInstruction.Opcode.STORE
                        && paths.containsKey(instruction.operands.get(1).value())) {
                    String path = instruction.operands.get(1).value();
                    List<Integer> indices = paths.get(path);
                    String value = instruction.operands.get(0).value();
                    if (indices.isEmpty()) {
                        aggregate = aliases.getOrDefault(value, value);
                        entry.remove(i);
                        continue;
                    }
                    String name = "%v" + nextValue++;
                    String rhs = "insertvalue " + allocation.type.text() + " " + aggregate
                            + ", " + instruction.operands.get(0).type().text() + " " + value
                            + ", " + indices.stream().map(String::valueOf)
                            .collect(java.util.stream.Collectors.joining(", "));
                    entry.set(i, IrInstruction.parse(name + " = " + rhs));
                    aggregate = name;
                    i++;
                    continue;
                }
                if (instruction.opcode == IrInstruction.Opcode.LOAD
                        && paths.containsKey(instruction.operands.get(0).value())) {
                    List<Integer> indices = paths.get(instruction.operands.get(0).value());
                    if (indices.isEmpty()) {
                        aliases.put(instruction.result, aggregate);
                        entry.remove(i);
                        continue;
                    }
                    String name = "%v" + nextValue++;
                    String rhs = "extractvalue " + allocation.type.text() + " "
                            + aggregate + ", " + indices.stream().map(String::valueOf)
                            .collect(java.util.stream.Collectors.joining(", "));
                    entry.set(i, IrInstruction.parse(name + " = " + rhs));
                    aliases.put(instruction.result, name);
                    i++;
                    continue;
                }
                i++;
            }
            if (!aliases.isEmpty()) {
                blocks.values().forEach(instructions -> instructions.replaceAll(instruction ->
                        instruction.withRhs(replaceNames(instruction.rhs, aliases))));
            }
            return true;
        }
        return false;
    }

    private boolean escapesAggregateSlot(String allocation, Map<String, List<Integer>> paths) {
        for (var entry : blocks.entrySet()) {
            for (IrInstruction instruction : entry.getValue()) {
                if (!entry.getKey().equals("entry") && containsTrackedValue(
                        instruction.rhs, paths.keySet())) {
                    return true;
                }
                if (instruction.opcode == IrInstruction.Opcode.ALLOCA
                        || instruction.opcode == IrInstruction.Opcode.GEP
                        || instruction.opcode == IrInstruction.Opcode.STORE
                        || instruction.opcode == IrInstruction.Opcode.LOAD) {
                    if (instruction.opcode == IrInstruction.Opcode.GEP
                            && paths.containsKey(instruction.result)) {
                        continue;
                    }
                    if (instruction.opcode == IrInstruction.Opcode.STORE
                            && paths.containsKey(instruction.operands.get(1).value())
                            && !paths.containsKey(instruction.operands.get(0).value())) {
                        continue;
                    }
                    if (instruction.opcode == IrInstruction.Opcode.LOAD
                            && paths.containsKey(instruction.operands.get(0).value())) {
                        continue;
                    }
                }
                if (containsTrackedValue(instruction.rhs, paths.keySet())) {
                    return true;
                }
            }
        }
        return !paths.containsKey(allocation);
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
                        boolean loadMustExecute = label.equals(header)
                                && successors(preheader).equals(List.of(header));
                        for (int i = 0; i < instructions.size(); i++) {
                            IrInstruction instruction = instructions.get(i);
                            if (!safeToHoist(instruction, loop, instructionsByName, loadMustExecute)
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
                                Map<String, IrInstruction> instructionsByName,
                                boolean loadMustExecute) {
        if (instruction.result == null) return false;
        if (instruction.opcode == IrInstruction.Opcode.LOAD) {
            return (loadMustExecute || dereferenceable(instruction.operands.get(0).value(),
                    instructionsByName)) && loadIsIndependentOfLoopWrites(instruction, loop, instructionsByName);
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
        String loadRoot = pointerRoot(load.operands.get(0).value(), instructionsByName, new HashSet<>());
        if (loadRoot == null) return false;
        for (String label : loop) {
            for (IrInstruction instruction : blocks.get(label)) {
                if (instruction.opcode == IrInstruction.Opcode.CALL
                        || instruction.opcode == IrInstruction.Opcode.OTHER) {
                    return false;
                }
                if (instruction.opcode != IrInstruction.Opcode.STORE) continue;
                String storeRoot = pointerRoot(instruction.operands.get(1).value(),
                        instructionsByName, new HashSet<>());
                if (storeRoot == null || storeRoot.equals(loadRoot)) {
                    return false;
                }
            }
        }
        return true;
    }

    private static boolean typedSubobject(IrInstruction address) {
        if (address.operands.size() != 3 || !address.operands.get(1).value().equals("0")) {
            return false;
        }
        Integer index = intConstant(address.operands.get(2).value());
        if (index == null || index < 0) return false;
        String parent = address.type.text();
        if (parent.startsWith("%struct.")) return true;
        return parent.startsWith("[") && java.math.BigInteger.valueOf(index)
                .compareTo(new java.math.BigInteger(parent.substring(1, parent.indexOf(' ')))) < 0;
    }

    private static boolean dereferenceable(String pointer, Map<String, IrInstruction> definitions) {
        while (!pointer.startsWith("@")) {
            IrInstruction instruction = definitions.get(pointer);
            if (instruction == null) return false;
            if (instruction.opcode == IrInstruction.Opcode.ALLOCA) return true;
            if (instruction.opcode != IrInstruction.Opcode.GEP || !typedSubobject(instruction)) {
                return false;
            }
            pointer = instruction.operands.get(0).value();
        }
        return true;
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

    private record AddressInduction(IrInstruction address, String indexValue,
                                    String initialIndex, long offset, long step,
                                    String pointeeType, String pointerLimit) {}
    private record AffineIndex(String phi, long offset) {}
    private record Induction(String initial, long min, long max, long step, String pointerLimit) {}
    private record Definition(String block, IrInstruction instruction) {}
    private record PointerExit(AddressInduction induction, String initial, String next) {}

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
            for (String label : blocks.keySet()) {
                if (!loop.blocks.contains(label) || !dominators.get(loop.latch).contains(label)) continue;
                for (IrInstruction instruction : blocks.get(label)) {
                    if (instruction.opcode != IrInstruction.Opcode.GEP
                            || instruction.operands.size() != 3
                            || !instruction.operands.get(1).value().equals("0")
                            || !instruction.operands.get(2).type().text().equals("i32")) continue;
                    String pointeeType = arrayElementType(instruction.type.text());
                    String indexValue = instruction.operands.get(2).value();
                    AffineIndex affine = affineIndex(indexValue, loop.header, definitions);
                    if (pointeeType == null || affine == null
                            || !availableAt(instruction.operands.get(0).value(), loop.preheader,
                                    dominators, definitions)) continue;

                    Induction induction = proveInduction(loop, affine.phi, predecessors, dominators, definitions);
                    if (induction == null || !fitsInt(induction.min + affine.offset)
                            || !fitsInt(induction.max + affine.offset)) continue;
                    candidates.add(new AddressInduction(instruction, indexValue,
                            induction.initial, affine.offset, induction.step, pointeeType,
                            smallPointerElement(pointeeType) ? induction.pointerLimit : null));
                }
            }
            if (!candidates.isEmpty()) applyAddressInduction(loop, candidates);
        }
    }

    // Lift i32 indices into pointer offsets only when every executed index and
    // latch update has the same value in signed i32 and in unbounded arithmetic.
    private Induction proveInduction(LoopInfo loop, String phi, Map<String, Set<String>> predecessors,
                                     Map<String, Set<String>> dominators,
                                     Map<String, Definition> definitions) {
        IrInstruction variable = definitions.get(phi).instruction;
        if (variable.phiInputs.size() != 2) return null;
        String initial = null;
        String next = null;
        for (var input : variable.phiInputs) {
            if (input.predecessor().equals(loop.preheader)) initial = input.value().value();
            if (input.predecessor().equals(loop.latch)) next = input.value().value();
        }
        if (initial == null || next == null) return null;
        AffineIndex recurrence = affineIndex(next, loop.header, definitions);
        if (recurrence == null || !recurrence.phi.equals(phi) || recurrence.offset == 0) return null;
        long step = recurrence.offset;
        if (!fitsInt(step)) return null;

        List<IrInstruction> latch = blocks.get(loop.latch);
        IrInstruction branch = latch.get(latch.size() - 1);
        if (branch.successors.size() != 2 || !branch.successors.get(0).equals(loop.header)
                || loop.blocks.contains(branch.successors.get(1))) return null;
        Definition test = definitions.get(branch.operands.get(0).value());
        if (test == null || test.instruction.opcode != IrInstruction.Opcode.ICMP
                || !test.instruction.operands.get(0).value().equals(next)) return null;
        IrInstruction compare = test.instruction;
        String limit = compare.operands.get(1).value();
        if (!availableAt(limit, loop.preheader, dominators, definitions)) return null;

        boolean ascending = step > 0;
        String strict = ascending ? "slt" : "sgt";
        String inclusive = ascending ? "sle" : "sge";
        if (!compare.predicate.equals(strict) && !compare.predicate.equals(inclusive)) return null;
        boolean entryGuard = startsWithinLimit(loop, initial, limit, compare.predicate, definitions);
        Integer start = intConstant(initial);
        Integer bound = intConstant(limit);
        long limitValue = bound == null ? dominatingLimit(limit, ascending, loop.preheader,
                predecessors, dominators, definitions) : bound;
        long taken = limitValue + (compare.predicate.equals(strict) ? (ascending ? -1 : 1) : 0);
        long min = ascending ? (start == null ? Integer.MIN_VALUE : start)
                : (start == null ? (entryGuard ? taken : Integer.MIN_VALUE) : Math.min(start, taken));
        long max = ascending ? (start == null ? (entryGuard ? taken : Integer.MAX_VALUE) : Math.max(start, taken))
                : (start == null ? Integer.MAX_VALUE : start);
        if (min > max || !fitsInt(min + step) || !fitsInt(max + step)) return null;
        String pointerLimit = start != null && start >= 0 && step == 1 && compare.predicate.equals("slt")
                && (entryGuard || (bound != null && start < bound)) ? limit : null;
        return new Induction(initial, min, max, step, pointerLimit);
    }

    private long dominatingLimit(String value, boolean upper, String preheader,
                                 Map<String, Set<String>> predecessors, Map<String, Set<String>> dominators,
                                 Map<String, Definition> definitions) {
        long result = upper ? Integer.MAX_VALUE : Integer.MIN_VALUE;
        for (String target : dominators.get(preheader)) {
            Set<String> incoming = predecessors.get(target);
            if (incoming.size() != 1) continue;
            List<IrInstruction> block = blocks.get(incoming.iterator().next());
            IrInstruction branch = block.get(block.size() - 1);
            if (branch.successors.size() != 2 || branch.successors.get(0).equals(branch.successors.get(1))) {
                continue;
            }
            Definition test = definitions.get(branch.operands.get(0).value());
            if (test == null || test.instruction.opcode != IrInstruction.Opcode.ICMP) continue;
            IrInstruction compare = test.instruction;
            if (!compare.operands.get(0).type().text().equals("i32")
                    || !Set.of("slt", "sle", "sgt", "sge").contains(compare.predicate)) continue;
            boolean less = compare.predicate.charAt(1) == 'l';
            boolean inclusive = compare.predicate.endsWith("e");
            String left = compare.operands.get(0).value();
            String right = compare.operands.get(1).value();
            Integer constant;
            if (value.equals(left)) {
                constant = intConstant(right);
            } else if (value.equals(right)) {
                constant = intConstant(left);
                less = !less;
            } else {
                continue;
            }
            if (constant == null) continue;
            if (branch.successors.get(1).equals(target)) {
                less = !less;
                inclusive = !inclusive;
            }
            if (upper != less) continue;
            long bound = (long) constant + (inclusive ? 0 : upper ? -1 : 1);
            result = upper ? Math.min(result, bound) : Math.max(result, bound);
        }
        return result;
    }

    private boolean startsWithinLimit(LoopInfo loop, String start, String limit, String predicate,
                                      Map<String, Definition> definitions) {
        List<IrInstruction> preheader = blocks.get(loop.preheader);
        IrInstruction branch = preheader.get(preheader.size() - 1);
        if (branch.successors.size() != 2 || !branch.successors.get(0).equals(loop.header)) return false;
        Definition guard = definitions.get(branch.operands.get(0).value());
        return guard != null && guard.instruction.opcode == IrInstruction.Opcode.ICMP
                && guard.instruction.predicate.equals(predicate)
                && guard.instruction.operands.get(0).value().equals(start)
                && guard.instruction.operands.get(1).value().equals(limit);
    }

    private static boolean availableAt(String value, String block, Map<String, Set<String>> dominators,
                                       Map<String, Definition> definitions) {
        Definition definition = definitions.get(value);
        return definition != null ? dominators.get(block).contains(definition.block)
                : value.startsWith("@") || value.startsWith("%arg") || intConstant(value) != null;
    }

    private static AffineIndex affineIndex(String value, String header,
                                           Map<String, Definition> definitions) {
        Definition definition = definitions.get(value);
        if (definition == null || !definition.instruction.type.text().equals("i32")) return null;
        IrInstruction instruction = definition.instruction;
        if (instruction.opcode == IrInstruction.Opcode.PHI) {
            return definition.block.equals(header) ? new AffineIndex(value, 0) : null;
        }
        if (instruction.opcode != IrInstruction.Opcode.ADD
                && instruction.opcode != IrInstruction.Opcode.SUB) return null;
        String left = instruction.operands.get(0).value();
        String right = instruction.operands.get(1).value();
        Integer offset = intConstant(right);
        if (offset == null && instruction.opcode == IrInstruction.Opcode.ADD) {
            offset = intConstant(left);
            left = right;
        }
        Definition phi = definitions.get(left);
        if (offset == null || phi == null || !phi.block.equals(header)
                || phi.instruction.opcode != IrInstruction.Opcode.PHI
                || !phi.instruction.type.text().equals("i32")) return null;
        return new AffineIndex(left, instruction.opcode == IrInstruction.Opcode.SUB ? -(long) offset : offset);
    }

    private static boolean smallPointerElement(String type) {
        int elements = 16;
        while (type.startsWith("[")) {
            Integer count = intConstant(type.substring(1, type.indexOf(' ')));
            if (count == null || count <= 0 || count > elements) return false;
            elements /= count;
            type = arrayElementType(type);
        }
        return type.equals("i32");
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
                if (predecessors.get(header).size() == 2 && outside.size() == 1) {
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
        PointerExit pointerExit = null;
        var replacements = new HashMap<String, String>();
        for (AddressInduction candidate : candidates) {
            String initialAddressIndex = candidate.initialIndex();
            if (candidate.offset() != 0) {
                initialAddressIndex = "%v" + next++;
                initials.add(IrInstruction.parse(initialAddressIndex + " = "
                        + "add i32 " + candidate.initialIndex() + ", " + (int) candidate.offset()));
            }
            String initial = "%v" + next++;
            String pointerPhi = "%v" + next++;
            String pointerNext = "%v" + next++;
            String initialRhs = replaceNames(candidate.address().rhs,
                    Map.of(candidate.indexValue(), initialAddressIndex));
            initials.add(IrInstruction.parse(initial + " = " + initialRhs));
            phis.add(IrInstruction.parse(pointerPhi + " = phi ptr [ " + initial
                    + ", %" + loop.preheader() + " ], [ " + pointerNext + ", %"
                    + loop.latch() + " ]"));
            increments.add(IrInstruction.parse(pointerNext + " = getelementptr "
                    + candidate.pointeeType() + ", ptr " + pointerPhi + ", i32 "
                    + candidate.step()));
            replacements.put(candidate.address().result, pointerPhi);
            if (pointerExit == null && candidate.pointerLimit() != null) {
                pointerExit = new PointerExit(candidate, initial, pointerNext);
            }
        }
        if (pointerExit != null) replacePointerTermination(pointerExit, initials, increments, latch, next);
        preheader.addAll(preheader.size() - 1, initials);
        int phiEnd = 0;
        while (phiEnd < header.size()
                && header.get(phiEnd).opcode == IrInstruction.Opcode.PHI) {
            phiEnd++;
        }
        header.addAll(phiEnd, phis);
        latch.addAll(latch.size() - 1, increments);
        blocks.values().forEach(instructions -> {
            instructions.removeIf(instruction -> replacements.containsKey(instruction.result));
            instructions.replaceAll(instruction -> instruction.withRhs(replaceNames(instruction.rhs, replacements)));
        });
    }

    private static void replacePointerTermination(PointerExit pointer, List<IrInstruction> initials,
                                                  List<IrInstruction> increments, List<IrInstruction> latch,
                                                  int nextValue) {
        AddressInduction candidate = pointer.induction();
        String distance = candidate.pointerLimit();
        if (!candidate.initialIndex().equals("0")) {
            distance = "%v" + nextValue++;
            initials.add(IrInstruction.parse(distance + " = sub i32 " + candidate.pointerLimit()
                    + ", " + candidate.initialIndex()));
        }
        String end = "%v" + nextValue++;
        String test = "%v" + nextValue;
        initials.add(IrInstruction.parse(end + " = getelementptr " + candidate.pointeeType()
                + ", ptr " + pointer.initial() + ", i32 " + distance));
        increments.add(IrInstruction.parse(test + " = icmp ne ptr " + pointer.next() + ", " + end));
        int last = latch.size() - 1;
        IrInstruction branch = latch.get(last);
        latch.set(last, branch.withRhs(replaceNames(branch.rhs,
                Map.of(branch.operands.get(0).value(), test))));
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

    private static Integer intConstant(String value) {
        try {
            return Integer.valueOf(value);
        } catch (NumberFormatException ignored) {
            return null;
        }
    }

    private static boolean fitsInt(long value) {
        return value >= Integer.MIN_VALUE && value <= Integer.MAX_VALUE;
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

    private void versionAffineOffsetLoop() {
        if (!Boolean.parseBoolean(System.getProperty("p6.v5.version-offsets", "true"))) return;
        // One small versioned loop per function, including later reruns after inlining.
        if (blocks.keySet().stream().anyMatch(label -> label.contains("offset.dispatch."))) return;
        var predecessors = predecessors();
        var dominators = dominators(predecessors);
        var definitions = new HashMap<String, Definition>();
        blocks.forEach((label, body) -> body.stream().filter(i -> i.result != null)
                .forEach(i -> definitions.put(i.result, new Definition(label, i))));
        int considered = 0;
        int cost = 0;
        int applied = 0;
        for (LoopInfo loop : findNaturalLoops(predecessors, dominators)) {
            if (loop.blocks.size() != 1) continue;
            considered++;
            List<IrInstruction> body = blocks.get(loop.header);
            if (body.size() < 8 || body.size() > 36) {
                cost++;
                continue;
            }
            if (body.stream().anyMatch(i -> switch (i.opcode) {
                case PHI, ADD, SUB, MUL, LOAD, GEP, ICMP, BR -> false;
                default -> true;
            })) continue;
            IrInstruction branch = body.get(body.size() - 1);
            if (branch.successors.size() != 2 || !branch.successors.get(0).equals(loop.header)) continue;
            String exit = branch.successors.get(1);
            List<IrInstruction> before = blocks.get(loop.preheader);
            IrInstruction guard = before.get(before.size() - 1);
            if (!guard.successors.equals(List.of(loop.header, exit))) continue;
            Definition test = definitions.get(branch.operands.get(0).value());
            if (test == null || !offsetSignedLessThan(test.instruction)) continue;
            String limit = test.instruction.operands.get(1).value();
            if (intConstant(limit) != null) continue;
            AffineIndex update = affineIndex(test.instruction.operands.get(0).value(), loop.header, definitions);
            if (update == null || update.offset != 1) continue;
            Integer start = offsetInitial(definitions.get(update.phi).instruction, loop.preheader);
            if (start == null || start < 0 || !startsWithinLimit(loop, Integer.toString(start), limit, "slt", definitions)) continue;

            if (start > 1000000 || !availableAt(limit, loop.preheader, dominators, definitions)
                    || !canCloneLoopExit(loop, exit, body)) continue;
            var streams = new ArrayList<AddressInduction>();
            var checks = new java.util.LinkedHashSet<String>();
            boolean secondary = false;
            for (IrInstruction gep : body) {
                if (!offsetArrayIndex(gep) || !gep.operands.get(2).type().text().equals("i32")
                        || !"i32".equals(arrayElementType(gep.type.text()))
                        || !availableAt(gep.operands.get(0).value(), loop.preheader, dominators, definitions)) continue;
                String index = gep.operands.get(2).value();
                AffineIndex x = affineIndex(index, loop.header, definitions);
                if (x == null || x.offset < -1000000 || x.offset > 1000000) continue;
                IrInstruction phi = definitions.get(x.phi).instruction;
                String first = null, back = null;
                for (var input : phi.phiInputs) {
                    if (input.predecessor().equals(loop.preheader)) first = input.value().value();
                    if (input.predecessor().equals(loop.header)) back = input.value().value();
                }
                if (first == null || back == null || phi.phiInputs.size() != 2) continue;
                AffineIndex delta = affineIndex(back, loop.header, definitions);
                if (delta == null || !delta.phi.equals(x.phi) || delta.offset == 0
                        || delta.offset < -64 || delta.offset > 64) continue;
                long length = Long.parseLong(gep.type.text().split(" ")[0].substring(1));
                if (length > 1000000) continue;
                // Entered with start < limit. k = limit-start-1. Restrict k and
                // the unshifted first value before relying on endpoint arithmetic.
                // Failed guards may wrap in plain LLVM arithmetic, never poison.
                long low = -x.offset, high = length - 1 - x.offset;
                boolean primary = x.phi.equals(update.phi);
                if (primary) {
                    if (start < low || start > high) continue;
                    checks.add("icmp sle i32 " + limit + ", " + (high + 1));
                } else {
                    secondary = true;
                    checks.add("icmp sge i32 " + first + ", " + low);
                    checks.add("icmp sle i32 " + first + ", " + high);
                    checks.add("icmp " + (delta.offset < 0 ? "sge" : "sle") + " i32 @END@, "
                            + (delta.offset < 0 ? low : high) + ":" + first + ":" + delta.offset);
                }
                streams.add(new AddressInduction(gep, index, first, x.offset, delta.offset,
                        "i32", primary ? limit : null));
            }
            if (!secondary || streams.stream().noneMatch(x -> x.pointerLimit != null)) continue;
            cloneOffsetLoop(loop, exit, limit, start, checks, streams);
            hoistLoopInvariantExpressions();
            applied++;
            break;
        }
        if (Boolean.getBoolean("p6.v5.stats") && considered > 0) {
            System.err.printf("p6.v5 D8 applied=%d legality=%d cost=%d%n",
                    applied, considered - cost - applied, cost);
        }
    }

    private static boolean offsetSignedLessThan(IrInstruction instruction) {
        return instruction.opcode == IrInstruction.Opcode.ICMP && instruction.predicate.equals("slt")
                && instruction.operands.get(0).type().text().equals("i32");
    }

    private static Integer offsetInitial(IrInstruction phi, String predecessor) {
        for (var input : phi.phiInputs) {
            if (input.predecessor().equals(predecessor)) return intConstant(input.value().value());
        }
        return null;
    }

    private static boolean offsetArrayIndex(IrInstruction instruction) {
        return instruction.opcode == IrInstruction.Opcode.GEP && instruction.operands.size() == 3
                && instruction.operands.get(1).value().equals("0");
    }

    private boolean canCloneLoopExit(LoopInfo loop, String exit, List<IrInstruction> body) {
        var locals = new HashSet<String>();
        body.stream().filter(i -> i.result != null).forEach(i -> locals.add(i.result));
        for (var entry : blocks.entrySet()) {
            if (loop.blocks.contains(entry.getKey())) continue;
            for (IrInstruction i : entry.getValue()) {
                if (!containsTrackedValue(i.rhs, locals)) continue;
                if (!entry.getKey().equals(exit) || i.opcode != IrInstruction.Opcode.PHI) return false;
                if (i.phiInputs.stream().anyMatch(input ->
                        locals.contains(input.value().value()) && !input.predecessor().equals(loop.latch))) {
                    return false;
                }
            }
        }
        return true;
    }

    private void cloneOffsetLoop(LoopInfo loop, String exit, String limit, int start, Set<String> checks, List<AddressInduction> streams) {
        int next = nextValueNumber();
        String dispatch = "offset.dispatch." + next;
        String fastEntry = "offset.entry." + next;
        String fast = "offset.fast." + next;

        List<IrInstruction> original = blocks.get(loop.header);
        var values = new HashMap<String, String>();
        for (IrInstruction i : original) {
            if (i.result != null) values.put(i.result, "%v" + next++);
        }
        var cloned = new ArrayList<IrInstruction>();
        for (IrInstruction i : original) {
            if (i.opcode == IrInstruction.Opcode.PHI) {
                var inputs = i.phiInputs.stream().map(input -> renameOffsetInput(input, values,
                        loop.header, fast, loop.preheader, fastEntry)).toList();
                cloned.add(IrInstruction.parse(values.get(i.result) + " = " + i.withPhiInputs(inputs).rhs));
            } else if (i.opcode == IrInstruction.Opcode.BR) {
                cloned.add(IrInstruction.parse("br i1 " + values.get(i.operands.get(0).value())
                        + ", label %" + fast + ", label %" + exit));
            } else {
                cloned.add(IrInstruction.parse(values.get(i.result) + " = " + replaceNames(i.rhs, values)));
            }
        }
        List<IrInstruction> before = blocks.get(loop.preheader);
        int last = before.size() - 1;
        before.set(last, IrInstruction.parse("br i1 " + before.get(last).operands.get(0).value()
                + ", label %" + dispatch + ", label %" + exit));
        rewritePhiPredecessor(loop.header, loop.preheader, Set.of(dispatch));
        List<IrInstruction> after = blocks.get(exit);
        for (int n = 0; n < after.size() && after.get(n).opcode == IrInstruction.Opcode.PHI; n++) {
            IrInstruction phi = after.get(n);
            var inputs = new ArrayList<>(phi.phiInputs);
            phi.phiInputs.stream().filter(input -> input.predecessor().equals(loop.header))
                    .map(input -> renameOffsetInput(input, values, loop.header, fast, loop.preheader, fastEntry))
                    .forEach(inputs::add);
            after.set(n, phi.withPhiInputs(inputs));
        }
        var guards = new ArrayList<IrInstruction>();
        // A primary stream bounds limit <= 2 million, so even the last
        // latch update fits i32 for all accepted strides.
        String k = "%v" + next++;
        guards.add(IrInstruction.parse(k + " = sub i32 " + limit + ", " + (start + 1)));
        String all = null;
        for (String condition : checks) {
            String[] parts = condition.split(":");
            String expr = parts[0];
            if (parts.length > 1) {
                String distance = "%v" + next++;
                String end = "%v" + next++;
                guards.add(IrInstruction.parse(distance + " = mul i32 " + k + ", " + parts[2]));
                guards.add(IrInstruction.parse(end + " = add i32 " + parts[1] + ", " + distance));
                expr = expr.replace("@END@", end);
            }
            String flag = "%v" + next++;
            guards.add(IrInstruction.parse(flag + " = " + expr));
            if (all != null) {
                String both = "%v" + next++;
                guards.add(IrInstruction.parse(both + " = and i1 " + all + ", " + flag));
                flag = both;
            }
            all = flag;
        }
        // Only pure wrapping arithmetic and comparisons. Place them before
        // the entry test so outer LICM can reuse invariant range checks.
        before.addAll(last, guards);
        guards.clear();
        guards.add(IrInstruction.parse("br i1 " + all + ", label %" + fastEntry + ", label %" + loop.header));
        blocks.put(dispatch, guards);
        blocks.put(fastEntry, new ArrayList<>(List.of(IrInstruction.parse("br label %" + fast))));
        blocks.put(fast, cloned);
        // Keep the fast backedge adjacent to the common exit at -O0.
        var ordered = new LinkedHashMap<String, List<IrInstruction>>();
        for (var entry : blocks.entrySet()) {
            String label = entry.getKey();
            if (label.equals(loop.header)) {
                ordered.put(dispatch, guards);
                ordered.put(fastEntry, blocks.get(fastEntry));
                ordered.put(fast, cloned);
            } else if (!label.equals(dispatch) && !label.equals(fastEntry) && !label.equals(fast)) {
                ordered.put(label, entry.getValue());
            }
        }
        ordered.put(loop.header, original);
        blocks.clear();
        blocks.putAll(ordered);
        var candidates = new ArrayList<AddressInduction>();
        for (var stream : streams) {
            candidates.add(new AddressInduction(cloned.get(original.indexOf(stream.address)),
                    values.get(stream.indexValue), stream.initialIndex, stream.offset,
                    stream.step, "i32", stream.pointerLimit));
        }
        applyAddressInduction(new LoopInfo(fast, fast, Set.of(fast), fastEntry), candidates);
    }

    private static IrInstruction.PhiInput renameOffsetInput(IrInstruction.PhiInput input,
            Map<String, String> values, String oldLoop, String newLoop, String oldEntry, String newEntry) {
        String predecessor = input.predecessor().equals(oldLoop) ? newLoop
                : input.predecessor().equals(oldEntry) ? newEntry : input.predecessor();
        var operand = input.value();
        return new IrInstruction.PhiInput(new IrInstruction.Operand(operand.type(),
                values.getOrDefault(operand.value(), operand.value())), predecessor);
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
