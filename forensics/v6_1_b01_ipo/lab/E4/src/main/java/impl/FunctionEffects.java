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

/** Conservative memory summaries for direct calls in SPL modules. */
final class FunctionEffects {
    private static final Pattern CALL_TARGET = Pattern.compile("^call .+? (@[^ (]+)\\(");
    private static final Pattern ARGUMENT = Pattern.compile("%arg([0-9]+)");
    private static final Set<String> NO_MEMORY_EFFECT = Set.of(
            "@read", "@write", "@__spl_pow", "@llvm.stacksave.p0");

    record Summary(Set<String> writes, Set<String> reads,
                   boolean unknownWrites, boolean unknownReads) {
        static Summary unknown() {
            return new Summary(Set.of(), Set.of(), true, true);
        }

        static Summary empty() {
            return new Summary(Set.of(), Set.of(), false, false);
        }
    }

    private record Body(List<IrInstruction> instructions,
                        Map<String, IrInstruction> definitions) {}

    private static final class Builder {
        final Set<String> writes = new HashSet<>();
        final Set<String> reads = new HashSet<>();
        boolean unknownWrites;
        boolean unknownReads;

        Summary finish() {
            return new Summary(Set.copyOf(writes), Set.copyOf(reads),
                    unknownWrites, unknownReads);
        }
    }

    private FunctionEffects() {}

    static String callee(IrInstruction call) {
        if (call.opcode != IrInstruction.Opcode.CALL) return null;
        Matcher matcher = CALL_TARGET.matcher(call.rhs);
        return matcher.find() ? matcher.group(1) : null;
    }

    static int argumentIndex(String root) {
        Matcher matcher = ARGUMENT.matcher(root);
        return matcher.matches() ? Integer.parseInt(matcher.group(1)) : -1;
    }

    static Map<String, Summary> analyze(Map<String, String> bodies) {
        var parsed = new LinkedHashMap<String, Body>();
        bodies.forEach((name, body) -> {
            var instructions = new ArrayList<IrInstruction>();
            var definitions = new HashMap<String, IrInstruction>();
            for (String line : body.split("\n")) {
                line = line.strip();
                if (line.isEmpty() || line.endsWith(":")) continue;
                IrInstruction instruction = IrInstruction.parse(line);
                instructions.add(instruction);
                if (instruction.result != null) definitions.put(instruction.result, instruction);
            }
            parsed.put(name, new Body(List.copyOf(instructions), definitions));
        });

        Set<String> recursive = recursiveFunctions(parsed);
        var summaries = new LinkedHashMap<String, Summary>();
        for (String name : parsed.keySet())
            summaries.put(name, recursive.contains(name) ? Summary.unknown() : Summary.empty());

        boolean changed;
        do {
            changed = false;
            for (var entry : parsed.entrySet()) {
                String name = entry.getKey();
                if (recursive.contains(name)) continue;
                Summary updated = summarize(entry.getValue(), summaries);
                if (!updated.equals(summaries.get(name))) {
                    summaries.put(name, updated);
                    changed = true;
                }
            }
        } while (changed);
        return Map.copyOf(summaries);
    }

    private static Set<String> recursiveFunctions(Map<String, Body> bodies) {
        var graph = new HashMap<String, Set<String>>();
        bodies.forEach((name, body) -> {
            var targets = new HashSet<String>();
            for (IrInstruction instruction : body.instructions) {
                String callee = callee(instruction);
                if (callee != null && bodies.containsKey(callee)) targets.add(callee);
            }
            graph.put(name, targets);
        });
        var recursive = new HashSet<String>();
        for (String start : bodies.keySet()) {
            for (String next : graph.getOrDefault(start, Set.of())) {
                if (next.equals(start) || reaches(next, start, graph)) {
                    recursive.add(start);
                    break;
                }
            }
        }
        return recursive;
    }

    private static boolean reaches(String start, String target, Map<String, Set<String>> graph) {
        var pending = new ArrayDeque<String>();
        var seen = new HashSet<String>();
        pending.add(start);
        while (!pending.isEmpty()) {
            String current = pending.removeFirst();
            if (!seen.add(current)) continue;
            for (String next : graph.getOrDefault(current, Set.of())) {
                if (next.equals(target)) return true;
                pending.addLast(next);
            }
        }
        return false;
    }

