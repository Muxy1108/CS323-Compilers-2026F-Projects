package impl;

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

/** Fully unrolls static loops and partially unrolls dynamic single-block loops. */
final class LoopUnroller {
    private static final int MAX_TRIPS = 8;
    private static final int MAX_CLONED_INSTRUCTIONS = 64;
    private static final int MAX_FUNCTION_GROWTH = 128;
    private static final int PARTIAL_FACTOR = 2;
    private static final int VECTOR_LANES = 8;
    private static final boolean SHORT_DOT_LOOP =
            Boolean.parseBoolean(System.getProperty("p6.vector.short-dot", "true"));
    // Splitting a single stream into four-element chunks adds control flow
    // without changing access order or exposing any additional reuse.
    private static final boolean BLOCK_LINEAR_LOOPS = Boolean.getBoolean("p6.loop.block");
    private static final boolean LOOP_FUSION_ENABLED =
            Boolean.parseBoolean(System.getProperty("p6.loop.fusion", "true"));
    private static final boolean STORE_VECTORIZATION_ENABLED =
            Boolean.parseBoolean(System.getProperty("p6.vector.store", "true"));
    private static final Pattern LOCAL = Pattern.compile("%(?:v|merge)[0-9]+\\b");

    private record Induction(String phi, String update, int initial, long step) {}
    private record Plan(String header, String entry, String exit, int trips, int growth,
                        List<IrInstruction> phis, List<IrInstruction> body, Induction induction) {}
    private record PartialPlan(String header, String entry, String exit, String limit,
                               List<IrInstruction> phis, List<IrInstruction> body,
                               Induction induction) {}
    private record VectorPlan(String header, String entry, String exit, String limit,
                              List<IrInstruction> phis, List<IrInstruction> body,
                              IrInstruction accumulator, IrInstruction inductionPhi,
                              Induction induction, List<IrInstruction> loads,
                              String reducedValue, IrInstruction reduction) {}
    private record StoreVectorPlan(String header, String entry, String exit, String limit,
                                   IrInstruction inductionPhi, Induction induction,
                                   List<IrInstruction> body, List<IrInstruction> loads,
                                   IrInstruction store, String storedValue,
                                   List<String> sourceBases, String targetBase,
                                   boolean runtimeAliasGuard) {}
    private record FusedLoop(String header, String entry, String exit,
                             List<IrInstruction> phis, List<IrInstruction> body,
                             Induction induction, String limit) {}
    private record BlockPlan(String header, String entry, String exit, String limit,
                             List<IrInstruction> phis, List<IrInstruction> body,
                             Induction induction, int growth) {}
    private record CloneResult(List<IrInstruction> instructions,
                               Map<String, String> values) {}

    private LoopUnroller() {}

    static void unroll(Map<String, List<IrInstruction>> blocks) {
        unroll(blocks, Map.of());
    }

    static void unroll(Map<String, List<IrInstruction>> blocks,
                       Map<String, ScalarOptimizer.IndexRange> indexRanges) {
        unroll(blocks, indexRanges, Set.of());
    }

    static void unrollAroundMatrix(
            Map<String, List<IrInstruction>> blocks,
            Map<String, ScalarOptimizer.IndexRange> indexRanges,
            Set<String> protectedBlocks) {
        unroll(blocks, indexRanges, protectedBlocks);
    }

    static void vectorizeMatrix(
            Map<String, List<IrInstruction>> blocks, Set<String> protectedBlocks) {
        var next = new int[] {nextValueNumber(blocks)};
        vectorizeReductions(blocks, next, protectedBlocks, true, Map.of());
        vectorizeStores(blocks, next, protectedBlocks, true, Map.of());
    }

    private static void unroll(Map<String, List<IrInstruction>> blocks,
                               Map<String, ScalarOptimizer.IndexRange> indexRanges,
                               Set<String> protectedBlocks) {
        var next = new int[] {nextValueNumber(blocks)};
        int remaining = MAX_FUNCTION_GROWTH;
        for (String header : blocks.keySet()) {
            if (protectedBlocks.contains(header)) continue;
            List<IrInstruction> block = blocks.get(header);
            IrInstruction branch = block.get(block.size() - 1);
            if (branch.opcode != IrInstruction.Opcode.BR || !branch.successors.contains(header)) continue;
            Plan plan = analyze(blocks, header, branch);
            if (plan == null || plan.growth > remaining) continue;
            apply(blocks, plan, next);
            remaining -= Math.max(0, plan.growth);
        }
        fuseAdjacentLoops(blocks, next, indexRanges, protectedBlocks);
        vectorizeReductions(blocks, next, protectedBlocks, false, indexRanges);
        vectorizeStores(blocks, next, protectedBlocks, false, indexRanges);
        if (BLOCK_LINEAR_LOOPS) blockLoops(blocks, next, protectedBlocks);
        partialUnroll(blocks, next, protectedBlocks);
    }

    static void vectorizeOnly(Map<String, List<IrInstruction>> blocks) {
        var next = new int[] {nextValueNumber(blocks)};
        vectorizeReductions(blocks, next, Set.of(), false, Map.of());
        vectorizeStores(blocks, next, Set.of(), false, Map.of());
    }

    private static void blockLoops(Map<String, List<IrInstruction>> blocks, int[] next,
                                   Set<String> protectedBlocks) {
        int remaining = MAX_FUNCTION_GROWTH;
        for (String header : new ArrayList<>(blocks.keySet())) {
            if (!blocks.containsKey(header)) continue;
            if (protectedBlocks.contains(header)) continue;
            BlockPlan plan = analyzeBlock(blocks, header);
            if (plan == null || plan.growth > remaining) continue;
            applyBlock(blocks, plan, next);
            remaining -= Math.max(0, plan.growth);
        }
    }

    private static BlockPlan analyzeBlock(Map<String, List<IrInstruction>> blocks,
                                          String header) {
        List<IrInstruction> instructions = blocks.get(header);
        if (instructions.size() < 5) return null;
        IrInstruction branch = instructions.get(instructions.size() - 1);
        IrInstruction comparison = instructions.get(instructions.size() - 2);
        if (branch.opcode != IrInstruction.Opcode.BR || branch.successors.size() != 2
                || !branch.successors.get(0).equals(header)
                || branch.successors.get(1).equals(header)) return null;
        Set<String> incoming = new LinkedHashSet<>();
        blocks.forEach((name, body) -> {
            if (successors(body).contains(header)) incoming.add(name);
        });
        if (incoming.size() != 2 || !incoming.remove(header)) return null;
        String entry = incoming.iterator().next();
        int phiEnd = 0;
        while (phiEnd < instructions.size()
                && instructions.get(phiEnd).opcode == IrInstruction.Opcode.PHI) phiEnd++;
        if (phiEnd < 2 || comparison.opcode != IrInstruction.Opcode.ICMP
                || !comparison.predicate.equals("slt")) return null;
        List<IrInstruction> body = instructions.subList(phiEnd, instructions.size() - 2);
        if (body.stream().noneMatch(instruction ->
                instruction.opcode == IrInstruction.Opcode.STORE)
                || body.stream().anyMatch(instruction ->
                instruction.opcode == IrInstruction.Opcode.CALL
                        || instruction.opcode == IrInstruction.Opcode.ALLOCA
                        || instruction.opcode == IrInstruction.Opcode.OTHER
                        || instruction.terminator())) return null;
        var definitions = new HashMap<String, IrInstruction>();
        for (IrInstruction instruction : body) {
            if (instruction.result != null) definitions.put(instruction.result, instruction);
        }
        for (IrInstruction phi : instructions.subList(0, phiEnd)) {
            if (!phi.type.text().equals("i32")) continue;
            Induction induction = induction(phi, entry, header, definitions);
            if (induction != null && induction.step == 1
                    && induction.update.equals(comparison.operands.get(0).value())) {
                int growth = body.size() + phiEnd + 12;
                return new BlockPlan(header, entry, branch.successors.get(1),
                        comparison.operands.get(1).value(),
                        new ArrayList<>(instructions.subList(0, phiEnd)),
                        List.copyOf(body), induction, growth);
            }
        }
        return null;
    }

    private static void applyBlock(Map<String, List<IrInstruction>> blocks,
                                   BlockPlan plan, int[] next) {
        Set<String> labels = new LinkedHashSet<>(blocks.keySet());
        String innerHeader = freshLabel(labels, next, "block.inner");
        String innerBody = freshLabel(labels, next, "block.body");
        String outerBase = "%v" + next[0]++;
        var outerAccumulators = new HashMap<String, String>();
        var innerAccumulators = new HashMap<String, String>();
        for (IrInstruction phi : plan.phis) {
            if (!phi.result.equals(plan.induction.phi)) {
                outerAccumulators.put(phi.result, "%v" + next[0]++);
                innerAccumulators.put(phi.result, "%v" + next[0]++);
            }
        }
        String innerIndex = "%v" + next[0]++;
        String nextIndex = "%v" + next[0]++;
        String candidate = "%v" + next[0]++;
        String fullBlock = "%v" + next[0]++;
        String blockEnd = "%v" + next[0]++;
        String hasIteration = "%v" + next[0]++;

        var outer = new ArrayList<IrInstruction>();
        IrInstruction inductionPhi = plan.phis.stream()
                .filter(phi -> phi.result.equals(plan.induction.phi))
                .findFirst().orElseThrow();
        String initialIndex = phiValue(inductionPhi, plan.entry);
        outer.add(IrInstruction.parse(outerBase + " = phi i32 [ " + initialIndex
                + ", %" + plan.entry + " ], [ " + blockEnd + ", %" + innerHeader + " ]"));
        for (IrInstruction phi : plan.phis) {
            if (phi.result.equals(plan.induction.phi)) continue;
            outer.add(IrInstruction.parse(outerAccumulators.get(phi.result) + " = phi "
                    + phi.type.text() + " [ " + phiValue(phi, plan.entry)
                    + ", %" + plan.entry + " ], [ " + innerAccumulators.get(phi.result)
                    + ", %" + innerHeader + " ]"));
        }
        outer.add(IrInstruction.parse(candidate + " = add i32 " + outerBase
                + ", 4"));
        outer.add(IrInstruction.parse(fullBlock + " = icmp slt i32 " + candidate
                + ", " + plan.limit));
        outer.add(IrInstruction.parse(blockEnd + " = select i1 " + fullBlock
                + ", i32 " + candidate + ", i32 " + plan.limit));
        outer.add(IrInstruction.parse(hasIteration + " = icmp slt i32 " + outerBase
                + ", " + plan.limit));
        outer.add(IrInstruction.parse("br i1 " + hasIteration + ", label %"
                + innerHeader + ", label %" + plan.exit));

        var inner = new ArrayList<IrInstruction>();
        inner.add(IrInstruction.parse(innerIndex + " = phi i32 [ " + outerBase
                + ", %" + plan.header + " ], [ " + nextIndex + ", %" + innerBody + " ]"));
        for (IrInstruction phi : plan.phis) {
            if (phi.result.equals(plan.induction.phi)) continue;
            String innerName = innerAccumulators.get(phi.result);
            inner.add(IrInstruction.parse(innerName + " = phi " + phi.type.text()
                    + " [ " + outerAccumulators.get(phi.result) + ", %" + plan.header
                    + " ], [ %v" + next[0]++ + ", %" + innerBody + " ]"));
        }
        String innerCondition = "%v" + next[0]++;
        inner.add(IrInstruction.parse(innerCondition + " = icmp slt i32 " + innerIndex
                + ", " + blockEnd));
        inner.add(IrInstruction.parse("br i1 " + innerCondition + ", label %"
                + innerBody + ", label %" + plan.header));

        Map<String, String> starts = new HashMap<>();
        starts.put(plan.induction.phi, innerIndex);
        innerAccumulators.forEach(starts::put);
        CloneResult clone = cloneBody(plan.body, starts, next);
        var body = new ArrayList<>(clone.instructions);
        body.add(IrInstruction.parse("br label %" + innerHeader));

        // Fill the inner phi's backedge values now that cloned names exist.
        Map<String, String> nextValues = new HashMap<>();
        for (IrInstruction phi : plan.phis) {
            String backedge = phiValue(phi, plan.header);
            nextValues.put(phi.result, clone.values().getOrDefault(backedge, backedge));
        }
        inner.set(0, IrInstruction.parse(innerIndex + " = phi i32 [ " + outerBase
                + ", %" + plan.header + " ], [ " + nextValues.get(plan.induction.phi)
                + ", %" + innerBody + " ]"));
        int innerPhi = 1;
        for (IrInstruction phi : plan.phis) {
            if (phi.result.equals(plan.induction.phi)) continue;
            inner.set(innerPhi++, IrInstruction.parse(innerAccumulators.get(phi.result)
                    + " = phi " + phi.type.text() + " [ "
                    + outerAccumulators.get(phi.result) + ", %" + plan.header + " ], [ "
                    + nextValues.get(phi.result) + ", %" + innerBody + " ]"));
        }
        rewriteBlockedExit(blocks.get(plan.exit), plan, outerBase, outerAccumulators);
        blocks.put(plan.header, outer);
        blocks.put(innerHeader, inner);
        blocks.put(innerBody, body);
    }

