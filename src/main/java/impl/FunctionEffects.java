package impl;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/** Writes visible to the caller, expressed as globals or pointer parameters. */
final class FunctionEffects {
    private record Body(List<IrInstruction> instructions, Map<String, IrInstruction> definitions) {}
    record Summary(Set<String> writes, boolean unknown) {}

    private static final Summary READ_ONLY = new Summary(Set.of(), false);
    private static final Summary UNKNOWN = new Summary(Set.of(), true);

    private FunctionEffects() {}

    static Map<String, Summary> analyze(Map<String, String> functions) {
        var bodies = new HashMap<String, Body>();
        var summaries = new HashMap<String, Summary>();
        for (String name : List.of("@read", "@write", "@__spl_pow",
                "@llvm.stacksave.p0", "@llvm.stackrestore.p0")) {
            summaries.put(name, READ_ONLY);
        }
        functions.forEach((name, body) -> {
            var definitions = new HashMap<String, IrInstruction>();
            List<IrInstruction> instructions = body.lines().map(String::strip)
                    .filter(line -> !line.isEmpty() && !line.endsWith(":"))
                    .map(IrInstruction::parse).toList();
            for (IrInstruction instruction : instructions) {
                if (instruction.result != null) definitions.put(instruction.result, instruction);
            }
            bodies.put(name, new Body(instructions, definitions));
            summaries.put(name, READ_ONLY);
        });
        boolean changed;
        do {
            changed = false;
            for (var entry : bodies.entrySet()) {
                Summary updated = summarize(entry.getValue(), summaries);
                changed |= !updated.equals(summaries.put(entry.getKey(), updated));
            }
        } while (changed);
        return Map.copyOf(summaries);
    }

    private static Summary summarize(Body body, Map<String, Summary> summaries) {
        var writes = new HashSet<String>();
        for (IrInstruction instruction : body.instructions) {
            List<String> pointers;
            switch (instruction.opcode) {
                case STORE -> pointers = List.of(instruction.operands.get(1).value());
                case CALL -> pointers = writtenPointers(instruction, summaries);
                case OTHER -> { return UNKNOWN; }
                default -> { continue; }
            }
            if (pointers == null) return UNKNOWN;
            for (String pointer : pointers) {
                String root = ScalarOptimizer.pointerRoot(pointer, body.definitions, new HashSet<>(), true);
                if (root == null) return UNKNOWN;
                if (root.startsWith("@") || root.startsWith("%arg")) writes.add(root);
            }
        }
        return new Summary(Set.copyOf(writes), false);
    }

    static List<String> writtenPointers(IrInstruction call, Map<String, Summary> summaries) {
        Summary summary = summaries.getOrDefault(call.callee(), UNKNOWN);
        if (summary.unknown) return null;
        var pointers = new ArrayList<String>();
        for (String root : summary.writes) {
            if (root.startsWith("@")) {
                pointers.add(root);
            } else {
                int index = Integer.parseInt(root.substring("%arg".length()));
                if (index >= call.operands.size() || !call.operands.get(index).type().pointer()) return null;
                pointers.add(call.operands.get(index).value());
            }
        }
        return pointers;
    }
}
