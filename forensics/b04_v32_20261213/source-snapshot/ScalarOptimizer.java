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
    private static final boolean REGION_MATRIX_OPTIMIZATIONS = Boolean.parseBoolean(
            System.getProperty("p6.matrix.region.optimize", "true"));
    private static final boolean HOIST_LOOP_VERSION_GUARDS = Boolean.parseBoolean(
            System.getProperty("p6.loop.hoist-version-guard", "true"));
    private static final boolean HOIST_AFFINE_VERSION_GUARDS = Boolean.getBoolean("p6.loop.hoist-affine-guard");

    private record Edge(String from, String to) {}
    private record Fact(Long constant) {}
    private static final Fact VARIABLE = new Fact(null);

    private boolean rewriteSucceeded;
    private final Map<String, List<IrInstruction>> blocks = new LinkedHashMap<>();
    private final Map<String, Fact> facts = new HashMap<>();
    private final Set<Edge> edges = new HashSet<>();
    private final Set<String> reachable = new HashSet<>();
    private final Map<String, FunctionEffects.Summary> effects;
    private Map<String, IndexRange> indexRanges = Map.of();
    private Set<String> protectedBlocks = Set.of();

    static String optimize(String body) {
        return optimize(body, Map.of());
    }

    private ScalarOptimizer(Map<String, FunctionEffects.Summary> effects) {
        this.effects = effects;
    }

    static String optimize(String body, Map<String, FunctionEffects.Summary> effects) {
        var pass = new ScalarOptimizer(effects);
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
        boolean structuredMatrixLoops = pass.blocks.keySet().stream()
                .anyMatch(label -> label.startsWith("matrix."));
        if (structuredMatrixLoops) {
            if (!REGION_MATRIX_OPTIMIZATIONS) {
                boolean alreadyVectorized = pass.blocks.values().stream()
                        .flatMap(List::stream)
                        .anyMatch(instruction -> instruction.rhs.contains("<8 x i32>"));
                if (!alreadyVectorized) {
                    pass.eliminateCommonExpressions();
                    LoopUnroller.vectorizeOnly(pass.blocks);
                }
                return pass.removeDeadDefinitions();
            }
            // Matrix nests are shaped by IRGenerator. Keep their CFG and memory
            // operations out of recurrence/rotating passes, while the rest of
            // the function still receives the complete scalar pipeline.
            pass.protectedBlocks = pass.blocks.keySet().stream()
                    .filter(label -> label.startsWith("matrix."))
                    .collect(java.util.stream.Collectors.toCollection(LinkedHashSet::new));
            pass.inferLoopIndexRanges();
            LoopUnroller.unrollAroundMatrix(
                    pass.blocks, pass.indexRanges, pass.protectedBlocks);
            pass.inferLoopIndexRanges();
            pass.hoistLoopInvariantExpressions();
            pass.eliminateOverwrittenStores();
            pass.strengthReduceLoopAddresses();
            pass.collapseCountedReductions();
            if (pass.shouldHoistAfterAddressRecurrence()) {
                pass.hoistLoopInvariantExpressions(true);
            }
            pass.eliminateCommonExpressions();
            pass.forwardLoads();
            pass.collapseCountedReductions();
            LoopUnroller.vectorizeMatrix(pass.blocks, pass.protectedBlocks);
            return pass.removeDeadDefinitions();
        }
        pass.propagate();
        pass.rewrite();
        if (pass.rewriteSucceeded) {
            pass.cleanControlFlow();
            if (OptimizationOptions.EARLY_COUNTED_REDUCTION) pass.collapseCountedReductions();
            pass.inferLoopIndexRanges();
            LoopUnroller.unroll(pass.blocks, pass.indexRanges);
            pass.inferLoopIndexRanges();
            pass.hoistLoopInvariantExpressions();
            pass.eliminateOverwrittenStores();
            if (OptimizationOptions.VERSION_AFFINE_OFFSETS) pass.versionAffineOffsetLoop();
            pass.strengthReduceLoopAddresses();
            pass.collapseCountedReductions();
            if (pass.shouldHoistAfterAddressRecurrence()) {
                pass.hoistLoopInvariantExpressions(true);
            }
            pass.eliminateCommonExpressions();
            pass.forwardLoads();
            pass.collapseCountedReductions();
            if (HOIST_LOOP_VERSION_GUARDS) pass.hoistLoopVersionGuard();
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
            // Keep the vector PHI copies on the taken SIMD edge. Clang -O0
            // can otherwise initialize and spill vector accumulators before the guard.
            if (instructions.size() != 1 || label.equals("entry") || label.startsWith("simd.init.")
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

    private void inferLoopIndexRanges() {
        var definitions = new HashMap<String, Definition>();
        blocks.forEach((label, instructions) -> instructions.stream()
                .filter(instruction -> instruction.result != null)
                .forEach(instruction -> definitions.put(instruction.result,
                        new Definition(label, instruction))));
        var predecessors = predecessors();
        var dominators = dominators(predecessors);
        var ranges = new HashMap<String, IndexRange>();
        for (LoopInfo loop : findNaturalLoops(predecessors, dominators)) {
            var entryFacts = loopEntryFacts(loop, dominators.get(loop.preheader), predecessors, definitions);
            for (IrInstruction phi : blocks.get(loop.header)) {
                if (phi.opcode != IrInstruction.Opcode.PHI
                        || !phi.type.text().equals("i32")) {
                    continue;
                }
                Induction induction = proveInduction(loop, phi.result, definitions, entryFacts);
                if (induction != null) {
                    ranges.put(phi.result, new IndexRange(induction.min, induction.max));
                }
            }
        }
        boolean changed;
        do {
            changed = false;
            for (List<IrInstruction> instructions : blocks.values()) {
                for (IrInstruction instruction : instructions) {
                    if (instruction.result == null
                            || (instruction.opcode != IrInstruction.Opcode.ADD
                            && instruction.opcode != IrInstruction.Opcode.SUB)
                            || !instruction.type.text().equals("i32")) {
                        continue;
                    }
                    String left = instruction.operands.get(0).value();
                    String right = instruction.operands.get(1).value();
                    Integer offset = intConstant(right);
                    String base = left;
                    if (offset == null && instruction.opcode == IrInstruction.Opcode.ADD) {
                        offset = intConstant(left);
                        base = right;
                    }
                    IndexRange range = ranges.get(base);
                    if (offset == null || range == null) continue;
                    long signed = instruction.opcode == IrInstruction.Opcode.SUB ? -(long) offset : offset;
                    IndexRange updated = shiftRange(range, signed);
                    if (updated != null) {
                        changed |= !updated.equals(ranges.put(instruction.result, updated));
                    }
                }
            }
        } while (changed);
        indexRanges = Map.copyOf(ranges);
    }

    private void hoistLoopInvariantExpressions() {
        hoistLoopInvariantExpressions(false);
    }

    private void hoistLoopInvariantExpressions(boolean speculateAddresses) {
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
                    if (!java.util.Collections.disjoint(loop, protectedBlocks)) continue;
                    var outside = new HashSet<>(predecessors.get(header));
                    outside.removeAll(loop);
                    if (outside.size() != 1) continue;
                    String preheaderLabel = outside.iterator().next();
                    List<IrInstruction> preheader = blocks.get(preheaderLabel);
                    List<IrInstruction> candidates = new ArrayList<>();
                    for (String label : blocks.keySet()) {
                        // Hoist only expressions executed on every loop iteration.
                        // Moving work out of a cold conditional branch can increase cost.
                        if (!loop.contains(label)) continue;
                        boolean alwaysExecuted = dominators.get(latch).contains(label);
                        List<IrInstruction> instructions = blocks.get(label);
                        for (int i = 0; i < instructions.size(); i++) {
                            IrInstruction instruction = instructions.get(i);
                            // Address formation is non-trapping and may be safely
                            // speculated out of a cold nested path. Other operations
                            // remain limited to blocks executed on every iteration.
                            if (speculateAddresses && !alwaysExecuted
                                    && instruction.opcode != IrInstruction.Opcode.GEP) continue;
                            if (!speculateAddresses && !alwaysExecuted) continue;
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

    private boolean shouldHoistAfterAddressRecurrence() {
        boolean vectorReduction = blocks.values().stream().flatMap(List::stream)
                .anyMatch(instruction -> instruction.rhs.startsWith("load <8 x i32>"));
        boolean vectorStore = blocks.values().stream().flatMap(List::stream)
                .anyMatch(instruction -> instruction.rhs.startsWith("store <8 x i32>"));
        if (OptimizationOptions.DEFER_PARTIAL_UNROLL && !vectorStore) return true;
        return (OptimizationOptions.SCALAR_SHORT_REDUCTION && vectorReduction)
                || (OptimizationOptions.COST_SHORT_STORE && vectorStore);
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
                if (instruction.opcode == IrInstruction.Opcode.OTHER
                        || (instruction.opcode == IrInstruction.Opcode.CALL
                        && callMayWriteAcrossIterations(instruction, location, instructionsByName))) {
                    return false;
                }
                if (instruction.opcode != IrInstruction.Opcode.STORE) continue;
                if (location.mayOverlapAcrossIterations(memoryLocation(instruction.operands.get(1).value(),
                        instructionsByName))) {
                    return false;
                }
            }
        }
        return true;
    }

    private boolean callMayWrite(IrInstruction call, MemoryLocation location,
                                 Map<String, IrInstruction> definitions) {
        if (call.callee().startsWith("@llvm.stack")) return true;
        List<String> writes = FunctionEffects.writtenPointers(call, effects);
        return writes == null || writes.stream()
                .anyMatch(pointer -> location.mayOverlap(memoryLocation(pointer, definitions)));
    }

    private boolean callMayWriteAcrossIterations(IrInstruction call, MemoryLocation location,
                                                 Map<String, IrInstruction> definitions) {
        if (call.callee().startsWith("@llvm.stack")) return true;
        List<String> writes = FunctionEffects.writtenPointers(call, effects);
        return writes == null || writes.stream().anyMatch(pointer ->
                location.mayOverlapAcrossIterations(memoryLocation(pointer, definitions)));
    }

    private record MemoryLocation(String root, List<Subobject> path,
                                  boolean precise, String source) {
        boolean mayOverlap(MemoryLocation other) {
            if (root == null || other.root == null || !root.equals(other.root)) {
                return root == null || other.root == null;
            }
            return !precise || !other.precise || !disjointSubobjects(path, other.path);
        }

        boolean mayOverlapAcrossIterations(MemoryLocation other) {
            if (root == null || other.root == null) return true;
            if (!root.equals(other.root)) return false;
            if (!precise || !other.precise) return true;
            for (int i = 0; i < Math.min(path.size(), other.path.size()); i++) {
                Subobject left = path.get(i);
                Subobject right = other.path.get(i);
                if (!left.parentType.equals(right.parentType)) return true;
                SymbolicIndex a = left.index;
                SymbolicIndex b = right.index;
                if (a.constant != null && b.constant != null) {
                    if (!a.constant.equals(b.constant)) return false;
                } else if (rangesDisjoint(a.range, b.range)) {
                    return false;
                } else if (a.base != null && a.base.equals(b.base)) {
                    // A later iteration can shift one dynamic index onto the other.
                    return true;
                } else {
                    return true;
                }
            }
            return true;
        }
    }

    private record AvailableLoad(MemoryLocation location, String value) {}

    private MemoryLocation memoryLocation(String pointer,
                                          Map<String, IrInstruction> definitions) {
        String root = pointerRoot(pointer, definitions, new HashSet<>());
        if (root == null) return new MemoryLocation(null, List.of(), false, pointer);
        PathResult path = subobjectPath(pointer, root, definitions, indexRanges);
        return new MemoryLocation(root, path.path, path.precise, pointer);
    }

    static boolean memoryMayOverlapAcrossLoops(
            List<IrInstruction> first, List<IrInstruction> second,
            Map<String, List<IrInstruction>> blocks,
            Map<String, IndexRange> ranges) {
        var pass = new ScalarOptimizer(Map.of());
        pass.indexRanges = ranges;
        var definitions = new HashMap<String, IrInstruction>();
        blocks.values().forEach(instructions -> instructions.stream()
                .filter(instruction -> instruction.result != null)
                .forEach(instruction -> definitions.put(instruction.result, instruction)));
        for (IrInstruction left : first) {
            if (left.opcode == IrInstruction.Opcode.CALL
                    || left.opcode == IrInstruction.Opcode.OTHER) return true;
            if (left.opcode != IrInstruction.Opcode.LOAD
                    && left.opcode != IrInstruction.Opcode.STORE) continue;
            String leftPointer = left.opcode == IrInstruction.Opcode.LOAD
                    ? left.operands.get(0).value() : left.operands.get(1).value();
            MemoryLocation leftLocation = pass.memoryLocation(leftPointer, definitions);
            if (leftLocation.root == null) return true;
            for (IrInstruction right : second) {
                if (right.opcode == IrInstruction.Opcode.CALL
                        || right.opcode == IrInstruction.Opcode.OTHER) return true;
                if (right.opcode != IrInstruction.Opcode.LOAD
                        && right.opcode != IrInstruction.Opcode.STORE) continue;
                String rightPointer = right.opcode == IrInstruction.Opcode.LOAD
                        ? right.operands.get(0).value() : right.operands.get(1).value();
                MemoryLocation rightLocation = pass.memoryLocation(rightPointer, definitions);
                if (rightLocation.root == null
                        || leftLocation.mayOverlapAcrossIterations(rightLocation)) {
                    return true;
                }
            }
        }
        return false;
    }

    private void forwardLoads() {
        var definitions = new HashMap<String, IrInstruction>();
        for (List<IrInstruction> block : blocks.values()) {
            for (IrInstruction instruction : block) {
                if (instruction.result != null) definitions.put(instruction.result, instruction);
            }
        }
        var replacements = new HashMap<String, String>();
        var predecessors = predecessors();
        var outgoing = new HashMap<String, Map<String, AvailableLoad>>();
        int next = OptimizationOptions.FORWARD_JOIN_VALUES ? nextValueNumber() : 0;
        for (String label : reversePostorder()) {
            if (protectedBlocks.contains(label)) {
                outgoing.put(label, new HashMap<>());
                continue;
            }
            var available = mergeAvailableLoads(predecessors.get(label), outgoing);
            List<IrInstruction> block = blocks.get(label);
            var joinPhis = new ArrayList<IrInstruction>();
            boolean atJoin = OptimizationOptions.FORWARD_JOIN_VALUES && predecessors.get(label).size() == 2;
            var instructions = block.listIterator();
            while (instructions.hasNext()) {
                IrInstruction instruction = instructions.next();
                switch (instruction.opcode) {
                    case LOAD -> {
                        if (!instruction.type.text().equals("i32")) continue;
                        String pointer = instruction.operands.get(0).value();
                        MemoryLocation location = memoryLocation(pointer, definitions);
                        String key = locationKey(location);
                        AvailableLoad previous = available.get(key);
                        if (previous == null && atJoin && location.precise && joinPhis.size() < 2) {
                            List<String> inputs = joinLoadInputs(key, predecessors.get(label), outgoing);
                            if (!inputs.isEmpty()) {
                                String value = "%v" + next++;
                                joinPhis.add(IrInstruction.parse(value + " = phi i32 " + String.join(", ", inputs)));
                                previous = new AvailableLoad(location, value);
                                available.put(key, previous);
                            }
                        }
                        if (previous == null) {
                            available.put(key, new AvailableLoad(location, instruction.result));
                        } else {
                            replacements.put(instruction.result, previous.value);
                            instructions.remove();
                        }
                    }
                    case STORE -> {
                        atJoin = false;
                        String pointer = instruction.operands.get(1).value();
                        MemoryLocation write = memoryLocation(pointer, definitions);
                        available.values().removeIf(load -> write.mayOverlap(load.location));
                        IrInstruction.Operand operand = instruction.operands.get(0);
                        if (operand.type().text().equals("i32")) {
                            String value = replacements.getOrDefault(operand.value(), operand.value());
                            available.put(locationKey(write), new AvailableLoad(write, value));
                        }
                    }
                    case CALL -> {
                        atJoin = false;
                        available.values().removeIf(load -> callMayWrite(instruction, load.location, definitions));
                    }
                    case OTHER -> {
                        atJoin = false;
                        available.clear();
                    }
                    default -> { }
                }
            }
            block.addAll(0, joinPhis);
            outgoing.put(label, available);
        }
        if (!replacements.isEmpty()) {
            // Blocks are stored in emission order. A forwarded value can
            // itself be replaced later when visiting a dominating block.
            for (var entry : replacements.entrySet()) {
                String value = entry.getValue();
                while (replacements.containsKey(value)) value = replacements.get(value);
                entry.setValue(value);
            }
            blocks.forEach((label, block) -> {
                if (!protectedBlocks.contains(label)) {
                    block.replaceAll(instruction ->
                            instruction.withRhs(replaceNames(instruction.rhs, replacements)));
                }
            });
        }
    }

    private static List<String> joinLoadInputs(String key, Set<String> predecessors,
                                               Map<String, Map<String, AvailableLoad>> outgoing) {
        var inputs = new ArrayList<String>();
        for (String pred : predecessors) {
            Map<String, AvailableLoad> incoming = outgoing.get(pred);
            AvailableLoad load = incoming == null ? null : incoming.get(key);
            if (load == null) return List.of();
            inputs.add("[ " + load.value + ", %" + pred + " ]");
        }
        return inputs;
    }

    private void eliminateOverwrittenStores() {
        var definitions = new HashMap<String, IrInstruction>();
        for (List<IrInstruction> block : blocks.values()) {
            for (IrInstruction instruction : block) {
                if (instruction.result != null) definitions.put(instruction.result, instruction);
            }
        }
        for (var entry : blocks.entrySet()) {
            if (protectedBlocks.contains(entry.getKey())) continue;
            List<IrInstruction> block = entry.getValue();
            for (int i = 0; i < block.size(); i++) {
                IrInstruction instruction = block.get(i);
                if (instruction.opcode != IrInstruction.Opcode.STORE) continue;
                MemoryLocation location = memoryLocation(instruction.operands.get(1).value(), definitions);
                if (storeIsOverwritten(entry.getKey(), i + 1, location,
                        instruction.operands.get(0).type(), definitions, new HashSet<>())) {
                    block.set(i, null);
                }
            }
            block.removeIf(java.util.Objects::isNull);
        }
    }

    private boolean storeIsOverwritten(String block, int start, MemoryLocation location,
                                       IrInstruction.Type type,
                                       Map<String, IrInstruction> definitions,
                                       Set<String> visiting) {
        if (protectedBlocks.contains(block)) return false;
        String state = block + ":" + start;
        if (!visiting.add(state)) return false;
        List<IrInstruction> instructions = blocks.get(block);
        for (int i = start; i < instructions.size(); i++) {
            IrInstruction instruction = instructions.get(i);
            if (instruction == null) continue;
            switch (instruction.opcode) {
                case LOAD -> {
                    if (location.mayOverlap(memoryLocation(
                            instruction.operands.get(0).value(), definitions))) {
                        return false;
                    }
                }
                case STORE -> {
                    MemoryLocation write = memoryLocation(
                            instruction.operands.get(1).value(), definitions);
                    if (!type.equals(instruction.operands.get(0).type())) {
                        if (location.mayOverlap(write)) return false;
                    } else if (locationKey(location).equals(locationKey(write))) {
                        return true;
                    } else if (location.mayOverlap(write)) {
                        return false;
                    }
                }
                case CALL -> {
                    if (callMayWrite(instruction, location, definitions)) return false;
                }
                case OTHER -> {
                    return false;
                }
                default -> { }
            }
            if (instruction.terminator()) break;
        }
        List<String> successors = successors(instructions);
        if (successors.isEmpty()) return false;
        for (String successor : successors) {
            if (!storeIsOverwritten(successor, 0, location, type, definitions, visiting)) {
                return false;
            }
        }
        return true;
    }

    private static Map<String, AvailableLoad> mergeAvailableLoads(Set<String> predecessors,
            Map<String, Map<String, AvailableLoad>> outgoing) {
        var available = new HashMap<String, AvailableLoad>();
        boolean first = true;
        for (String predecessor : predecessors) {
            Map<String, AvailableLoad> incoming = outgoing.get(predecessor);
            // An unprocessed back edge prevents making assumptions at a loop header.
            if (incoming == null) return new HashMap<>();
            if (first) {
                available.putAll(incoming);
                first = false;
            } else {
                available.entrySet().removeIf(entry -> !entry.getValue().equals(incoming.get(entry.getKey())));
            }
        }
        return available;
    }

    private List<String> reversePostorder() {
        record Visit(String label, boolean leaving) {}
        var pending = new ArrayDeque<Visit>();
        var visited = new HashSet<String>();
        var order = new ArrayList<String>();
        pending.add(new Visit("entry", false));
        while (!pending.isEmpty()) {
            Visit visit = pending.removeLast();
            if (visit.leaving) {
                order.add(visit.label);
            } else if (visited.add(visit.label)) {
                pending.add(new Visit(visit.label, true));
                for (String successor : successors(blocks.get(visit.label))) {
                    pending.add(new Visit(successor, false));
                }
            }
        }
        java.util.Collections.reverse(order);
        return order;
    }

    // A one-block rotated loop with two additive recurrences needs only the
    // final values on its exit edge. i32 multiplication preserves wrapping sums.
    private void collapseCountedReductions() {
        var predecessors = predecessors();
        int next = nextValueNumber();
        for (var entry : blocks.entrySet()) {
            String label = entry.getKey();
            if (protectedBlocks.contains(label)) continue;
            List<IrInstruction> body = entry.getValue();
            if (body.size() != 6 || predecessors.get(label).size() != 2) continue;
            IrInstruction branch = body.get(5);
            if (branch.successors.size() != 2 || !branch.successors.get(0).equals(label)
                    || branch.successors.get(1).equals(label)) continue;
            String exit = branch.successors.get(1);
            String preheader = predecessors.get(label).stream().filter(pred -> !pred.equals(label))
                    .findFirst().orElseThrow();
            List<IrInstruction> before = blocks.get(preheader);
            IrInstruction guard = before.get(before.size() - 1);
            if (!guard.successors.equals(List.of(label, exit))) continue;

            IrInstruction test = body.get(4);
            if (!signedLessThan(test) || !test.result.equals(branch.operands.get(0).value())) continue;
            String counterNext = test.operands.get(0).value();
            String limit = test.operands.get(1).value();
            IrInstruction first = body.get(2);
            IrInstruction second = body.get(3);
            if (first.result == null || second.result == null) continue;
            IrInstruction increment = first.result.equals(counterNext) ? first : second;
            IrInstruction reduction = increment == first ? second : first;
            if (increment.opcode != IrInstruction.Opcode.ADD || !increment.type.text().equals("i32")
                    || !increment.result.equals(counterNext) || !increment.operands.get(1).value().equals("1")
                    || (reduction.opcode != IrInstruction.Opcode.ADD
                    && reduction.opcode != IrInstruction.Opcode.SUB)
                    || !reduction.type.text().equals("i32")) continue;

            IrInstruction counter = body.get(0);
            IrInstruction accumulator = body.get(1);
            if (counter.result == null || accumulator.result == null) continue;
            if (accumulator.result.equals(increment.operands.get(0).value())) {
                IrInstruction spare = counter;
                counter = accumulator;
                accumulator = spare;
            }
            if (counter.opcode != IrInstruction.Opcode.PHI || !counter.type.text().equals("i32")
                    || accumulator.opcode != IrInstruction.Opcode.PHI || !accumulator.type.text().equals("i32")
                    || !counter.result.equals(increment.operands.get(0).value())
                    || !accumulator.result.equals(reduction.operands.get(0).value())
                    || !counterNext.equals(phiFrom(counter, label))
                    || !reduction.result.equals(phiFrom(accumulator, label))) continue;

            String delta = reduction.operands.get(1).value();
            var removed = Set.of(counter.result, accumulator.result, test.result);
            if (removed.contains(delta) || delta.equals(counterNext) || delta.equals(reduction.result)
                    || usedOutside(label, removed)) continue;
            String start = phiFrom(counter, preheader);
            String initial = phiFrom(accumulator, preheader);
            if (start == null || initial == null || before.stream().noneMatch(instruction ->
                    signedLessThan(instruction) && instruction.result.equals(guard.operands.get(0).value())
                            && instruction.operands.get(0).value().equals(start)
                            && instruction.operands.get(1).value().equals(limit))) continue;

            String count = "%v" + next++;
            String total = "%v" + next++;
            body.clear();
            body.add(IrInstruction.parse(count + " = sub i32 " + limit + ", " + start));
            body.add(IrInstruction.parse(total + " = mul i32 " + count + ", " + delta));
            String operation = reduction.opcode == IrInstruction.Opcode.ADD ? "add" : "sub";
            body.add(IrInstruction.parse(reduction.result + " = " + operation + " i32 " + initial + ", " + total));
            body.add(IrInstruction.parse(counterNext + " = add i32 " + limit + ", 0"));
            body.add(IrInstruction.parse("br label %" + exit));
        }
    }

    private static boolean signedLessThan(IrInstruction instruction) {
        return instruction.opcode == IrInstruction.Opcode.ICMP && instruction.predicate.equals("slt")
                && instruction.operands.get(0).type().text().equals("i32");
    }

    private static String phiFrom(IrInstruction phi, String predecessor) {
        for (var input : phi.phiInputs) {
            if (input.predecessor().equals(predecessor)) return input.value().value();
        }
        return null;
    }

    private boolean usedOutside(String block, Set<String> values) {
        return blocks.entrySet().stream().anyMatch(entry -> !entry.getKey().equals(block)
                && entry.getValue().stream().anyMatch(instruction -> containsTrackedValue(instruction.rhs, values)));
    }

    private record PathResult(List<Subobject> path, boolean precise) {}
    record IndexRange(long min, long max) {}
    private record SymbolicIndex(String base, long offset, Integer constant,
                                 IndexRange range) {}
    private record Subobject(String parentType, SymbolicIndex index) {}

    // Only follow SPL's typed, zero-base GEPs. Each step must stay inside
    // its parent so a different field or element proves disjoint storage.
    private static PathResult subobjectPath(String pointer, String root,
                                            Map<String, IrInstruction> definitions,
                                            Map<String, IndexRange> ranges) {
        var path = new ArrayList<Subobject>();
        while (!pointer.equals(root)) {
            IrInstruction address = definitions.get(pointer);
            if (address == null || address.opcode != IrInstruction.Opcode.GEP
                    || address.operands.size() != 3
                    || !address.operands.get(1).value().equals("0")) {
                return new PathResult(path, false);
            }
            String type = address.type.text();
            SymbolicIndex index = symbolicIndex(address.operands.get(2).value(),
                    definitions, ranges);
            if (index == null) return new PathResult(path, false);
            if (type.startsWith("[")) {
                if (index.constant != null
                        && (index.constant < 0
                        || index.constant >= Integer.parseInt(type.substring(1, type.indexOf(' '))))) {
                    return new PathResult(path, false);
                }
            } else if (!type.startsWith("%struct.")) {
                return new PathResult(path, false);
            }
            path.add(new Subobject(type, index));
            pointer = address.operands.get(0).value();
        }
        java.util.Collections.reverse(path);
        return new PathResult(path, true);
    }

    private static boolean disjointSubobjects(List<Subobject> left, List<Subobject> right) {
        for (int i = 0; i < Math.min(left.size(), right.size()); i++) {
            Subobject a = left.get(i);
            Subobject b = right.get(i);
            if (!a.parentType.equals(b.parentType)) return false;
            SymbolicIndex first = a.index;
            SymbolicIndex second = b.index;
            if (first.constant != null && second.constant != null) {
                if (!first.constant.equals(second.constant)) return true;
            } else if (first.base != null && first.base.equals(second.base)
                    && first.offset != second.offset) {
                return true;
            } else if (rangesDisjoint(first.range, second.range)) {
                return true;
            }
        }
        return false; // Identical paths and ancestor/descendant paths may overlap.
    }

    private static boolean rangesDisjoint(IndexRange left, IndexRange right) {
        return left != null && right != null
                && (left.max < right.min || right.max < left.min);
    }

    private static SymbolicIndex symbolicIndex(String value,
                                               Map<String, IrInstruction> definitions,
                                               Map<String, IndexRange> ranges) {
        Integer constant = intConstant(value);
        if (constant != null) {
            return new SymbolicIndex(null, 0, constant,
                    new IndexRange(constant, constant));
        }
        IrInstruction definition = definitions.get(value);
        if (definition == null) {
            return value.matches("%arg[0-9]+")
                    ? new SymbolicIndex(value, 0, null, null) : null;
        }
        if (definition.opcode == IrInstruction.Opcode.ADD
                || definition.opcode == IrInstruction.Opcode.SUB) {
            String left = definition.operands.get(0).value();
            String right = definition.operands.get(1).value();
            Integer offset = intConstant(right);
            String base = left;
            if (offset == null && definition.opcode == IrInstruction.Opcode.ADD) {
                offset = intConstant(left);
                base = right;
            }
            if (offset != null) {
                long signed = definition.opcode == IrInstruction.Opcode.SUB ? -(long) offset : offset;
                return new SymbolicIndex(base, signed, null, shiftRange(ranges.get(base), signed));
            }
            return null;
        }
        return switch (definition.opcode) {
            case PHI, LOAD -> new SymbolicIndex(value, 0, null, ranges.get(value));
            default -> null;
        };
    }

    private static String locationKey(MemoryLocation location) {
        // Unknown roots may alias but only identical SSA pointers must alias.
        if (location.root == null) return "unknown|" + location.source;
        var key = new StringBuilder(location.root);
        if (!location.precise) return key.append("|opaque:").append(location.source).toString();
        for (Subobject part : location.path) {
            SymbolicIndex index = part.index;
            key.append('|').append(part.parentType).append('@');
            if (index.constant != null) {
                key.append(index.constant);
            } else {
                key.append(index.base).append('+').append(index.offset);
            }
        }
        return key.toString();
    }

    private static String pointerRoot(String pointer, Map<String, IrInstruction> instructionsByName,
                                      Set<String> visiting) {
        return pointerRoot(pointer, instructionsByName, visiting, false);
    }

    static String pointerRoot(String pointer, Map<String, IrInstruction> instructionsByName,
                              Set<String> visiting, boolean trackParameters) {
        var roots = new HashSet<String>();
        var pending = new ArrayDeque<String>();
        var seen = new HashSet<String>();
        pending.add(pointer);
        while (!pending.isEmpty()) {
            String current = pending.removeFirst();
            if (!seen.add(current)) continue;
            if (current.startsWith("@")
                    || (trackParameters && current.matches("%arg[0-9]+"))) {
                roots.add(current);
                continue;
            }
            IrInstruction definition = instructionsByName.get(current);
            if (definition == null) return null;
            switch (definition.opcode) {
                case ALLOCA -> roots.add(definition.result);
                case GEP -> pending.addLast(definition.operands.get(0).value());
                case PHI -> definition.phiInputs.forEach(input ->
                        pending.addLast(input.value().value()));
                default -> {
                    return null;
                }
            }
            if (roots.size() > 1) return null;
        }
        return roots.size() == 1 ? roots.iterator().next() : null;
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

    private record Definition(String block, IrInstruction instruction) {}
    private record IndexStep(String type, int seed, boolean varying) {}
    private record Induction(int initial, long step, long min, long max, String pointerLimit) {}
    private record AddressInduction(IrInstruction address, String base,
                                    List<IndexStep> indices, String element, long stride,
                                    String pointerLimit, int counterStart) {}
    private record LoopEntryFacts(Set<String> dominators, Map<String, IndexRange> bounds) {}
    private record PointerStream(String base, String arrayType, long stride) {}
    private record StreamAddress(String pointer, int seed) {}

    /** Specializes a small read-only outer loop for an invariant inner version check. */
    private void hoistLoopVersionGuard() {
        if (blocks.keySet().stream().anyMatch(label -> label.contains("guard.dispatch."))) return;
        var predecessors = predecessors();
        var dominators = dominators(predecessors);
        var definitions = new HashMap<String, Definition>();
        blocks.forEach((label, body) -> body.stream().filter(i -> i.result != null)
                .forEach(i -> definitions.put(i.result, new Definition(label, i))));
        for (LoopInfo loop : findNaturalLoops(predecessors, dominators)) {
            if (loop.blocks.size() < 3 || loop.blocks.size() > 24) continue;
            List<IrInstruction> before = blocks.get(loop.preheader);
            IrInstruction entry = before.get(before.size() - 1);
            if (entry.successors.size() != 2 || !entry.successors.get(0).equals(loop.header)) continue;
            String exit = entry.successors.get(1);
            if (loop.blocks.contains(exit) || !isSingleExitReadLoop(loop, exit, predecessors)) continue;
            var body = new ArrayList<IrInstruction>();
            loop.blocks.forEach(label -> body.addAll(blocks.get(label)));
            for (String label : blocks.keySet()) {
                if (!loop.blocks.contains(label)) continue;
                IrInstruction branch = terminator(label);
                if (branch.successors.size() != 2 || !loop.blocks.containsAll(branch.successors)) continue;
                boolean simd = branch.successors.get(1).startsWith("simd.short.");
                if (!simd && (!HOIST_AFFINE_VERSION_GUARDS || !label.startsWith("offset.dispatch."))) continue;
                Definition guard = definitions.get(branch.operands.get(0).value());
                if (guard == null || !signedI32Comparison(guard.instruction)
                        || !guard.block.equals(label)) continue;
                IrInstruction compare = guard.instruction;
                String limit = compare.operands.get(0).value();
                Integer threshold = intConstant(compare.operands.get(1).value());
                Definition bound = definitions.get(limit);
                if (threshold == null || bound == null && !limit.startsWith("%arg")
                        || bound != null && !dominators.get(loop.preheader).contains(bound.block)
                        || !compare.predicate.equals(simd ? "sge" : "sle")) continue;
                if (!canCloneLoopExit(loop, exit, body)) continue;

                var yes = new HashMap<String, String>();
                yes.put(label, branch.successors.get(0));
                var no = new HashMap<String, String>();
                no.put(label, branch.successors.get(1));
                var empty = new HashMap<String, String>();
                String positiveBlock = null;
                for (String current : loop.blocks) {
                    IrInstruction candidate = terminator(current);
                    if (!candidate.successors.equals(List.of(label, loop.latch))) continue;
                    Definition positive = definitions.get(candidate.operands.get(0).value());
                    if (positive != null && signedLessThan(positive.instruction)
                            && positive.instruction.operands.get(0).value().equals("0")
                            && positive.instruction.operands.get(1).value().equals(limit)) {
                        positiveBlock = current;
                        break;
                    }
                }
                // When the inner positive-trip test is also invariant, keep
                // its zero-trip edge as a third version of the outer loop.
                if (positiveBlock != null) {
                    yes.put(positiveBlock, label);
                    no.put(positiveBlock, label);
                    empty.put(positiveBlock, loop.latch);
                }
                var choices = new ArrayList<Map<String, String>>(List.of(yes, no));
                if (!empty.isEmpty()) choices.add(empty);
                var reachable = choices.stream().map(choice -> versionBlocks(loop, choice)).toList();
                if (reachable.stream().anyMatch(set -> !set.contains(loop.latch) || set.equals(loop.blocks))) continue;
                int growth = reachable.stream().flatMap(Set::stream).mapToInt(name -> blocks.get(name).size())
                        .sum() - body.size();
                if (growth > 32) continue;
                applyOuterGuard(loop, exit, compare, choices, reachable);
                return;
            }
        }
    }

    private IrInstruction terminator(String label) {
        List<IrInstruction> instructions = blocks.get(label);
        return instructions.get(instructions.size() - 1);
    }

    private boolean isSingleExitReadLoop(LoopInfo loop, String exit, Map<String, Set<String>> predecessors) {
        for (String label : loop.blocks) {
            if (!label.equals(loop.header) && !loop.blocks.containsAll(predecessors.get(label))) return false;
            for (String successor : terminator(label).successors) {
                if (!loop.blocks.contains(successor) && !(label.equals(loop.latch) && successor.equals(exit))) {
                    return false;
                }
            }
            if (blocks.get(label).stream().anyMatch(i -> switch (i.opcode) {
                case CALL, ALLOCA, STORE, RET -> true;
                case OTHER -> !i.rhs.startsWith("extractelement ");
                default -> false;
            })) return false;
        }
        return terminator(loop.latch).successors.contains(exit);
    }

    private Set<String> versionBlocks(LoopInfo loop, Map<String, String> forced) {
        var reachable = new HashSet<String>();
        var pending = new ArrayDeque<String>();
        pending.add(loop.header);
        while (!pending.isEmpty()) {
            String label = pending.removeLast();
            if (!loop.blocks.contains(label) || !reachable.add(label)) continue;
            if (forced.containsKey(label)) pending.add(forced.get(label));
            else pending.addAll(terminator(label).successors);
        }
        return reachable;
    }

    private record GuardVersion(Map<String, String> labels, Map<String, String> values,
                                Map<String, List<IrInstruction>> blocks) {}

    private GuardVersion cloneGuardVersion(LoopInfo loop, String dispatch, Map<String, String> forced,
                                           Set<String> reachable, int[] next) {
        var labels = new LinkedHashMap<String, String>();
        var values = new HashMap<String, String>();
        for (String label : blocks.keySet()) {
            if (!reachable.contains(label)) continue;
            labels.put(label, label + ".guard." + next[0]++);
            for (IrInstruction i : blocks.get(label)) {
                if (i.result != null) values.put(i.result, "%v" + next[0]++);
            }
        }
        var copies = new LinkedHashMap<String, List<IrInstruction>>();
        for (var entry : labels.entrySet()) {
            String original = entry.getKey();
            var instructions = new ArrayList<IrInstruction>();
            for (IrInstruction i : blocks.get(original)) {
                String rhs = i.rhs;
                if (i.opcode == IrInstruction.Opcode.PHI) {
                    var inputs = new ArrayList<IrInstruction.PhiInput>();
                    for (var input : i.phiInputs) {
                        String pred = input.predecessor();
                        if (pred.equals(loop.preheader) || reachable.contains(pred)
                                && (!forced.containsKey(pred) || forced.get(pred).equals(original))) {
                            var operand = input.value();
                            inputs.add(new IrInstruction.PhiInput(new IrInstruction.Operand(operand.type(),
                                    values.getOrDefault(operand.value(), operand.value())),
                                    pred.equals(loop.preheader) ? dispatch : labels.get(pred)));
                        }
                    }
                    rhs = i.withPhiInputs(inputs).rhs;
                } else {
                    if (i.opcode == IrInstruction.Opcode.BR) {
                        rhs = forced.containsKey(original) ? "br label %" + forced.get(original) : rhs;
                        rhs = BRANCH_TARGET.matcher(rhs).replaceAll(match -> Matcher.quoteReplacement(
                                "label %" + labels.getOrDefault(match.group(1), match.group(1))));
                    }
                    rhs = replaceNames(rhs, values);
                }
                instructions.add(IrInstruction.parse(i.result == null ? rhs : values.get(i.result) + " = " + rhs));
            }
            copies.put(entry.getValue(), instructions);
        }
        return new GuardVersion(labels, values, copies);
    }

    private void applyOuterGuard(LoopInfo loop, String exit, IrInstruction compare,
                                 List<Map<String, String>> choices, List<Set<String>> reachable) {
        int[] next = {nextValueNumber()};
        String dispatch = "guard.dispatch." + next[0]++;
        String check = "%v" + next[0]++;
        String positiveEntry = choices.size() == 3 ? "guard.positive." + next[0]++ : dispatch;
        var versions = new ArrayList<GuardVersion>();
        for (int i = 0; i < choices.size(); i++) {
            versions.add(cloneGuardVersion(loop, i == 2 ? positiveEntry : dispatch,
                    choices.get(i), reachable.get(i), next));
        }
        var before = blocks.get(loop.preheader);
        before.set(before.size() - 1, IrInstruction.parse("br i1 "
                + terminator(loop.preheader).operands.get(0).value() + ", label %" + positiveEntry + ", label %" + exit));
        var after = blocks.get(exit);
        for (int n = 0; n < after.size() && after.get(n).opcode == IrInstruction.Opcode.PHI; n++) {
            IrInstruction phi = after.get(n);
            var incoming = new ArrayList<IrInstruction.PhiInput>();
            for (var input : phi.phiInputs) {
                if (!input.predecessor().equals(loop.latch)) {
                    incoming.add(input);
                    continue;
                }
                for (GuardVersion version : versions) {
                    var operand = input.value();
                    incoming.add(new IrInstruction.PhiInput(new IrInstruction.Operand(operand.type(),
                            version.values.getOrDefault(operand.value(), operand.value())),
                            version.labels.get(loop.latch)));
                }
            }
            after.set(n, phi.withPhiInputs(incoming));
        }
        blocks.keySet().removeAll(loop.blocks);
        if (versions.size() == 3) {
            String positive = "%v" + next[0]++;
            blocks.put(positiveEntry, new ArrayList<>(List.of(
                    IrInstruction.parse(positive + " = icmp slt i32 0, " + compare.operands.get(0).value()),
                    IrInstruction.parse("br i1 " + positive + ", label %" + dispatch + ", label %"
                            + versions.get(2).labels.get(loop.header)))));
        }
        blocks.put(dispatch, new ArrayList<>(List.of(
                IrInstruction.parse(check + " = " + compare.rhs),
                IrInstruction.parse("br i1 " + check + ", label %" + versions.get(0).labels.get(loop.header)
                        + ", label %" + versions.get(1).labels.get(loop.header)))));
        versions.forEach(version -> blocks.putAll(version.blocks));
        cleanControlFlow();
    }

    private void versionAffineOffsetLoop() {
        // One small versioned loop per function, including later reruns after inlining.
        if (blocks.keySet().stream().anyMatch(label -> label.contains("offset.dispatch."))) return;
        var predecessors = predecessors();
        var dominators = dominators(predecessors);
        var definitions = new HashMap<String, Definition>();
        blocks.forEach((label, body) -> body.stream().filter(i -> i.result != null)
                .forEach(i -> definitions.put(i.result, new Definition(label, i))));
        for (LoopInfo loop : findNaturalLoops(predecessors, dominators)) {
            if (loop.blocks.size() != 1 || protectedBlocks.contains(loop.header)) continue;
            List<IrInstruction> body = blocks.get(loop.header);
            if (body.size() < 8 || body.size() > 14 || body.stream().anyMatch(i -> switch (i.opcode) {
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
            if (test == null || !signedLessThan(test.instruction)) continue;
            String limit = test.instruction.operands.get(1).value();
            if (intConstant(limit) != null) continue;
            AffineIndex update = affineIndex(test.instruction.operands.get(0).value(), loop.header, definitions);
            if (update == null || update.offset != 1) continue;
            Integer start = intConstant(phiFrom(definitions.get(update.phi).instruction, loop.preheader));
            if (start == null || start < 0 || !startsBelowLimit(loop, start, limit, definitions)) continue;

            String arrayBase = null;
            long maximumOffset = 0;
            boolean compatible = true;
            int loads = 0;
            for (IrInstruction load : body) {
                if (load.opcode != IrInstruction.Opcode.LOAD) continue;
                loads++;
                Definition address = definitions.get(load.operands.get(0).value());
                if (address == null || !address.block.equals(loop.header) || !arrayIndex(address.instruction)
                        || !"i32".equals(arrayElementType(address.instruction.type.text()))) {
                    compatible = false;
                    break;
                }
                String base = address.instruction.operands.get(0).value();
                Definition baseDefinition = definitions.get(base);
                if (baseDefinition != null && baseDefinition.block.equals(loop.header)) {
                    compatible = false;
                    break;
                }
                AffineIndex index = affineIndex(address.instruction.operands.get(2).value(),
                        loop.header, definitions);
                if (index == null || !index.phi.equals(update.phi) || !fitsInt(start + index.offset)
                        || Math.abs(index.offset) > 16 || (arrayBase != null && !arrayBase.equals(base))) {
                    compatible = false;
                    break;
                }
                arrayBase = base;
                maximumOffset = Math.max(maximumOffset, index.offset);
            }
            if (!compatible || loads != 2 || maximumOffset < 2) continue;
            long safeLimit = (long) Integer.MAX_VALUE + 1 - maximumOffset;
            var facts = loopEntryFacts(loop, dominators.get(loop.preheader), predecessors, definitions);
            IndexRange knownLimit = facts.bounds.get(limit);
            if (knownLimit != null && knownLimit.max <= safeLimit) continue;
            if (!canCloneLoopExit(loop, exit, body)) continue;
            cloneOffsetLoop(loop, exit, limit, safeLimit);
            return;
        }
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

    private void cloneOffsetLoop(LoopInfo loop, String exit, String limit, long safeLimit) {
        int next = nextValueNumber();
        String dispatch = "offset.dispatch." + next;
        String fastEntry = "offset.entry." + next;
        String fast = "offset.fast." + next;
        String check = "%v" + next++;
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
        blocks.put(dispatch, new ArrayList<>(List.of(
                IrInstruction.parse(check + " = icmp sle i32 " + limit + ", " + safeLimit),
                IrInstruction.parse("br i1 " + check + ", label %" + fastEntry + ", label %" + loop.header))));
        blocks.put(fastEntry, new ArrayList<>(List.of(IrInstruction.parse("br label %" + fast))));
        blocks.put(fast, cloned);
    }

    private static IrInstruction.PhiInput renameOffsetInput(IrInstruction.PhiInput input,
            Map<String, String> values, String oldLoop, String newLoop, String oldEntry, String newEntry) {
        String predecessor = input.predecessor().equals(oldLoop) ? newLoop
                : input.predecessor().equals(oldEntry) ? newEntry : input.predecessor();
        var operand = input.value();
        return new IrInstruction.PhiInput(new IrInstruction.Operand(operand.type(),
                values.getOrDefault(operand.value(), operand.value())), predecessor);
    }

    private void strengthReduceLoopAddresses() {
        var predecessors = predecessors();
        var dominators = dominators(predecessors);
        for (LoopInfo loop : findNaturalLoops(predecessors, dominators)) {
            if (!java.util.Collections.disjoint(loop.blocks, protectedBlocks)) continue;
            var definitions = new HashMap<String, Definition>();
            var addressParents = new HashSet<String>();
            blocks.forEach((label, instructions) -> {
                for (IrInstruction instruction : instructions) {
                    if (instruction.result != null) {
                        definitions.put(instruction.result, new Definition(label, instruction));
                    }
                    if (instruction.opcode == IrInstruction.Opcode.GEP) {
                        addressParents.add(instruction.operands.get(0).value());
                    }
                }
            });
            var candidates = new ArrayList<AddressInduction>();
            var entryFacts = loopEntryFacts(loop, dominators.get(loop.preheader), predecessors, definitions);
            for (String label : loop.blocks) {
                if (!dominators.get(loop.latch).contains(label)) continue;
                for (IrInstruction instruction : blocks.get(label)) {
                    if (!arrayIndex(instruction) || addressParents.contains(instruction.result)) continue;
                    AddressInduction candidate = analyzeAddress(instruction, loop, definitions, entryFacts);
                    if (candidate != null) candidates.add(candidate);
                }
            }
            applyAddressInduction(loop, candidates);
        }
    }

    private static boolean arrayIndex(IrInstruction instruction) {
        return instruction.opcode == IrInstruction.Opcode.GEP
                && instruction.operands.size() == 3 && arrayElementType(instruction.type.text()) != null
                && instruction.operands.get(1).value().equals("0")
                && instruction.operands.get(2).type().text().equals("i32");
    }

    private AddressInduction analyzeAddress(IrInstruction address, LoopInfo loop,
                                            Map<String, Definition> definitions, LoopEntryFacts entryFacts) {
        var chain = new ArrayList<IrInstruction>();
        IrInstruction current = address;
        String base;
        while (true) {
            chain.add(current);
            base = current.operands.get(0).value();
            Definition parent = definitions.get(base);
            if (parent == null) {
                if (!base.startsWith("@") && !base.startsWith("%arg")) return null;
                break;
            }
            if (entryFacts.dominators.contains(parent.block)) break;
            if (!loop.blocks.contains(parent.block) || !arrayIndex(parent.instruction)
                    || !current.type.text().equals(arrayElementType(parent.instruction.type.text()))) return null;
            current = parent.instruction;
        }

        String phi = null;
        Induction induction = null;
        var indices = new ArrayList<IndexStep>();
        for (int i = chain.size() - 1; i >= 0; i--) {
            IrInstruction gep = chain.get(i);
            String operand = gep.operands.get(2).value();
            Integer constant = intConstant(operand);
            if (constant != null) {
                indices.add(new IndexStep(gep.type.text(), constant, false));
                continue;
            }
            AffineIndex affine = affineIndex(operand, loop.header, definitions);
            if (affine == null || (phi != null && !phi.equals(affine.phi))) return null;
            if (phi == null) {
                phi = affine.phi;
                induction = proveInduction(loop, phi, definitions, entryFacts);
                if (induction == null) return null;
            }
            if (shiftRange(new IndexRange(induction.min, induction.max), affine.offset) == null) return null;
            indices.add(new IndexStep(gep.type.text(), (int) (induction.initial + affine.offset), true));
        }
        if (induction == null) return null;
        try {
            long stride = 0;
            long width = 1;
            for (int i = indices.size() - 1; i >= 0; i--) {
                IndexStep index = indices.get(i);
                if (index.varying) stride = Math.addExact(stride, width);
                if (i != 0) {
                    int separator = index.type.indexOf(" x ");
                    width = Math.multiplyExact(width, Long.parseLong(index.type.substring(1, separator)));
                }
            }
            String element = arrayElementType(address.type.text());
            String pointerLimit = indices.size() == 1 && smallPointerElement(element)
                    ? induction.pointerLimit : null;
            return new AddressInduction(address, base, indices, element,
                    Math.multiplyExact(stride, induction.step), pointerLimit, induction.initial);
        } catch (ArithmeticException | NumberFormatException ignored) {
            return null;
        }
    }

    private LoopEntryFacts loopEntryFacts(LoopInfo loop, Set<String> dominators,
                                          Map<String, Set<String>> predecessors,
                                          Map<String, Definition> definitions) {
        var bounds = new HashMap<String, IndexRange>();
        for (String target : dominators) {
            Set<String> incoming = predecessors.get(target);
            if (incoming.size() != 1) continue;
            String source = incoming.iterator().next();
            if (loop.blocks.contains(source) || loop.blocks.contains(target)) continue;
            List<IrInstruction> instructions = blocks.get(source);
            IrInstruction branch = instructions.get(instructions.size() - 1);
            if (branch.successors.size() != 2 || branch.successors.get(0).equals(branch.successors.get(1))) continue;
            Definition test = definitions.get(branch.operands.get(0).value());
            if (test == null || !signedI32Comparison(test.instruction)) continue;
            IrInstruction comparison = test.instruction;
            String left = comparison.operands.get(0).value();
            String right = comparison.operands.get(1).value();
            Integer constant = intConstant(right);
            String value = left;
            boolean less = comparison.predicate.charAt(1) == 'l';
            boolean inclusive = comparison.predicate.endsWith("e");
            if (constant == null) {
                constant = intConstant(left);
                if (constant == null) continue;
                value = right;
                less = !less;
            }
            if (branch.successors.get(1).equals(target)) {
                less = !less;
                inclusive = !inclusive;
            }
            // The unique incoming edge to a dominating block was taken.
            long adjustment = inclusive ? 0 : 1;
            IndexRange edge = less ? new IndexRange(Integer.MIN_VALUE, constant - adjustment)
                    : new IndexRange(constant + adjustment, Integer.MAX_VALUE);
            bounds.merge(value, edge, (a, b) -> new IndexRange(Math.max(a.min, b.min),
                    Math.min(a.max, b.max)));
        }
        return new LoopEntryFacts(dominators, bounds);
    }

    private static boolean signedI32Comparison(IrInstruction instruction) {
        return instruction.opcode == IrInstruction.Opcode.ICMP
                && instruction.operands.get(0).type().text().equals("i32")
                && switch (instruction.predicate) {
                    case "slt", "sle", "sgt", "sge" -> true;
                    default -> false;
                };
    }

    private Induction proveInduction(LoopInfo loop, String phi, Map<String, Definition> definitions,
                                     LoopEntryFacts entryFacts) {
        IrInstruction variable = definitions.get(phi).instruction;
        if (variable.phiInputs.size() != 2) return null;
        Integer initial = null;
        String next = null;
        for (var input : variable.phiInputs) {
            if (input.predecessor().equals(loop.preheader)) initial = intConstant(input.value().value());
            if (input.predecessor().equals(loop.latch)) next = input.value().value();
        }
        if (initial == null || next == null) return null;
        AffineIndex recurrence = affineIndex(next, loop.header, definitions);
        if (recurrence == null || !recurrence.phi.equals(phi) || recurrence.offset == 0) return null;
        long step = recurrence.offset;

        List<IrInstruction> latch = blocks.get(loop.latch);
        IrInstruction branch = latch.get(latch.size() - 1);
        if (branch.successors.size() != 2 || !branch.successors.get(0).equals(loop.header)
                || loop.blocks.contains(branch.successors.get(1))) return null;
        Definition condition = definitions.get(branch.operands.get(0).value());
        if (condition == null || condition.instruction.opcode != IrInstruction.Opcode.ICMP) return null;
        IrInstruction compare = condition.instruction;
        if (!compare.operands.get(0).value().equals(next)) return null;
        String limit = compare.operands.get(1).value();
        Integer bound = intConstant(limit);
        if (bound == null) {
            Definition boundDefinition = definitions.get(limit);
            if (boundDefinition != null ? !entryFacts.dominators.contains(boundDefinition.block)
                    : !limit.startsWith("%arg")) return null;
        }
        IndexRange limitRange = bound != null ? new IndexRange(bound, bound)
                : entryFacts.bounds.getOrDefault(limit, new IndexRange(Integer.MIN_VALUE, Integer.MAX_VALUE));
        if (limitRange.min > limitRange.max) return null;

        // A taken back edge bounds the next index. Include the initial index
        // separately, even when the first iteration is entered unconditionally.
        long min = initial;
        long max = initial;
        if (step > 0 && (compare.predicate.equals("slt") || compare.predicate.equals("sle"))) {
            max = Math.max(max, limitRange.max - (compare.predicate.equals("slt") ? 1 : 0));
        } else if (step < 0 && (compare.predicate.equals("sgt") || compare.predicate.equals("sge"))) {
            min = Math.min(min, limitRange.min + (compare.predicate.equals("sgt") ? 1 : 0));
        } else {
            return null;
        }
        if (!fitsInt(min + step) || !fitsInt(max + step)) return null;
        String pointerLimit = initial >= 0 && step == 1 && compare.predicate.equals("slt")
                && (limitRange.min > initial || startsBelowLimit(loop, initial, limit, definitions))
                ? limit : null;
        return new Induction(initial, step, min, max, pointerLimit);
    }

    private boolean startsBelowLimit(LoopInfo loop, int start, String limit, Map<String, Definition> definitions) {
        List<IrInstruction> entry = blocks.get(loop.preheader);
        IrInstruction branch = entry.get(entry.size() - 1);
        if (branch.successors.size() != 2 || !branch.successors.get(0).equals(loop.header)) return false;
        Definition guard = definitions.get(branch.operands.get(0).value());
        return guard != null && guard.instruction.opcode == IrInstruction.Opcode.ICMP
                && guard.instruction.predicate.equals("slt")
                && guard.instruction.operands.get(0).value().equals(Integer.toString(start))
                && guard.instruction.operands.get(1).value().equals(limit);
    }

    private static boolean smallPointerElement(String type) {
        // Bound the total byte offset below the pointer index modulus.
        return type.equals("i32") || (smallArray(type) && type.endsWith("i32]"));
    }

    private record AffineIndex(String phi, long offset) {}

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

    private static IndexRange shiftRange(IndexRange range, long offset) {
        if (range == null) return null;
        long min = range.min + offset;
        long max = range.max + offset;
        return fitsInt(min) && fitsInt(max) ? new IndexRange(min, max) : null;
    }

    private List<LoopInfo> findNaturalLoops(Map<String, Set<String>> predecessors,
                                            Map<String, Set<String>> dominators) {
        var loops = new ArrayList<LoopInfo>();
        for (var entry : blocks.entrySet()) {
            String latch = entry.getKey();
            for (String header : successors(entry.getValue())) {
                if (!dominators.get(latch).contains(header)) continue;
                Set<String> loop = naturalLoop(header, latch, predecessors);
                var incoming = predecessors.get(header);
                var outside = new HashSet<>(incoming);
                outside.removeAll(loop);
                if (incoming.size() == 2 && outside.size() == 1) {
                    loops.add(new LoopInfo(header, latch, loop, outside.iterator().next()));
                }
            }
        }
        return loops;
    }

    private void applyAddressInduction(LoopInfo loop, List<AddressInduction> candidates) {
        if (candidates.isEmpty()) return;
        int next = nextValueNumber();
        List<IrInstruction> preheader = blocks.get(loop.preheader);
        List<IrInstruction> header = blocks.get(loop.header);
        List<IrInstruction> latch = blocks.get(loop.latch);
        // Keep existing recurrences in loops that write memory. Sharing a
        // pointer there can tie a load, store and backedge to the same update.
        boolean readOnly = loop.blocks.stream().flatMap(label -> blocks.get(label).stream())
                .noneMatch(instruction -> instruction.opcode == IrInstruction.Opcode.STORE
                        || instruction.opcode == IrInstruction.Opcode.CALL
                        || instruction.opcode == IrInstruction.Opcode.OTHER);
        int phiEnd = 0;
        while (phiEnd < header.size() && header.get(phiEnd).opcode == IrInstruction.Opcode.PHI) phiEnd++;
        boolean pointerExit = false;
        var replacements = new HashMap<String, String>();
        var addressPointers = new HashMap<String, String>();
        var streams = new HashMap<PointerStream, StreamAddress>();
        for (AddressInduction candidate : candidates) {
            String addressKey = candidate.address.rhs;
            String existing = addressPointers.get(addressKey);
            if (existing != null) {
                replacements.put(candidate.address.result, existing);
                blocks.get(blockContaining(candidate.address.result)).remove(candidate.address);
                continue;
            }
            // Same-array accesses with the same stride stay a constant
            // distance apart. Retain only one loop-carried pointer when the
            // byte displacement fits a signed 32-bit address displacement.
            PointerStream stream = readOnly && candidate.indices.size() == 1 && candidate.element.equals("i32")
                    ? new PointerStream(candidate.base, candidate.indices.get(0).type, candidate.stride)
                    : null;
            StreamAddress shared = stream == null ? null : streams.get(stream);
            int seedIndex = candidate.indices.get(0).seed;
            if (shared != null) {
                long displacement = (long) seedIndex - shared.seed;
                if (displacement != 0 && fitsInt(displacement * Integer.BYTES)) {
                    var block = blocks.get(blockContaining(candidate.address.result));
                    block.set(block.indexOf(candidate.address), IrInstruction.parse(candidate.address.result
                            + " = getelementptr i32, ptr " + shared.pointer + ", i64 " + displacement));
                    continue;
                }
            }
            String initial = "%v" + next++;
            String pointer = "%v" + next++;
            String increment = "%v" + next++;
            addressPointers.put(addressKey, pointer);
            if (stream != null) streams.putIfAbsent(stream, new StreamAddress(pointer, seedIndex));
            var seed = new StringBuilder(initial + " = getelementptr " + candidate.indices.get(0).type
                    + ", ptr " + candidate.base + ", i32 0");
            candidate.indices.forEach(index -> seed.append(", i32 ").append(index.seed));
            preheader.add(preheader.size() - 1, IrInstruction.parse(seed.toString()));
            header.add(phiEnd++, IrInstruction.parse(pointer + " = phi ptr [ " + initial
                    + ", %" + loop.preheader + " ], [ " + increment + ", %" + loop.latch + " ]"));
            latch.add(latch.size() - 1, IrInstruction.parse(increment + " = getelementptr "
                    + candidate.element + ", ptr " + pointer + ", i64 " + candidate.stride));
            replacements.put(candidate.address.result, pointer);
            // With a nonzero start, an extra end-pointer calculation pays
            // for itself when both offsets can leave the integer index behind.
            if (!pointerExit && candidate.pointerLimit != null
                    && (candidate.counterStart == 0
                    || sharesDisplacement(stream, seedIndex, candidates)
                    || OptimizationOptions.DEFER_PARTIAL_UNROLL)) {
                String distance = candidate.pointerLimit;
                if (candidate.counterStart != 0) {
                    distance = "%v" + next++;
                    preheader.add(preheader.size() - 1, IrInstruction.parse(distance + " = sub i32 "
                            + candidate.pointerLimit + ", " + candidate.counterStart));
                }
                String end = "%v" + next++;
                String test = "%v" + next++;
                preheader.add(preheader.size() - 1, IrInstruction.parse(end + " = getelementptr "
                        + candidate.element + ", ptr " + initial + ", i32 " + distance));
                latch.add(latch.size() - 1, IrInstruction.parse(test + " = icmp ne ptr "
                        + increment + ", " + end));
                int last = latch.size() - 1;
                IrInstruction branch = latch.get(last);
                latch.set(last, branch.withRhs(replaceNames(branch.rhs,
                        Map.of(branch.operands.get(0).value(), test))));
                pointerExit = true;
            }
        }
        blocks.forEach((label, block) -> {
            if (protectedBlocks.contains(label)) return;
            block.removeIf(instruction -> replacements.containsKey(instruction.result));
            block.replaceAll(instruction ->
                    instruction.withRhs(replaceNames(instruction.rhs, replacements)));
        });
    }

    private static boolean sharesDisplacement(PointerStream stream, int seed,
                                               List<AddressInduction> candidates) {
        return stream != null && candidates.stream().anyMatch(other ->
                other.indices.size() == 1 && other.base.equals(stream.base)
                        && other.indices.get(0).type.equals(stream.arrayType) && other.stride == stream.stride
                        && other.indices.get(0).seed != seed
                        && fitsInt(((long) other.indices.get(0).seed - seed) * Integer.BYTES));
    }

    private String blockContaining(String result) {
        for (var entry : blocks.entrySet()) {
            if (entry.getValue().stream().anyMatch(instruction ->
                    result.equals(instruction.result))) {
                return entry.getKey();
            }
        }
        throw new IllegalStateException("Missing definition: " + result);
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