    private static void rewriteBlockedExit(List<IrInstruction> exit, BlockPlan plan,
                                           String outerBase,
                                           Map<String, String> outerAccumulators) {
        var values = new HashMap<String, String>();
        values.put(plan.induction.update, outerBase);
        for (IrInstruction phi : plan.phis) {
            if (!phi.result.equals(plan.induction.phi)) {
                values.put(phiValue(phi, plan.header), outerAccumulators.get(phi.result));
            }
        }
        for (int i = 0; i < exit.size(); i++) {
            IrInstruction phi = exit.get(i);
            if (phi.opcode != IrInstruction.Opcode.PHI) break;
            var inputs = new ArrayList<IrInstruction.PhiInput>();
            for (IrInstruction.PhiInput input : phi.phiInputs) {
                if (input.predecessor().equals(plan.header)) {
                    String old = input.value().value();
                    inputs.add(new IrInstruction.PhiInput(
                            new IrInstruction.Operand(input.value().type(),
                                    values.getOrDefault(old, old)), plan.header));
                } else {
                    inputs.add(input);
                }
            }
            exit.set(i, phi.withPhiInputs(inputs));
        }
    }

    private static void fuseAdjacentLoops(
            Map<String, List<IrInstruction>> blocks, int[] next,
            Map<String, ScalarOptimizer.IndexRange> indexRanges,
            Set<String> protectedBlocks) {
        if (!LOOP_FUSION_ENABLED) return;
        boolean changed;
        do {
            changed = false;
            for (String firstHeader : new ArrayList<>(blocks.keySet())) {
                if (protectedBlocks.contains(firstHeader)) continue;
                FusedLoop first = analyzeFusedLoop(blocks, firstHeader);
                if (first == null) continue;
                List<IrInstruction> bridge = blocks.get(first.exit);
                if (bridge == null || successors(bridge).size() != 2
                        || bridge.stream().anyMatch(instruction ->
                        instruction.opcode == IrInstruction.Opcode.STORE
                                || instruction.opcode == IrInstruction.Opcode.CALL
                                || instruction.opcode == IrInstruction.Opcode.OTHER)) continue;
                String secondHeader = successors(bridge).stream()
                        .filter(target -> !target.equals(first.exit))
                        .findFirst().orElse(null);
                FusedLoop second = secondHeader == null ? null
                        : analyzeFusedLoop(blocks, secondHeader);
                if (second == null || protectedBlocks.contains(secondHeader)
                        || first.induction.initial != second.induction.initial
                        || first.induction.step != second.induction.step
                        || !first.limit.equals(second.limit)
                        || !secondInitializersDominate(second, first.entry, blocks)
                        || !fusionIsProfitable(first, second, blocks, indexRanges)) continue;
                applyFusion(blocks, first, second, next);
                changed = true;
                break;
            }
        } while (changed);
    }

    private static FusedLoop analyzeFusedLoop(Map<String, List<IrInstruction>> blocks,
                                              String header) {
        List<IrInstruction> instructions = blocks.get(header);
        if (instructions.size() < 4) return null;
        IrInstruction branch = instructions.get(instructions.size() - 1);
        IrInstruction comparison = instructions.get(instructions.size() - 2);
        if (branch.opcode != IrInstruction.Opcode.BR || branch.successors.size() != 2
                || !branch.successors.get(0).equals(header)) return null;
        Set<String> incoming = new LinkedHashSet<>();
        blocks.forEach((name, body) -> {
            if (successors(body).contains(header)) incoming.add(name);
        });
        if (incoming.size() != 2 || !incoming.remove(header)) return null;
        String entry = incoming.iterator().next();
        int phiEnd = 0;
        while (phiEnd < instructions.size()
                && instructions.get(phiEnd).opcode == IrInstruction.Opcode.PHI) phiEnd++;
        if (phiEnd == 0 || comparison.opcode != IrInstruction.Opcode.ICMP
                || !comparison.predicate.equals("slt")) return null;
        var definitions = new HashMap<String, IrInstruction>();
        for (IrInstruction instruction : instructions.subList(phiEnd, instructions.size() - 1)) {
            if (instruction.result != null) definitions.put(instruction.result, instruction);
        }
        for (IrInstruction phi : instructions.subList(0, phiEnd)) {
            if (!phi.type.text().equals("i32")) continue;
            Induction induction = induction(phi, entry, header, definitions);
            if (induction != null && induction.step == 1
                    && induction.update.equals(comparison.operands.get(0).value())) {
                return new FusedLoop(header, entry, branch.successors.get(1),
                        List.copyOf(instructions.subList(0, phiEnd)),
                        List.copyOf(instructions.subList(phiEnd, instructions.size() - 1)),
                        induction, comparison.operands.get(1).value());
            }
        }
        return null;
    }

    private static boolean secondInitializersDominate(FusedLoop second, String fusedEntry,
                                                      Map<String, List<IrInstruction>> blocks) {
        Set<String> dominant = new LinkedHashSet<>();
        for (IrInstruction instruction : blocks.get(fusedEntry)) {
            if (instruction.result != null) dominant.add(instruction.result);
        }
        for (IrInstruction phi : second.phis) {
            String initial = phiValue(phi, second.entry);
            if (initial == null) return false;
            if (initial.startsWith("%v") && !dominant.contains(initial)
                    && integer(initial) == null) return false;
        }
        return true;
    }

    private static boolean fusionIsProfitable(FusedLoop first, FusedLoop second,
                                              Map<String, List<IrInstruction>> blocks,
                                              Map<String, ScalarOptimizer.IndexRange> indexRanges) {
        var definitions = new HashMap<String, IrInstruction>();
        blocks.values().forEach(instructions -> instructions.stream()
                .filter(instruction -> instruction.result != null)
                .forEach(instruction -> definitions.put(instruction.result, instruction)));
        Set<String> firstRoots = memoryRoots(first.body, definitions);
        Set<String> secondRoots = memoryRoots(second.body, definitions);
        boolean aliasFree = firstRoots != null && secondRoots != null
                && !ScalarOptimizer.memoryMayOverlapAcrossLoops(
                first.body, second.body, blocks, indexRanges);
        var roots = new LinkedHashSet<String>();
        if (firstRoots != null) roots.addAll(firstRoots);
        if (secondRoots != null) roots.addAll(secondRoots);
        int memoryOperations = memoryOperations(first.body) + memoryOperations(second.body);
        int arithmeticOperations = arithmeticOperations(first.body)
                + arithmeticOperations(second.body);
        int carriedValues = first.phis.size() + second.phis.size() - 2;
        LoopFusionCostModel.Decision estimate = LoopFusionCostModel.estimate(
                memoryOperations, arithmeticOperations, roots.size(), aliasFree,
                carriedValues);
        return estimate.fuse();
    }

    private static int memoryOperations(List<IrInstruction> body) {
        return (int) body.stream().filter(instruction ->
                instruction.opcode == IrInstruction.Opcode.LOAD
                        || instruction.opcode == IrInstruction.Opcode.STORE).count();
    }

    private static int arithmeticOperations(List<IrInstruction> body) {
        return (int) body.stream().filter(instruction ->
                instruction.opcode == IrInstruction.Opcode.ADD
                        || instruction.opcode == IrInstruction.Opcode.SUB
                        || instruction.opcode == IrInstruction.Opcode.MUL
                        || instruction.opcode == IrInstruction.Opcode.AND
                        || instruction.opcode == IrInstruction.Opcode.ASHR
                        || instruction.opcode == IrInstruction.Opcode.LSHR).count();
    }

    private static Set<String> memoryRoots(List<IrInstruction> body,
                                           Map<String, IrInstruction> definitions) {
        var roots = new LinkedHashSet<String>();
        for (IrInstruction instruction : body) {
            if (instruction.opcode == IrInstruction.Opcode.CALL) return null;
            if (instruction.opcode != IrInstruction.Opcode.LOAD
                    && instruction.opcode != IrInstruction.Opcode.STORE) continue;
            String pointer = instruction.opcode == IrInstruction.Opcode.LOAD
                    ? instruction.operands.get(0).value()
                    : instruction.operands.get(1).value();
            String root = ScalarOptimizer.pointerRoot(pointer, definitions,
                    new HashSet<>(), true);
            if (root == null) return null;
            roots.add(root);
        }
        return roots;
    }