    private static Summary summarize(Body body, Map<String, Summary> summaries) {
        var result = new Builder();
        for (IrInstruction instruction : body.instructions) {
            switch (instruction.opcode) {
                case STORE -> addRoot(result.writes, instruction.operands.get(1).value(),
                        body.definitions, true, result);
                case LOAD -> addRoot(result.reads, instruction.operands.get(0).value(),
                        body.definitions, false, result);
                case CALL -> summarizeCall(instruction, body, summaries, result);
                case OTHER -> {
                    result.unknownWrites = true;
                    result.unknownReads = true;
                }
                default -> { }
            }
        }
        return result.finish();
    }

    private static void addRoot(Set<String> target, String pointer,
                                Map<String, IrInstruction> definitions,
                                boolean write, Builder builder) {
        String root = pointerRoot(pointer, definitions, true, new HashSet<>());
        if (root == null) {
            if (write) builder.unknownWrites = true;
            else builder.unknownReads = true;
            return;
        }
        if (root.startsWith("@") || root.matches("%arg[0-9]+")) target.add(root);
    }

    private static void summarizeCall(IrInstruction call, Body caller,
                                      Map<String, Summary> summaries, Builder builder) {
        String name = callee(call);
        if (name != null && NO_MEMORY_EFFECT.contains(name)) return;
        Summary summary = name == null ? null : summaries.get(name);
        if (summary == null) {
            builder.unknownWrites = true;
            builder.unknownReads = true;
            return;
        }
        if (summary.unknownWrites()) builder.unknownWrites = true;
        if (summary.unknownReads()) builder.unknownReads = true;
        for (String root : summary.writes())
            mapRoot(root, call, caller, true, builder);
        for (String root : summary.reads())
            mapRoot(root, call, caller, false, builder);
    }

    private static void mapRoot(String root, IrInstruction call, Body caller,
                                boolean write, Builder builder) {
        if (root.startsWith("@")) {
            (write ? builder.writes : builder.reads).add(root);
            return;
        }
        int index = argumentIndex(root);
        if (index < 0) {
            if (write) builder.unknownWrites = true;
            else builder.unknownReads = true;
            return;
        }
        if (index >= call.operands.size() || !call.operands.get(index).type().pointer()) {
            if (write) builder.unknownWrites = true;
            else builder.unknownReads = true;
            return;
        }
        String actual = pointerRoot(call.operands.get(index).value(),
                caller.definitions, true, new HashSet<>());
        if (actual == null) {
            if (write) builder.unknownWrites = true;
            else builder.unknownReads = true;
            return;
        }
        // Locals do not escape to this function's caller.
        if (actual.startsWith("@") || actual.matches("%arg[0-9]+"))
            (write ? builder.writes : builder.reads).add(actual);
    }

    private static String pointerRoot(String pointer, Map<String, IrInstruction> definitions,
                                      boolean trackParameters, Set<String> visiting) {
        if (pointer.startsWith("@")) return pointer;
        if (trackParameters && pointer.matches("%arg[0-9]+")) return pointer;
        if (!visiting.add(pointer)) return null;
        IrInstruction definition = definitions.get(pointer);
        String root = null;
        if (definition != null) {
            root = switch (definition.opcode) {
                case ALLOCA -> definition.result;
                case GEP -> pointerRoot(definition.operands.get(0).value(),
                        definitions, trackParameters, visiting);
                case PHI -> {
                    String common = null;
                    for (IrInstruction.PhiInput input : definition.phiInputs) {
                        String inputRoot = pointerRoot(input.value().value(), definitions,
                                trackParameters, new HashSet<>(visiting));
                        if (inputRoot == null
                                || common != null && !common.equals(inputRoot)) {
                            yield null;
                        }
                        common = inputRoot;
                    }
                    yield common;
                }
                case SELECT -> {
                    String left = pointerRoot(definition.operands.get(1).value(),
                            definitions, trackParameters, new HashSet<>(visiting));
                    String right = pointerRoot(definition.operands.get(2).value(),
                            definitions, trackParameters, new HashSet<>(visiting));
                    yield left != null && left.equals(right) ? left : null;
                }
                default -> null;
            };
        }
        visiting.remove(pointer);
        return root;
    }
}