    private static void applyFusion(Map<String, List<IrInstruction>> blocks,
                                    FusedLoop first, FusedLoop second, int[] next) {
        var bridgeAliases = new HashMap<String, String>();
        for (IrInstruction bridgePhi : blocks.get(first.exit)) {
            if (bridgePhi.opcode != IrInstruction.Opcode.PHI) break;
            String initial = phiValue(bridgePhi, first.entry);
            String backedge = phiValue(bridgePhi, first.header);
            if (initial == null || backedge == null) continue;
            for (IrInstruction phi : first.phis) {
                if (phi.type.text().equals(bridgePhi.type.text())
                        && initial.equals(phiValue(phi, first.entry))
                        && backedge.equals(phiValue(phi, first.header))) {
                    bridgeAliases.put(bridgePhi.result, phi.result);
                    break;
                }
            }
        }
        Map<String, String> firstStarts = new HashMap<>();
        first.phis.forEach(phi -> firstStarts.put(phi.result, phi.result));
        CloneResult firstClone = cloneBody(first.body, firstStarts, next);
        Map<String, String> firstNext = nextPhiValues(
                first.phis, first.header, firstClone.values());
        var firstBackedgeNext = new HashMap<String, String>();
        for (IrInstruction phi : first.phis) {
            firstBackedgeNext.put(phiValue(phi, first.header),
                    firstNext.get(phi.result));
        }

        Map<String, String> secondStarts = new HashMap<>();
        for (IrInstruction phi : second.phis) {
            secondStarts.put(phi.result, phi.result.equals(second.induction.phi)
                    ? first.induction.phi : phi.result);
        }
        bridgeAliases.forEach((bridge, firstPhi) ->
                secondStarts.put(bridge, firstNext.get(firstPhi)));
        var secondBody = second.body.subList(0, second.body.size() - 1);
        CloneResult secondClone = cloneBody(secondBody, secondStarts, next);
        Map<String, String> secondNext = new HashMap<>();
        for (IrInstruction phi : second.phis) {
            String backedge = phiValue(phi, second.header);
            secondNext.put(phi.result,
                    secondClone.values().getOrDefault(backedge, backedge));
        }
        var secondBackedgeNext = new HashMap<String, String>();
        for (IrInstruction phi : second.phis) {
            secondBackedgeNext.put(phiValue(phi, second.header),
                    secondNext.get(phi.result));
        }

        var header = new ArrayList<IrInstruction>();
        for (IrInstruction phi : first.phis) {
            header.add(rewritePhiBackedge(phi, first.header, first.header,
                    firstNext.get(phi.result)));
        }
        for (IrInstruction phi : second.phis) {
            if (phi.result.equals(second.induction.phi)) continue;
            String initial = phiValue(phi, second.entry);
            header.add(IrInstruction.parse(phi.result + " = phi " + phi.type.text()
                    + " [ " + initial + ", %" + first.entry + " ], [ "
                    + secondNext.get(phi.result) + ", %" + first.header + " ]"));
        }
        header.addAll(firstClone.instructions);
        header.addAll(secondClone.instructions);
        IrInstruction firstComparison = blocks.get(first.header)
                .get(blocks.get(first.header).size() - 2);
        String condition = firstClone.values().getOrDefault(firstComparison.result,
                firstComparison.result);
        header.add(IrInstruction.parse("br i1 " + condition + ", label %"
                + first.header + ", label %" + second.exit));

        List<IrInstruction> finalExit = blocks.get(second.exit);
        var carryPhiNames = new HashMap<String, String>();
        var carryPhis = new ArrayList<IrInstruction>();
        for (var alias : bridgeAliases.entrySet()) {
            IrInstruction source = first.phis.stream()
                    .filter(phi -> phi.result.equals(alias.getValue()))
                    .findFirst().orElseThrow();
            String name = "%v" + next[0]++;
            carryPhiNames.put(alias.getKey(), name);
            carryPhis.add(IrInstruction.parse(name + " = phi " + source.type.text()
                    + " [ " + phiValue(source, first.entry) + ", %" + first.entry + " ], [ "
                    + firstNext.get(source.result) + ", %" + first.header + " ]"));
        }
        if (!carryPhiNames.isEmpty()) {
            finalExit.replaceAll(instruction ->
                    instruction.withRhs(rename(instruction.rhs, carryPhiNames)));
            finalExit.addAll(0, carryPhis);
        }
        rewriteFusedExit(finalExit, second, first.entry, first.header,
                secondBackedgeNext, firstBackedgeNext);
        blocks.values().forEach(instructions -> {
            int last = instructions.size() - 1;
            IrInstruction terminator = instructions.get(last);
            if (terminator.opcode == IrInstruction.Opcode.BR
                    && terminator.rhs.contains("label %" + first.exit)) {
                instructions.set(last, IrInstruction.parse(terminator.rhs.replace(
                        "label %" + first.exit, "label %" + second.exit)));
            }
        });
        blocks.put(first.header, header);
        blocks.remove(first.exit);
        blocks.remove(second.header);
    }

    private static IrInstruction rewritePhiBackedge(IrInstruction phi, String oldPred,
                                                    String newPred, String value) {
        var inputs = new ArrayList<IrInstruction.PhiInput>();
        for (IrInstruction.PhiInput input : phi.phiInputs) {
            inputs.add(input.predecessor().equals(oldPred)
                    ? new IrInstruction.PhiInput(
                    new IrInstruction.Operand(input.value().type(), value), newPred)
                    : input);
        }
        return phi.withPhiInputs(inputs);
    }

    private static void rewriteFusedExit(List<IrInstruction> exit, FusedLoop second,
                                         String fusedEntry, String predecessor,
                                         Map<String, String> secondNext,
                                         Map<String, String> firstNext) {
        for (int i = 0; i < exit.size(); i++) {
            IrInstruction phi = exit.get(i);
            if (phi.opcode != IrInstruction.Opcode.PHI) break;
            var inputs = new ArrayList<IrInstruction.PhiInput>();
            for (IrInstruction.PhiInput input : phi.phiInputs) {
                if (input.predecessor().equals(second.header)) {
                    String old = input.value().value();
                    String value = secondNext.getOrDefault(old,
                            firstNext.getOrDefault(old, old));
                    inputs.add(new IrInstruction.PhiInput(
                            new IrInstruction.Operand(input.value().type(), value), predecessor));
                } else if (input.predecessor().equals(second.entry)) {
                    inputs.add(new IrInstruction.PhiInput(input.value(), fusedEntry));
                } else {
                    inputs.add(input);
                }
            }
            exit.set(i, phi.withPhiInputs(inputs));
        }
    }

    private static void vectorizeReductions(
            Map<String, List<IrInstruction>> blocks, int[] next,
            Set<String> protectedBlocks, boolean matrixOnly,
            Map<String, ScalarOptimizer.IndexRange> indexRanges) {
        for (String header : new ArrayList<>(blocks.keySet())) {
            if (!blocks.containsKey(header)) continue;
            if (header.startsWith("store.scalar.") || header.startsWith("simd.tail.")) continue;
            boolean protectedHeader = protectedBlocks.contains(header);
            if (matrixOnly != protectedHeader) continue;
            VectorPlan plan = analyzeVector(blocks, header);
            // Explicit vectors at Clang -O0 need enough per-element work to
            // repay extraction and vector spills. Start with transformed loads.
            String start = plan == null ? null
                    : phiValue(plan.inductionPhi, plan.entry);
            boolean costlyShortReduction = plan != null
                    && canSeparateShortDot(blocks, plan, start);
            int minimumTrips = matrixOnly ? VECTOR_LANES
                    : OptimizationOptions.SCALAR_SHORT_REDUCTION && costlyShortReduction
                    ? LoopProfitabilityPolicy.minimumReductionVectorTrips(VECTOR_LANES)
                    : VECTOR_LANES;
            if (plan != null && mayHaveVectorTrip(plan.inductionPhi, plan.entry,
                    plan.limit, indexRanges, minimumTrips)) {
                applyVector(blocks, plan, next,
                        !matrixOnly && SHORT_DOT_LOOP,
                        minimumTrips);
            }
        }
    }

    private static void vectorizeStores(
            Map<String, List<IrInstruction>> blocks, int[] next,
            Set<String> protectedBlocks, boolean matrixOnly,
            Map<String, ScalarOptimizer.IndexRange> indexRanges) {
        if (!STORE_VECTORIZATION_ENABLED) return;
        for (String header : new ArrayList<>(blocks.keySet())) {
            if (!blocks.containsKey(header)) continue;
            if (header.startsWith("store.scalar.") || header.startsWith("simd.tail.")) continue;
            boolean protectedHeader = protectedBlocks.contains(header);
            if (matrixOnly != protectedHeader) continue;
            StoreVectorPlan plan = analyzeStoreVector(blocks, header);
            int minimumTrips = matrixOnly ? VECTOR_LANES
                    : OptimizationOptions.COST_SHORT_STORE
                    ? LoopProfitabilityPolicy.minimumStoreVectorTrips(VECTOR_LANES)
                    : VECTOR_LANES;
            if (plan != null && mayHaveVectorTrip(plan.inductionPhi, plan.entry,
                    plan.limit, indexRanges, minimumTrips)) {
                applyStoreVector(blocks, plan, next, minimumTrips);
            }
        }
    }

    private static boolean mayHaveVectorTrip(
            IrInstruction induction, String entry, String limit,
            Map<String, ScalarOptimizer.IndexRange> indexRanges, int minimumTrips) {
        Integer start = integer(phiValue(induction, entry));
        Integer end = integer(limit);
        ScalarOptimizer.IndexRange range = indexRanges.get(induction.result);
        return !LoopProfitabilityPolicy.provenShorterThan(start, end, range, minimumTrips);
    }

    private static StoreVectorPlan analyzeStoreVector(
            Map<String, List<IrInstruction>> blocks, String header) {
        if (header.startsWith("store.scalar.") || header.startsWith("simd.tail.")) return null;
        List<IrInstruction> instructions = blocks.get(header);
        if (instructions.size() < 6) return null;
        IrInstruction branch = instructions.get(instructions.size() - 1);
        IrInstruction comparison = instructions.get(instructions.size() - 2);
        if (branch.opcode != IrInstruction.Opcode.BR || branch.successors.size() != 2
                || !branch.successors.get(0).equals(header)
                || branch.successors.get(1).equals(header)) return null;
        Set<String> incoming = new LinkedHashSet<>();
        blocks.forEach((name, body) -> {
            if (successors(body).contains(header)) incoming.add(name);
        });
        if (incoming.size() != 2 || !incoming.remove(header)) return null;
        String entry = incoming.iterator().next();
        IrInstruction guard = blocks.get(entry).get(blocks.get(entry).size() - 1);
        if (guard.opcode != IrInstruction.Opcode.BR
                || !guard.successors.equals(List.of(header, branch.successors.get(1)))) return null;
        int phiEnd = 0;
        while (phiEnd < instructions.size()
                && instructions.get(phiEnd).opcode == IrInstruction.Opcode.PHI) phiEnd++;
        if (phiEnd != 1 || comparison.opcode != IrInstruction.Opcode.ICMP
                || !comparison.predicate.equals("slt")
                || !comparison.operands.get(0).type().text().equals("i32")) return null;
        List<IrInstruction> body = instructions.subList(phiEnd, instructions.size() - 2);
        if (body.stream().anyMatch(instruction -> instruction.opcode == IrInstruction.Opcode.CALL
                || instruction.opcode == IrInstruction.Opcode.ALLOCA
                || instruction.opcode == IrInstruction.Opcode.OTHER
                || instruction.terminator())) return null;
        var definitions = instructionMap(body);
        var allDefinitions = new HashMap<String, IrInstruction>();
        blocks.values().forEach(block -> block.stream()
                .filter(instruction -> instruction.result != null)
                .forEach(instruction -> allDefinitions.put(instruction.result, instruction)));
        IrInstruction inductionPhi = instructions.get(0);
        Induction induction = induction(inductionPhi, entry, header, definitions, true);
        if (induction == null || induction.step != 1
                || !induction.update.equals(comparison.operands.get(0).value())) return null;
        var loads = new ArrayList<IrInstruction>();
        IrInstruction store = null;
        for (IrInstruction instruction : body) {
            if (instruction.opcode == IrInstruction.Opcode.LOAD
                    && instruction.type.text().equals("i32")) {
                if (loads.size() == 4) return null;
                loads.add(instruction);
            }
            if (instruction.opcode == IrInstruction.Opcode.STORE
                    && instruction.operands.get(0).type().text().equals("i32")) {
                IrInstruction address = definitions.get(
                        instruction.operands.get(1).value());
                if (address != null && address.opcode == IrInstruction.Opcode.GEP
                        && address.operands.size() == 3
                        && address.operands.get(2).value().equals(inductionPhi.result)) {
                    if (store != null) return null;
                    store = instruction;
                }
            }
        }
        if (loads.isEmpty() || store == null) return null;
        IrInstruction target = definitions.get(store.operands.get(1).value());
        if (target == null || target.opcode != IrInstruction.Opcode.GEP
                || !target.operands.get(2).value().equals(inductionPhi.result)) return null;
        String targetRoot = ScalarOptimizer.pointerRoot(target.operands.get(0).value(),
                allDefinitions, new HashSet<>(), true);
        if (targetRoot == null) return null;
        var sourceBases = new ArrayList<String>();
        var sourceRoots = new ArrayList<String>();
        for (IrInstruction load : loads) {
            IrInstruction source = definitions.get(load.operands.get(0).value());
            if (source == null || source.opcode != IrInstruction.Opcode.GEP
                    || source.operands.size() != 3
                    || !source.operands.get(2).value().equals(inductionPhi.result)) return null;
            String sourceBase = source.operands.get(0).value();
            String sourceRoot = ScalarOptimizer.pointerRoot(sourceBase,
                    allDefinitions, new HashSet<>(), true);
            if (sourceRoot == null) return null;
            if (sourceRoot.equals(targetRoot)
                    && !equivalentPointerBase(sourceBase,
                    target.operands.get(0).value(), allDefinitions)) return null;
            sourceBases.add(sourceBase);
            sourceRoots.add(sourceRoot);
        }
        var usedLoads = new LinkedHashSet<IrInstruction>();
        if (!vectorExpression(store.operands.get(0).value(), definitions,
                loads.stream().map(load -> load.result).toList(), usedLoads)
                || usedLoads.size() != loads.size()) return null;
        if (loads.size() > 1 && sourceRoots.contains(targetRoot)) {
            // Multi-source in-place updates need an alias guard and spill two
            // input vectors at -O0; the local 512x512 experiment did not repay it.
            return null;
        }
        boolean aliasGuard = targetRoot.matches("%arg[0-9]+")
                || sourceRoots.stream().anyMatch(root -> root.matches("%arg[0-9]+"));
        return new StoreVectorPlan(header, entry, branch.successors.get(1),
                comparison.operands.get(1).value(), inductionPhi, induction,
                List.copyOf(body), List.copyOf(loads), store,
                store.operands.get(0).value(), List.copyOf(sourceBases),
                target.operands.get(0).value(), aliasGuard);
    }

    private static void applyStoreVector(Map<String, List<IrInstruction>> blocks,
                                         StoreVectorPlan plan, int[] next,
                                         int minimumTrips) {
        Set<String> labels = new LinkedHashSet<>(blocks.keySet());
        String vector = freshLabel(labels, next);
        String tailHeader = freshLabel(labels, next, "simd.tail");
        String tailBody = freshLabel(labels, next, "simd.tail");
        String vectorIndex = "%v" + next[0]++;
        String nextIndex = "%v" + next[0]++;
        String vectorType = vectorType(VECTOR_LANES);
        String start = phiValue(plan.inductionPhi, plan.entry);
        boolean scalarFast = OptimizationOptions.COST_SHORT_STORE && plan.runtimeAliasGuard
                && canUseStoreScalarFast(blocks, plan);
        String scalarEntry = scalarFast
                ? freshLabel(labels, next, "store.scalar.entry")
                : plan.runtimeAliasGuard ? freshLabel(labels, next) : tailBody;
        String scalarBody = scalarFast
                ? freshLabel(labels, next, "store.scalar.body") : null;
        String tailEntry;

        var header = new ArrayList<IrInstruction>();
        String canVector = fullChunk(header, plan.limit, start, next, minimumTrips);
        var bodyDefinitions = instructionMap(plan.body);
        // The base may be aligned while base + start is not. SPL i32
        // accesses guarantee four bytes; retain all overlap checks.
        String vectorEntry = plan.header;
        if (plan.runtimeAliasGuard) {
            vectorEntry = freshLabel(labels, next);
            String aliasEntry = scalarFast ? freshLabel(labels, next, "store.alias.scalar") : scalarEntry;
            header.add(IrInstruction.parse("br i1 " + canVector + ", label %"
                    + vectorEntry + ", label %" + scalarEntry));
            var checks = new ArrayList<IrInstruction>();
            String safe = null;
            var hoisted = new HashSet<String>();
            addPointerDefinitions(plan.targetBase, bodyDefinitions, hoisted, checks);
            for (String sourceBase : new LinkedHashSet<>(plan.sourceBases)) {
                addPointerDefinitions(sourceBase, bodyDefinitions, hoisted, checks);
                String aliasSafe = aliasSafeCondition(sourceBase, plan.targetBase, checks, next);
                safe = safe == null ? aliasSafe : combineI1(safe, aliasSafe, checks, next);
            }
            checks.add(IrInstruction.parse("br i1 " + safe + ", label %"
                    + vector + ", label %" + aliasEntry));
            blocks.put(vectorEntry, checks);
            if (scalarFast) {
                blocks.put(aliasEntry, new ArrayList<>(List.of(IrInstruction.parse("br label %" + tailBody))));
                tailEntry = aliasEntry;
            } else {
                blocks.put(scalarEntry, new ArrayList<>(List.of(IrInstruction.parse("br label %" + tailBody))));
                tailEntry = scalarEntry;
            }
        } else {
            header.add(IrInstruction.parse("br i1 " + canVector + ", label %"
                    + vector + ", label %" + (scalarFast ? scalarEntry : tailBody)));
            tailEntry = plan.header;
        }

        var expressionInstructions = new LinkedHashSet<IrInstruction>();
        collectExpressionInstructions(plan.storedValue, bodyDefinitions, expressionInstructions);
        var replacements = new HashMap<String, String>();
        replacements.put(plan.induction.phi, vectorIndex);
        var vectorBody = new ArrayList<IrInstruction>();
        vectorBody.add(IrInstruction.parse(vectorIndex + " = phi i32 [ " + start
                + ", %" + vectorEntry + " ], [ " + nextIndex + ", %" + vector + " ]"));
        for (IrInstruction instruction : plan.body) {
            if (plan.loads.contains(instruction) || instruction == plan.store
                    || expressionInstructions.contains(instruction)
                    || plan.induction.update.equals(instruction.result)) continue;
            String rhs = rename(instruction.rhs, replacements);
            if (instruction.result != null) {
                String name = "%v" + next[0]++;
                vectorBody.add(IrInstruction.parse(name + " = " + rhs));
                replacements.put(instruction.result, name);
            } else {
                vectorBody.add(IrInstruction.parse(rhs));
            }
        }
        var vectorLoads = new HashMap<String, String>();
        for (IrInstruction load : plan.loads) {
            String sourcePointer = replacements.getOrDefault(
                    load.operands.get(0).value(), load.operands.get(0).value());
            String chunk = "%v" + next[0]++;
            vectorBody.add(IrInstruction.parse(chunk + " = load " + vectorType
                    + ", ptr " + sourcePointer + ", align 4"));
            vectorLoads.put(load.result, chunk);
        }
        String vectorValue = vectorOperand(plan.storedValue, bodyDefinitions,
                vectorLoads, vectorType, vectorBody, next);
        String targetPointer = replacements.getOrDefault(
                plan.store.operands.get(1).value(), plan.store.operands.get(1).value());
        vectorBody.add(IrInstruction.parse("store " + vectorType + " " + vectorValue
                + ", ptr " + targetPointer + ", align 4"));
        vectorBody.add(IrInstruction.parse(nextIndex + " = add i32 " + vectorIndex
                + ", " + VECTOR_LANES));
        String more = fullChunk(vectorBody, plan.limit, nextIndex, next);
        vectorBody.add(IrInstruction.parse("br i1 " + more + ", label %" + vector
                + ", label %" + tailHeader));

        String done = plan.exit;
        var tail = new ArrayList<IrInstruction>();
        branchIfRemaining(tail, nextIndex, plan.limit, tailBody, done, next);
        String scalarIndex = "%v" + next[0]++;
        CloneResult clone = cloneBody(plan.body, Map.of(plan.induction.phi, scalarIndex), next);
        String scalarNext = clone.values.get(plan.induction.update);
        var scalar = new ArrayList<IrInstruction>();
        scalar.add(tailPhi(scalarIndex, start, tailEntry,
                nextIndex, tailHeader, scalarNext, tailBody));
        scalar.addAll(clone.instructions);
        String pointerTest = null;
        if (start.equals("0")
                && positiveTripGuard(blocks.get(plan.entry), plan.limit)) {
            pointerTest = advanceTailPointers(scalar, scalarIndex, tailEntry, tail, tailHeader,
                    nextIndex, tailBody, next, blocks.get(plan.entry), plan.limit);
        }
        if (pointerTest == null) {
            branchIfRemaining(scalar, scalarNext, plan.limit, tailBody, done, next);
        } else {
            scalar.add(IrInstruction.parse("br i1 " + pointerTest + ", label %" + tailBody
                    + ", label %" + done));
        }

        rewriteVectorExit(blocks.get(plan.exit), plan.header, tailHeader,
                Map.of(plan.induction.update, nextIndex), tailBody,
                Map.of(plan.induction.update, scalarNext));
        blocks.put(plan.header, header);
        blocks.put(vector, vectorBody);
        blocks.put(tailHeader, tail);
        blocks.put(tailBody, scalar);
        if (scalarFast) {
            emitStoreScalarFast(blocks, plan, scalarEntry, scalarBody, start, next);
        }
    }

    private static boolean canUseStoreScalarFast(
            Map<String, List<IrInstruction>> blocks, StoreVectorPlan plan) {
        List<IrInstruction> exit = blocks.get(plan.exit);
        return exit != null && (exit.isEmpty()
                || exit.get(0).opcode != IrInstruction.Opcode.PHI);
    }

    private static void emitStoreScalarFast(
            Map<String, List<IrInstruction>> blocks, StoreVectorPlan plan,
            String entry, String body, String start, int[] next) {
        String pair = freshLabel(new LinkedHashSet<>(blocks.keySet()), next, "store.scalar.pair");
        String epilogue = freshLabel(new LinkedHashSet<>(blocks.keySet()), next, "store.scalar.epilogue");
        String single = freshLabel(new LinkedHashSet<>(blocks.keySet()), next, "store.scalar.single");
        String index = "%v" + next[0]++;
        String afterIndex = "%v" + next[0]++;
        String afterPair = "%v" + next[0]++;
        String canPair = "%v" + next[0]++;

        var loopBody = new ArrayList<IrInstruction>();
        loopBody.add(IrInstruction.parse(index + " = phi i32 [ " + start
                + ", %" + entry + " ], [ " + afterPair + ", %" + pair + " ]"));
        loopBody.add(IrInstruction.parse(afterIndex + " = add i32 " + index + ", 1"));
        loopBody.add(IrInstruction.parse(canPair + " = icmp slt i32 "
                + afterIndex + ", " + plan.limit));
        loopBody.add(IrInstruction.parse("br i1 " + canPair
                + ", label %" + pair + ", label %" + epilogue));

        var iteration = plan.body.stream()
                .filter(instruction -> !plan.induction.update.equals(instruction.result))
                .toList();
        CloneResult first = cloneBody(iteration,
                Map.of(plan.induction.phi, index), next);
        CloneResult second = cloneBody(iteration,
                Map.of(plan.induction.phi, afterIndex), next);
        var pairBody = new ArrayList<IrInstruction>();
        pairBody.addAll(first.instructions);
        pairBody.addAll(second.instructions);
        pairBody.add(IrInstruction.parse(afterPair + " = add i32 " + afterIndex + ", 1"));
        pairBody.add(IrInstruction.parse("br label %" + body));

        var epilogueBody = new ArrayList<IrInstruction>();
        String hasOne = "%v" + next[0]++;
        epilogueBody.add(IrInstruction.parse(hasOne + " = icmp slt i32 "
                + index + ", " + plan.limit));
        epilogueBody.add(IrInstruction.parse("br i1 " + hasOne
                + ", label %" + single + ", label %" + plan.exit));
        CloneResult remaining = cloneBody(iteration,
                Map.of(plan.induction.phi, index), next);
        var singleBody = new ArrayList<>(remaining.instructions);
        singleBody.add(IrInstruction.parse("br label %" + plan.exit));

        blocks.put(entry, new ArrayList<>(List.of(IrInstruction.parse("br label %" + body))));
        blocks.put(body, loopBody);
        blocks.put(pair, pairBody);
        blocks.put(epilogue, epilogueBody);
        blocks.put(single, singleBody);
    }

    private static boolean positiveTripGuard(List<IrInstruction> entry, String limit) {
        IrInstruction branch = entry.get(entry.size() - 1);
        IrInstruction check = instructionMap(entry).get(branch.operands.get(0).value());
        return check != null && check.opcode == IrInstruction.Opcode.ICMP
                && check.predicate.equals("slt") && check.operands.get(0).value().equals("0")
                && check.operands.get(1).value().equals(limit);
    }

    // A failed alias check can leave the entire traversal to the tail.
    // Its two entry edges prevent the normal single-preheader recurrence.
    private static String advanceTailPointers(List<IrInstruction> scalar, String index, String entry,
                                            List<IrInstruction> tail, String fromVector,
                                            String nextIndex, String body, int[] next,
                                            List<IrInstruction> preheader, String limit) {
        var local = instructionMap(scalar);
        String test = null;
        for (IrInstruction gep : List.copyOf(scalar)) {
            if (gep.opcode != IrInstruction.Opcode.GEP || gep.operands.size() != 3
                    || !gep.operands.get(1).value().equals("0")
                    || !gep.operands.get(2).value().equals(index)
                    || !"i32".equals(arrayElementType(gep.type.text()))) continue;
            String base = gep.operands.get(0).value();
            if (local.containsKey(base)) continue;
            String after = "%v" + next[0]++;
            String increment = "%v" + next[0]++;
            tail.add(tail.size() - 1, IrInstruction.parse(after + " = getelementptr i32, ptr "
                    + base + ", i32 " + nextIndex));
            scalar.remove(gep);
            scalar.add(0, IrInstruction.parse(gep.result + " = phi ptr [ " + base + ", %" + entry
                    + " ], [ " + after + ", %" + fromVector + " ], [ " + increment + ", %" + body + " ]"));
            scalar.add(IrInstruction.parse(increment + " = getelementptr i32, ptr " + gep.result + ", i32 1"));
            if (test == null) {
                // Zero-based, unit-step i32 range. Entry has passed the
                // positive-trip guard, so equality is reached before wrap.
                String end = "%v" + next[0]++;
                test = "%v" + next[0]++;
                preheader.add(preheader.size() - 1, IrInstruction.parse(end
                        + " = getelementptr i32, ptr " + base + ", i32 " + limit));
                scalar.add(IrInstruction.parse(test + " = icmp ne ptr " + increment + ", " + end));
            }
        }
        return test;
    }

    // Entry already passed the original loop guard. A short or overlapping
    // input enters the scalar body directly. Only the vector exit can have
    // an empty remainder. A single-block scalar backedge avoids -O0 spills.
    private static void branchIfRemaining(List<IrInstruction> block, String index, String limit,
                                          String body, String done, int[] next) {
        String more = "%v" + next[0]++;
        block.add(IrInstruction.parse(more + " = icmp slt i32 " + index + ", " + limit));
        block.add(IrInstruction.parse("br i1 " + more + ", label %" + body + ", label %" + done));
    }

    private static IrInstruction tailPhi(String name, String initial, String entry, String chunk,
                                         String vector, String update, String body) {
        return IrInstruction.parse(name + " = phi i32 [ " + initial + ", %" + entry
                + " ], [ " + chunk + ", %" + vector + " ], [ " + update + ", %" + body + " ]");
    }

    private static VectorPlan analyzeVector(Map<String, List<IrInstruction>> blocks,
                                            String header) {
        // The vector loop leaves fewer than VECTOR_LANES elements here.
        if (header.startsWith("simd.tail.")) return null;
        List<IrInstruction> instructions = blocks.get(header);
        if (instructions.size() < 5) return null;
        IrInstruction branch = instructions.get(instructions.size() - 1);
        IrInstruction comparison = instructions.get(instructions.size() - 2);
        if (branch.opcode != IrInstruction.Opcode.BR || branch.successors.size() != 2
                || !branch.successors.get(0).equals(header)
                || branch.successors.get(1).equals(header)) return null;
        String exit = branch.successors.get(1);
        Set<String> incoming = new LinkedHashSet<>();
        blocks.forEach((name, body) -> {
            if (successors(body).contains(header)) incoming.add(name);
        });
        if (incoming.size() != 2 || !incoming.remove(header)) return null;
        String entry = incoming.iterator().next();
        IrInstruction guard = blocks.get(entry).get(blocks.get(entry).size() - 1);
        if (guard.opcode != IrInstruction.Opcode.BR
                || !guard.successors.equals(List.of(header, exit))) return null;

        int phiEnd = 0;
        while (phiEnd < instructions.size()
                && instructions.get(phiEnd).opcode == IrInstruction.Opcode.PHI) phiEnd++;
        if (phiEnd != 2) return null;
        List<IrInstruction> phis = instructions.subList(0, phiEnd);
        List<IrInstruction> body = instructions.subList(phiEnd, instructions.size() - 2);
        if (body.stream().anyMatch(instruction -> instruction.opcode == IrInstruction.Opcode.ALLOCA
                || instruction.opcode == IrInstruction.Opcode.STORE
                || instruction.opcode == IrInstruction.Opcode.CALL
                || instruction.opcode == IrInstruction.Opcode.OTHER
                || instruction.terminator())) return null;
        var definitions = new HashMap<String, IrInstruction>();
        for (IrInstruction instruction : body) {
            if (instruction.result != null) definitions.put(instruction.result, instruction);
        }
        if (comparison.opcode != IrInstruction.Opcode.ICMP
                || !comparison.predicate.equals("slt")
                || !comparison.operands.get(0).type().text().equals("i32")) return null;
        String limit = comparison.operands.get(1).value();

        IrInstruction inductionPhi = null;
        Induction induction = null;
        IrInstruction accumulator = null;
        var loads = new ArrayList<IrInstruction>();
        IrInstruction reduction = null;
        String reducedValue = null;
        for (IrInstruction phi : phis) {
            if (phi.type.text().equals("i32")) {
                Induction candidate = induction(phi, entry, header, definitions, true);
                if (candidate != null && candidate.step == 1
                        && candidate.update.equals(comparison.operands.get(0).value())) {
                    inductionPhi = phi;
                    induction = candidate;
                }
            }
        }
        if (inductionPhi == null) return null;
        for (IrInstruction instruction : body) {
            if (instruction.opcode == IrInstruction.Opcode.LOAD
                    && instruction.type.text().equals("i32")) {
                loads.add(instruction);
            }
            if (instruction.opcode != IrInstruction.Opcode.ADD
                    || !instruction.type.text().equals("i32")) {
                continue;
            }
            for (IrInstruction phi : phis) {
                if (phi == inductionPhi || !phi.type.text().equals("i32")) continue;
                String backedge = phiValue(phi, header);
                String candidateValue = null;
                boolean usesAccumulator = false;
                for (IrInstruction.Operand operand : instruction.operands) {
                    if (!operand.value().equals(phi.result)) candidateValue = operand.value();
                    usesAccumulator |= operand.value().equals(phi.result);
                }
                if (instruction.result.equals(backedge) && usesAccumulator
                        && candidateValue != null) {
                    accumulator = phi;
                    reduction = instruction;
                    reducedValue = candidateValue;
                }
            }
        }
        if (loads.isEmpty() || accumulator == null || reduction == null) return null;
        var usedLoads = new LinkedHashSet<IrInstruction>();
        if (!vectorExpression(reducedValue, definitions, loads.stream()
                .map(load -> load.result).toList(), usedLoads)) return null;
        if (usedLoads.size() < 2 && !needsTransform(reducedValue, loads.get(0).result)) {
            return null;
        }
        for (IrInstruction load : usedLoads) {
            IrInstruction address = definitions.get(load.operands.get(0).value());
            if (address == null || address.opcode != IrInstruction.Opcode.GEP
                    || address.operands.size() != 3
                    || !address.operands.get(2).value().equals(inductionPhi.result)
                    || !"i32".equals(arrayElementType(address.type.text()))) return null;
        }
        return new VectorPlan(header, entry, exit, limit, List.copyOf(phis),
                List.copyOf(body), accumulator, inductionPhi, induction,
                List.copyOf(usedLoads), reducedValue, reduction);
    }

    private static boolean needsTransform(String value, String load) {
        return !value.equals(load);
    }

    private static boolean vectorExpression(String value,
                                            Map<String, IrInstruction> definitions,
                                            List<String> loads,
                                            Set<IrInstruction> usedLoads) {
        if (integer(value) != null) return true;
        if (loads.contains(value)) {
            IrInstruction load = definitions.get(value);
            if (load == null) {
                // The load instruction is in the body and therefore in definitions.
                return false;
            }
            usedLoads.add(load);
            return true;
        }
        IrInstruction instruction = definitions.get(value);
        if (instruction == null || !instruction.type.text().equals("i32")
                || (instruction.opcode != IrInstruction.Opcode.ADD
                && instruction.opcode != IrInstruction.Opcode.SUB
                && instruction.opcode != IrInstruction.Opcode.MUL)) return false;
        return vectorExpression(instruction.operands.get(0).value(), definitions,
                loads, usedLoads)
                && vectorExpression(instruction.operands.get(1).value(), definitions,
                loads, usedLoads);
    }

    private static void applyVector(Map<String, List<IrInstruction>> blocks,
                                    VectorPlan plan, int[] next, boolean allowShortLoop,
                                    int minimumTrips) {
        Set<String> labels = new LinkedHashSet<>(blocks.keySet());
        String vector = freshLabel(labels, next);
        String vectorEntry = freshLabel(labels, next, "simd.init");
        String horizontalBlock = freshLabel(labels, next);
        String tailBody = freshLabel(labels, next);
        String vectorAcc = "%v" + next[0]++;
        String vectorIndex = "%v" + next[0]++;
        String vectorType = vectorType(VECTOR_LANES);
        String zeroVector = vectorConstant(0);
        String start = phiValue(plan.inductionPhi, plan.entry);
        String initialAccumulator = phiValue(plan.accumulator, plan.entry);
        String shortLoop = allowShortLoop && canSeparateShortDot(blocks, plan, start)
                ? freshLabel(labels, next, "simd.short") : null;

        if (shortLoop != null) tailBody = freshLabel(labels, next, "simd.tail");
        var header = new ArrayList<IrInstruction>();
        String nextVector = "%v" + next[0]++;
        String nextIndex = "%v" + next[0]++;
        String canVector = fullChunk(header, plan.limit, start, next, minimumTrips);
        header.add(IrInstruction.parse("br i1 " + canVector + ", label %"
                + vectorEntry + ", label %" + (shortLoop == null ? tailBody : shortLoop)));

        var replacements = new HashMap<String, String>();
        replacements.put(plan.induction.phi, vectorIndex);
        var vectorBody = new ArrayList<IrInstruction>();
        vectorBody.add(IrInstruction.parse(vectorIndex + " = phi i32 [ " + start
                + ", %" + vectorEntry + " ], [ " + nextIndex + ", %" + vector + " ]"));
        vectorBody.add(IrInstruction.parse(vectorAcc + " = phi " + vectorType + " [ "
                + zeroVector + ", %" + vectorEntry + " ], [ " + nextVector + ", %"
                + vector + " ]"));
        var bodyDefinitions = instructionMap(plan.body);
        var expressionInstructions = new LinkedHashSet<IrInstruction>();
        collectExpressionInstructions(plan.reducedValue, bodyDefinitions,
                expressionInstructions);
        for (IrInstruction instruction : plan.body) {
            if (plan.loads.contains(instruction) || instruction == plan.reduction
                    || expressionInstructions.contains(instruction)
                    || instruction.result.equals(plan.induction.update)) continue;
            String rhs = rename(instruction.rhs, replacements);
            if (instruction.result != null) {
                String name = "%v" + next[0]++;
                vectorBody.add(IrInstruction.parse(name + " = " + rhs));
                replacements.put(instruction.result, name);
            } else {
                vectorBody.add(IrInstruction.parse(rhs));
            }
        }
        var vectorLoads = new HashMap<String, String>();
        for (IrInstruction load : plan.loads) {
            String pointer = replacements.getOrDefault(load.operands.get(0).value(),
                    load.operands.get(0).value());
            String chunk = "%v" + next[0]++;
            vectorBody.add(IrInstruction.parse(chunk + " = load " + vectorType
                    + ", ptr " + pointer + ", align 4"));
            vectorLoads.put(load.result, chunk);
        }
        String vectorValue = vectorOperand(plan.reducedValue, bodyDefinitions,
                vectorLoads, vectorType, vectorBody, next);
        vectorBody.add(IrInstruction.parse(nextVector + " = add " + vectorType + " "
                + vectorAcc + ", " + vectorValue));
        vectorBody.add(IrInstruction.parse(nextIndex + " = add i32 " + vectorIndex
                + ", " + VECTOR_LANES));
        String more = fullChunk(vectorBody, plan.limit, nextIndex, next);
        vectorBody.add(IrInstruction.parse("br i1 " + more + ", label %" + vector
                + ", label %" + horizontalBlock));

        String scalarAccumulator = "%v" + next[0]++;
        String scalarIndex = "%v" + next[0]++;
        var horizontalBlockInstructions = new ArrayList<IrInstruction>();
        String horizontal = initialAccumulator;
        for (int lane = 0; lane < VECTOR_LANES; lane++) {
            String extracted = "%v" + next[0]++;
            horizontalBlockInstructions.add(IrInstruction.parse(extracted
                    + " = extractelement " + vectorType + " " + nextVector
                    + ", i32 " + lane));
            String sum = "%v" + next[0]++;
            horizontalBlockInstructions.add(IrInstruction.parse(sum
                    + " = add i32 " + horizontal + ", " + extracted));
            horizontal = sum;
        }
        branchIfRemaining(horizontalBlockInstructions, nextIndex, plan.limit, tailBody, plan.exit, next);
        CloneResult clone = cloneBody(plan.body, Map.of(plan.accumulator.result, scalarAccumulator,
                plan.induction.phi, scalarIndex), next);
        String scalarNext = clone.values.get(plan.induction.update);
        String sumNext = clone.values.get(plan.reduction.result);
        var scalar = new ArrayList<IrInstruction>();
        if (shortLoop == null) {
            scalar.add(tailPhi(scalarAccumulator, initialAccumulator, plan.header, horizontal,
                    horizontalBlock, sumNext, tailBody));
            scalar.add(tailPhi(scalarIndex, start, plan.header, nextIndex, horizontalBlock, scalarNext, tailBody));
        } else {
            scalar.add(twoEdgePhi(scalarAccumulator, horizontal, horizontalBlock, sumNext, tailBody));
            scalar.add(twoEdgePhi(scalarIndex, nextIndex, horizontalBlock, scalarNext, tailBody));
        }
        scalar.addAll(clone.instructions);
        branchIfRemaining(scalar, scalarNext, plan.limit, tailBody, plan.exit, next);

        var shortExits = shortLoop == null ? Map.<String, Map<String, String>>of()
                : emitShortDot(blocks, plan, labels, shortLoop, initialAccumulator,
                minimumTrips - 1, next);
        rewriteVectorExit(blocks.get(plan.exit), plan.header, horizontalBlock,
                Map.of(plan.reduction.result, horizontal, plan.induction.update, nextIndex),
                tailBody, Map.of(plan.reduction.result, sumNext, plan.induction.update, scalarNext), shortExits);
        blocks.put(plan.header, header);
        blocks.put(vectorEntry, new ArrayList<>(List.of(IrInstruction.parse("br label %" + vector))));
        blocks.put(vector, vectorBody);
        blocks.put(horizontalBlock, horizontalBlockInstructions);
        blocks.put(tailBody, scalar);
    }

    // The original positive-trip test and SIMD width guard prove that
    // this path takes 1..7 steps. Each branch protects the next two loads.
    private static Map<String, Map<String, String>> emitShortDot(
            Map<String, List<IrInstruction>> blocks, VectorPlan plan, Set<String> labels,
            String label, String accumulator, int maxSteps, int[] next) {
        var exits = new LinkedHashMap<String, Map<String, String>>();
        for (int i = 0; i < maxSteps; i++) {
            CloneResult step = cloneBody(plan.body, Map.of(plan.accumulator.result, accumulator,
                    plan.induction.phi, Integer.toString(i)), next);
            accumulator = step.values.get(plan.reduction.result);
            String index = Integer.toString(i + 1);
            exits.put(label, Map.of(plan.reduction.result, accumulator, plan.induction.update, index));
            var body = new ArrayList<>(step.instructions);
            blocks.put(label, body);
            if (i == maxSteps - 1) {
                body.add(IrInstruction.parse("br label %" + plan.exit));
            } else {
                label = freshLabel(labels, next, "simd.short");
                branchIfRemaining(body, index, plan.limit, label, plan.exit, next);
            }
        }
        return exits;
    }

    private static boolean canSeparateShortDot(Map<String, List<IrInstruction>> blocks,
                                               VectorPlan plan, String start) {
        if (start == null || !start.equals("0") || integer(plan.limit) != null || plan.loads.size() != 2
                || plan.body.size() != 7 || !positiveTripGuard(blocks.get(plan.entry), plan.limit)) return false;
        var definitions = instructionMap(plan.body);
        IrInstruction product = definitions.get(plan.reducedValue);
        if (product == null || product.opcode != IrInstruction.Opcode.MUL) return false;
        var bases = new HashSet<String>();
        for (IrInstruction load : plan.loads) {
            if (product.operands.stream().noneMatch(operand -> operand.value().equals(load.result))) return false;
            IrInstruction gep = definitions.get(load.operands.get(0).value());
            String base = gep.operands.get(0).value();
            if (!gep.operands.get(1).value().equals("0") || definitions.containsKey(base)
                    || !bases.add(base)) return false;
        }
        return true;
    }

    private static IrInstruction twoEdgePhi(String result, String initial, String entry,
                                            String update, String backedge) {
        return IrInstruction.parse(result + " = phi i32 [ " + initial + ", %" + entry
                + " ], [ " + update + ", %" + backedge + " ]");
    }

    // Feed both paths directly into the original exit PHIs. An extra
    // merge block adds another round of PHI copies at Clang -O0.
    private static void rewriteVectorExit(List<IrInstruction> exit, String original,
                                          String vectorExit, Map<String, String> vectorValues,
                                          String scalarExit, Map<String, String> scalarValues) {
        rewriteVectorExit(exit, original, vectorExit, vectorValues, scalarExit, scalarValues, Map.of());
    }

    private static void rewriteVectorExit(List<IrInstruction> exit, String original,
                                          String vectorExit, Map<String, String> vectorValues,
                                          String scalarExit, Map<String, String> scalarValues,
                                          Map<String, Map<String, String>> shortExits) {
        for (int i = 0; i < exit.size(); i++) {
            IrInstruction phi = exit.get(i);
            if (phi.opcode != IrInstruction.Opcode.PHI) break;
            var inputs = new ArrayList<IrInstruction.PhiInput>();
            for (IrInstruction.PhiInput input : phi.phiInputs) {
                if (input.predecessor().equals(original)) {
                    IrInstruction.Operand operand = input.value();
                    inputs.add(new IrInstruction.PhiInput(new IrInstruction.Operand(operand.type(),
                            vectorValues.getOrDefault(operand.value(), operand.value())), vectorExit));
                    inputs.add(new IrInstruction.PhiInput(new IrInstruction.Operand(operand.type(),
                            scalarValues.getOrDefault(operand.value(), operand.value())), scalarExit));
                    shortExits.forEach((label, values) -> inputs.add(new IrInstruction.PhiInput(
                            new IrInstruction.Operand(operand.type(),
                                    values.getOrDefault(operand.value(), operand.value())), label)));
                } else {
                    inputs.add(input);
                }
            }
            exit.set(i, phi.withPhiInputs(inputs));
        }
    }

    private static Map<String, IrInstruction> instructionMap(List<IrInstruction> body) {
        var definitions = new HashMap<String, IrInstruction>();
        for (IrInstruction instruction : body) {
            if (instruction.result != null) definitions.put(instruction.result, instruction);
        }
        return definitions;
    }

    private static boolean equivalentPointerBase(String left, String right,
                                                 Map<String, IrInstruction> definitions) {
        if (left.equals(right)) return true;
        IrInstruction first = definitions.get(left);
        IrInstruction second = definitions.get(right);
        return first != null && second != null
                && first.opcode == IrInstruction.Opcode.GEP
                && second.opcode == IrInstruction.Opcode.GEP
                && first.rhs.equals(second.rhs);
    }

    private static void addPointerDefinitions(
            String pointer, Map<String, IrInstruction> definitions,
            Set<String> added, List<IrInstruction> output) {
        if (!added.add(pointer)) return;
        IrInstruction definition = definitions.get(pointer);
        if (definition == null || definition.opcode != IrInstruction.Opcode.GEP) return;
        for (IrInstruction.Operand operand : definition.operands) {
            addPointerDefinitions(operand.value(), definitions, added, output);
        }
        output.add(definition);
    }

    private static void collectExpressionInstructions(String value,
                                                      Map<String, IrInstruction> definitions,
                                                      Set<IrInstruction> output) {
        IrInstruction instruction = definitions.get(value);
        if (instruction == null || output.contains(instruction)
                || instruction.opcode == IrInstruction.Opcode.LOAD) return;
        if (instruction.opcode != IrInstruction.Opcode.ADD
                && instruction.opcode != IrInstruction.Opcode.SUB
                && instruction.opcode != IrInstruction.Opcode.MUL) return;
        output.add(instruction);
        instruction.operands.forEach(operand ->
                collectExpressionInstructions(operand.value(), definitions, output));
    }

    private static String vectorOperand(String value,
                                        Map<String, IrInstruction> definitions,
                                        Map<String, String> vectorLoads,
                                        String vectorType,
                                        List<IrInstruction> output,
                                        int[] next) {
        if (vectorLoads.containsKey(value)) return vectorLoads.get(value);
        Integer constant = integer(value);
        if (constant != null) return vectorConstant(constant);
        IrInstruction instruction = definitions.get(value);
        if (instruction == null) return null;
        String left = vectorOperand(instruction.operands.get(0).value(), definitions,
                vectorLoads, vectorType, output, next);
        String right = vectorOperand(instruction.operands.get(1).value(), definitions,
                vectorLoads, vectorType, output, next);
        if (left == null || right == null) return null;
        String operation = switch (instruction.opcode) {
            case ADD -> "add";
            case SUB -> "sub";
            case MUL -> "mul";
            default -> null;
        };
        if (operation == null) return null;
        String name = "%v" + next[0]++;
        output.add(IrInstruction.parse(name + " = " + operation + " " + vectorType
                + " " + left + ", " + right));
        return name;
    }

    private static void partialUnroll(Map<String, List<IrInstruction>> blocks, int[] next,
                                      Set<String> protectedBlocks) {
        int remaining = MAX_FUNCTION_GROWTH;
        for (String header : new ArrayList<>(blocks.keySet())) {
            if (!blocks.containsKey(header)) continue;
            if (protectedBlocks.contains(header)) continue;
            PartialPlan plan = analyzePartial(blocks, header);
            if (plan == null || plan.body.size() * (PARTIAL_FACTOR + 1) > remaining
                    || !profitablePair(plan)) continue;
            applyPartial(blocks, plan, next);
            remaining -= plan.body.size() * PARTIAL_FACTOR + 8;
        }
    }

    private static boolean profitablePair(PartialPlan plan) {
        // A second copy keeps every carried value live through the pair
        // guard and epilogue. Prefer scalar recurrences under pressure.
        if (plan.phis.size() > 3) return false;
        if (OptimizationOptions.DEFER_PARTIAL_UNROLL
                && plan.phis.stream().anyMatch(phi -> phi.type.text().equals("ptr"))) return false;
        int loads = 0;
        int stores = 0;
        boolean indexed = false;
        boolean sideEffects = false;
        for (IrInstruction instruction : plan.body) {
            if (instruction.opcode == IrInstruction.Opcode.LOAD) loads++;
            if (instruction.opcode == IrInstruction.Opcode.STORE) stores++;
            if (instruction.opcode == IrInstruction.Opcode.CALL
                    || instruction.opcode == IrInstruction.Opcode.OTHER) sideEffects = true;
            indexed |= instruction.opcode == IrInstruction.Opcode.GEP
                    && instruction.operands.stream().anyMatch(op -> op.value().equals(plan.induction.phi));
        }
        // Read-only indexed loops are prime candidates for pointer induction.
        // Leave the single-block form intact so address recurrence can replace
        // the integer GEP before partial unrolling is reconsidered.
        if (OptimizationOptions.DEFER_PARTIAL_UNROLL
                && loads > 0 && stores == 0 && !sideEffects && indexed) return false;
        // Invariant loads can become constant deltas after LICM. Keep the
        // single-block form required by collapseCountedReductions.
        if (loads == 0 || stores > 1) return true;
        if (stores == 1) return loads == 1 && plan.phis.size() == 1;
        return indexed || plan.body.stream().anyMatch(instruction ->
                instruction.opcode == IrInstruction.Opcode.MUL);
    }

    private static PartialPlan analyzePartial(Map<String, List<IrInstruction>> blocks,
                                              String header) {
        if (header.startsWith("simd.tail.")) return null;
        List<IrInstruction> instructions = blocks.get(header);
        if (instructions.size() < 4) return null;
        IrInstruction branch = instructions.get(instructions.size() - 1);
        IrInstruction comparison = instructions.get(instructions.size() - 2);
        if (branch.opcode != IrInstruction.Opcode.BR || branch.successors.size() != 2
                || !branch.successors.get(0).equals(header)
                || branch.successors.get(1).equals(header)) return null;
        String exit = branch.successors.get(1);
        Set<String> incoming = new LinkedHashSet<>();
        blocks.forEach((name, body) -> {
            if (successors(body).contains(header)) incoming.add(name);
        });
        if (incoming.size() != 2 || !incoming.remove(header)) return null;
        String entry = incoming.iterator().next();
        List<IrInstruction> entryBlock = blocks.get(entry);
        IrInstruction guard = entryBlock.get(entryBlock.size() - 1);
        if (guard.opcode != IrInstruction.Opcode.BR
                || !guard.successors.equals(List.of(header, exit))) return null;

        int phiEnd = 0;
        while (phiEnd < instructions.size()
                && instructions.get(phiEnd).opcode == IrInstruction.Opcode.PHI) phiEnd++;
        if (phiEnd == 0) return null;
        List<IrInstruction> phis = instructions.subList(0, phiEnd);
        if (phis.stream().anyMatch(phi -> phi.phiInputs.size() != 2
                || phiValue(phi, entry) == null || phiValue(phi, header) == null)) return null;
        List<IrInstruction> body = instructions.subList(phiEnd, instructions.size() - 2);
        if (body.stream().anyMatch(instruction -> instruction.opcode == IrInstruction.Opcode.ALLOCA
                || instruction.opcode == IrInstruction.Opcode.OTHER
                || instruction.terminator()
                || (instruction.opcode == IrInstruction.Opcode.CALL
                && instruction.callee().startsWith("@llvm.stack")))) {
            return null;
        }
        var definitions = new HashMap<String, IrInstruction>();
        for (IrInstruction instruction : body) {
            if (instruction.result != null) definitions.put(instruction.result, instruction);
        }
        if (comparison.opcode != IrInstruction.Opcode.ICMP
                || !comparison.predicate.equals("slt")
                || !comparison.operands.get(0).type().text().equals("i32")) return null;
        String limit = comparison.operands.get(1).value();
        for (IrInstruction phi : phis) {
            if (!phi.type.text().equals("i32")) continue;
            Induction induction = induction(phi, entry, header, definitions);
            if (induction == null || induction.step != 1
                    || !induction.update.equals(comparison.operands.get(0).value())
                    || !independenceFromLimit(limit, phi.result, blocks.get(entry))) continue;
            return new PartialPlan(header, entry, exit, limit,
                    new ArrayList<>(phis), List.copyOf(body), induction);
        }
        return null;
    }

    private static boolean independenceFromLimit(String limit, String induction,
                                                 List<IrInstruction> entry) {
        for (IrInstruction instruction : entry) {
            if (induction.equals(instruction.result)) return false;
        }
        return !limit.equals(induction);
    }

    private static void applyPartial(Map<String, List<IrInstruction>> blocks,
                                     PartialPlan plan, int[] next) {
        Set<String> labels = new LinkedHashSet<>(blocks.keySet());
        String pairBlock = freshLabel(labels, next);
        String epilogue = freshLabel(labels, next);
        String singleBody = freshLabel(labels, next);
        Map<String, String> current = new HashMap<>();
        plan.phis.forEach(phi -> current.put(phi.result, phi.result));
        CloneResult first = cloneBody(plan.body, current, next);
        Map<String, String> afterOne = nextPhiValues(plan.phis, plan.header, first.values());
        CloneResult second = cloneBody(plan.body, afterOne, next);
        Map<String, String> afterTwo = nextPhiValues(plan.phis, plan.header, second.values());
        var currentByBackedge = new HashMap<String, String>();
        for (IrInstruction phi : plan.phis) {
            currentByBackedge.put(phiValue(phi, plan.header), phi.result);
        }
        rewriteBackedgePredecessor(plan.phis, plan.header, pairBlock, afterTwo);

        List<IrInstruction> header = new ArrayList<>();
        header.addAll(plan.phis);
        String nextIndex = "%v" + next[0]++;
        String canPair = "%v" + next[0]++;
        header.add(IrInstruction.parse(nextIndex + " = add i32 "
                + plan.induction.phi + ", 1"));
        header.add(IrInstruction.parse(canPair + " = icmp slt i32 "
                + nextIndex + ", " + plan.limit));
        header.add(IrInstruction.parse("br i1 " + canPair + ", label %"
                + pairBlock + ", label %" + epilogue));

        var pair = new ArrayList<IrInstruction>();
        pair.addAll(first.instructions);
        pair.addAll(second.instructions);
        pair.add(IrInstruction.parse("br label %" + plan.header));

        var epilogueInstructions = new ArrayList<IrInstruction>();
        String hasOne = "%v" + next[0]++;
        epilogueInstructions.add(IrInstruction.parse(hasOne + " = icmp slt i32 "
                + plan.induction.phi + ", " + plan.limit));
        epilogueInstructions.add(IrInstruction.parse("br i1 " + hasOne
                + ", label %" + singleBody + ", label %" + plan.exit));
        CloneResult single = cloneBody(plan.body, current, next);
        var one = new ArrayList<>(single.instructions);
        one.add(IrInstruction.parse("br label %" + plan.exit));

        rewriteExitPhis(blocks.get(plan.exit), plan, currentByBackedge,
                single.values(), epilogue, singleBody);
        blocks.put(plan.header, header);
        blocks.put(pairBlock, pair);
        blocks.put(epilogue, epilogueInstructions);
        blocks.put(singleBody, one);
    }

    private static CloneResult cloneBody(List<IrInstruction> body,
                                         Map<String, String> starts, int[] next) {
        var replacements = new HashMap<>(starts);
        var instructions = new ArrayList<IrInstruction>();
        for (IrInstruction instruction : body) {
            String rhs = rename(instruction.rhs, replacements);
            if (instruction.result == null) {
                instructions.add(IrInstruction.parse(rhs));
            } else {
                String name = "%v" + next[0]++;
                instructions.add(IrInstruction.parse(name + " = " + rhs));
                replacements.put(instruction.result, name);
            }
        }
        return new CloneResult(instructions, replacements);
    }

    private static Map<String, String> nextPhiValues(List<IrInstruction> phis, String header,
                                                     Map<String, String> replacements) {
        var values = new HashMap<String, String>();
        for (IrInstruction phi : phis) {
            String backedge = phiValue(phi, header);
            values.put(phi.result, replacements.getOrDefault(backedge, backedge));
        }
        return values;
    }

    private static void rewriteBackedgePredecessor(List<IrInstruction> phis,
                                                   String oldPred, String newPred,
                                                   Map<String, String> values) {
        for (int i = 0; i < phis.size(); i++) {
            IrInstruction phi = phis.get(i);
            var inputs = new ArrayList<IrInstruction.PhiInput>();
            for (IrInstruction.PhiInput input : phi.phiInputs) {
                if (input.predecessor().equals(oldPred)) {
                    inputs.add(new IrInstruction.PhiInput(
                            new IrInstruction.Operand(input.value().type(),
                                    values.getOrDefault(phi.result, input.value().value())),
                            newPred));
                } else {
                    inputs.add(input);
                }
            }
            phis.set(i, phi.withPhiInputs(inputs));
        }
    }

    private static void rewriteExitPhis(List<IrInstruction> exit,
                                        PartialPlan plan,
                                        Map<String, String> currentByBackedge,
                                        Map<String, String> afterSingle,
                                        String epilogue,
                                        String singleBody) {
        for (int i = 0; i < exit.size(); i++) {
            IrInstruction instruction = exit.get(i);
            if (instruction.opcode != IrInstruction.Opcode.PHI) break;
            var inputs = new ArrayList<IrInstruction.PhiInput>();
            for (IrInstruction.PhiInput input : instruction.phiInputs) {
                if (input.predecessor().equals(plan.header)) {
                    String old = input.value().value();
                    String current = currentByBackedge.getOrDefault(old, old);
                    String one = afterSingle.getOrDefault(old, old);
                    inputs.add(new IrInstruction.PhiInput(
                            new IrInstruction.Operand(input.value().type(), current), epilogue));
                    inputs.add(new IrInstruction.PhiInput(
                            new IrInstruction.Operand(input.value().type(), one), singleBody));
                } else {
                    inputs.add(input);
                }
            }
            exit.set(i, instruction.withPhiInputs(inputs));
        }
    }

    private static List<String> successors(List<IrInstruction> block) {
        if (block.isEmpty()) return List.of();
        IrInstruction terminator = block.get(block.size() - 1);
        return terminator.opcode == IrInstruction.Opcode.BR
                ? terminator.successors : List.of();
    }

    private static String freshLabel(Set<String> labels, int[] next) {
        return freshLabel(labels, next, "partial");
    }

    private static String freshLabel(Set<String> labels, int[] next, String prefix) {
        String label;
        do {
            label = prefix + "." + next[0]++;
        } while (!labels.add(label));
        return label;
    }

    private static Plan analyze(Map<String, List<IrInstruction>> blocks, String header, IrInstruction branch) {
        if (branch.successors.size() != 2 || branch.successors.get(0).equals(branch.successors.get(1))) return null;
        Set<String> incoming = new LinkedHashSet<>();
        blocks.forEach((name, instructions) -> {
            if (instructions.get(instructions.size() - 1).successors.contains(header)) incoming.add(name);
        });
        if (incoming.size() != 2 || !incoming.remove(header)) return null;
        String entry = incoming.iterator().next();
        String exit = branch.successors.get(1 - branch.successors.indexOf(header));
        List<IrInstruction> instructions = blocks.get(header);
        int phiEnd = 0;
        while (phiEnd < instructions.size() && instructions.get(phiEnd).opcode == IrInstruction.Opcode.PHI) phiEnd++;
        if (phiEnd == 0) return null;
        List<IrInstruction> phis = instructions.subList(0, phiEnd);
        if (phis.stream().anyMatch(phi -> phi.phiInputs.size() != 2
                || phiValue(phi, entry) == null || phiValue(phi, header) == null)) return null;

        List<IrInstruction> body = instructions.subList(phiEnd, instructions.size() - 1);
        if (body.stream().anyMatch(instruction -> instruction.opcode == IrInstruction.Opcode.ALLOCA
                || instruction.opcode == IrInstruction.Opcode.OTHER || instruction.opcode.terminator())) return null;
        var definitions = new HashMap<String, IrInstruction>();
        for (IrInstruction instruction : body) {
            if (instruction.result != null) definitions.put(instruction.result, instruction);
        }
        IrInstruction comparison = definitions.get(branch.operands.get(0).value());
        if (comparison == null || comparison.opcode != IrInstruction.Opcode.ICMP
                || !comparison.operands.get(0).type().text().equals("i32")) return null;
        for (IrInstruction phi : phis) {
            if (!phi.type.text().equals("i32")) continue;
            Induction induction = induction(phi, entry, header, definitions);
            if (induction == null) continue;
            int trips = countTrips(induction, comparison, branch.successors.get(0).equals(header));
            if (trips <= 0 || trips * body.size() > MAX_CLONED_INSTRUCTIONS) continue;
            int growth = trips * body.size() + 1 - instructions.size();
            return new Plan(header, entry, exit, trips, growth, List.copyOf(phis), List.copyOf(body), induction);
        }
        return null;
    }

    private static Induction induction(IrInstruction phi, String entry, String header,
                                       Map<String, IrInstruction> definitions) {
        return induction(phi, entry, header, definitions, false);
    }

    private static Induction induction(IrInstruction phi, String entry, String header,
                                       Map<String, IrInstruction> definitions,
                                       boolean allowVariableInitial) {
        Integer initial = integer(phiValue(phi, entry));
        IrInstruction update = definitions.get(phiValue(phi, header));
        if ((initial == null && !allowVariableInitial) || update == null
                || !update.type.text().equals("i32")
                || (update.opcode != IrInstruction.Opcode.ADD && update.opcode != IrInstruction.Opcode.SUB)) return null;
        String lhs = update.operands.get(0).value();
        String rhs = update.operands.get(1).value();
        Integer step = lhs.equals(phi.result) ? integer(rhs)
                : update.opcode == IrInstruction.Opcode.ADD && rhs.equals(phi.result) ? integer(lhs) : null;
        if (step == null || step == 0) return null;
        return new Induction(phi.result, update.result, initial == null ? 0 : initial,
                update.opcode == IrInstruction.Opcode.SUB ? -(long) step : step);
    }

    private static int countTrips(Induction induction, IrInstruction test, boolean repeatWhenTrue) {
        String lhs = test.operands.get(0).value();
        String rhs = test.operands.get(1).value();
        boolean reversed = induction.phi.equals(rhs) || induction.update.equals(rhs);
        String variable = reversed ? rhs : lhs;
        Integer bound = integer(reversed ? lhs : rhs);
        if (bound == null || (!variable.equals(induction.phi) && !variable.equals(induction.update))) return 0;
        long index = induction.initial;
        for (int trips = 1; trips <= MAX_TRIPS; trips++) {
            long next = index + induction.step;
            if (next < Integer.MIN_VALUE || next > Integer.MAX_VALUE) return 0;
            long compared = variable.equals(induction.update) ? next : index;
            long a = reversed ? bound : compared;
            long b = reversed ? compared : bound;
            boolean result = switch (test.predicate) {
                case "eq" -> a == b;
                case "ne" -> a != b;
                case "slt" -> a < b;
                case "sle" -> a <= b;
                case "sgt" -> a > b;
                case "sge" -> a >= b;
                default -> throw new IllegalStateException("Unexpected predicate " + test.predicate);
            };
            if (result != repeatWhenTrue) return trips;
            index = next;
        }
        return 0;
    }

    private static void apply(Map<String, List<IrInstruction>> blocks, Plan plan, int[] next) {
        var body = new ArrayList<IrInstruction>();
        Map<String, String> previous = Map.of();
        long index = plan.induction.initial;
        for (int iteration = 0; iteration < plan.trips; iteration++) {
            var replacements = new HashMap<String, String>();
            for (IrInstruction phi : plan.phis) {
                String operand = phiValue(phi, iteration == 0 ? plan.entry : plan.header);
                replacements.put(phi.result, previous.getOrDefault(operand, operand));
            }
            // Constant indices expose fixed addresses to the scalar passes.
            replacements.put(plan.induction.phi, Long.toString(index));
            index += plan.induction.step;
            for (IrInstruction instruction : plan.body) {
                if (plan.induction.update.equals(instruction.result)) {
                    replacements.put(instruction.result, Long.toString(index));
                    continue;
                }
                String rhs = rename(instruction.rhs, replacements);
                if (instruction.result == null) {
                    body.add(IrInstruction.parse(rhs));
                } else {
                    String name = "%v" + next[0]++;
                    body.add(IrInstruction.parse(name + " = " + rhs));
                    replacements.put(instruction.result, name);
                }
            }
            previous = replacements;
        }
        body.add(IrInstruction.parse("br label %" + plan.exit));
        blocks.put(plan.header, body);
        Map<String, String> finalValues = previous;
        blocks.forEach((name, instructions) -> {
            if (!name.equals(plan.header)) {
                instructions.replaceAll(instruction -> instruction.withRhs(rename(instruction.rhs, finalValues)));
            }
        });
    }

    private static String phiValue(IrInstruction phi, String predecessor) {
        return phi.phiInputs.stream().filter(input -> input.predecessor().equals(predecessor))
                .map(input -> input.value().value()).findFirst().orElse(null);
    }

    private static Integer integer(String value) {
        try {
            return Integer.valueOf(value);
        } catch (NumberFormatException ignored) {
            return null;
        }
    }

    private static String arrayElementType(String type) {
        if (!type.startsWith("[") || !type.endsWith("]")) return null;
        int separator = type.indexOf(" x ");
        return separator < 0 ? null : type.substring(separator + 3, type.length() - 1).strip();
    }

    private static String vectorType(int lanes) {
        return "<" + lanes + " x i32>";
    }

    private static String vectorConstant(int value) {
        var parts = new ArrayList<String>();
        for (int lane = 0; lane < VECTOR_LANES; lane++) {
            parts.add("i32 " + value);
        }
        return "<" + String.join(", ", parts) + ">";
    }

    // Enter the vector body only with a full chunk left. Signed subtraction
    // that overflows for a very large positive distance takes the scalar path.
    private static String fullChunk(List<IrInstruction> output, String limit,
                                    String index, int[] next) {
        return fullChunk(output, limit, index, next, VECTOR_LANES);
    }

    private static String fullChunk(List<IrInstruction> output, String limit,
                                    String index, int[] next, int minimumTrips) {
        String remaining = limit;
        if (!index.equals("0")) {
            remaining = "%v" + next[0]++;
            output.add(IrInstruction.parse(remaining + " = sub i32 " + limit + ", " + index));
        }
        String fits = "%v" + next[0]++;
        output.add(IrInstruction.parse(fits + " = icmp sge i32 " + remaining
                + ", " + minimumTrips));
        return fits;
    }

    private static String aliasSafeCondition(String source, String target,
                                             List<IrInstruction> output,
                                             int[] next) {
        if (source.equals(target)) return "true";
        String sourceInt = "%v" + next[0]++;
        String targetInt = "%v" + next[0]++;
        String same = "%v" + next[0]++;
        String sourceBelow = "%v" + next[0]++;
        String forward = "%v" + next[0]++;
        String backward = "%v" + next[0]++;
        String distance = "%v" + next[0]++;
        String far = "%v" + next[0]++;
        String safe = "%v" + next[0]++;
        output.add(IrInstruction.parse(sourceInt + " = ptrtoint ptr " + source + " to i64"));
        output.add(IrInstruction.parse(targetInt + " = ptrtoint ptr " + target + " to i64"));
        output.add(IrInstruction.parse(same + " = icmp eq ptr " + source + ", " + target));
        output.add(IrInstruction.parse(sourceBelow + " = icmp slt i64 " + sourceInt
                + ", " + targetInt));
        output.add(IrInstruction.parse(forward + " = sub i64 " + targetInt + ", " + sourceInt));
        output.add(IrInstruction.parse(backward + " = sub i64 " + sourceInt + ", " + targetInt));
        output.add(IrInstruction.parse(distance + " = select i1 " + sourceBelow
                + ", i64 " + forward + ", i64 " + backward));
        output.add(IrInstruction.parse(far + " = icmp sge i64 " + distance + ", "
                + VECTOR_LANES * Integer.BYTES));
        output.add(IrInstruction.parse(safe + " = select i1 " + same
                + ", i1 true, i1 " + far));
        return safe;
    }

    private static String combineI1(String left, String right,
                                    List<IrInstruction> output, int[] next) {
        String name = "%v" + next[0]++;
        output.add(IrInstruction.parse(name + " = and i1 " + left + ", " + right));
        return name;
    }

    private static String rename(String rhs, Map<String, String> names) {
        return LOCAL.matcher(rhs).replaceAll(match ->
                Matcher.quoteReplacement(names.getOrDefault(match.group(), match.group())));
    }

    private static int nextValueNumber(Map<String, List<IrInstruction>> blocks) {
        int next = 0;
        for (List<IrInstruction> block : blocks.values()) {
            for (IrInstruction instruction : block) {
                if (instruction.result != null && instruction.result.startsWith("%v")) {
                    next = Math.max(next, Integer.parseInt(instruction.result.substring(2)) + 1);
                }
            }
        }
        return next;
    }
}
