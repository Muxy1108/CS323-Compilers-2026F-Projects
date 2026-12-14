package impl;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.StringJoiner;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Applies bounded interprocedural transforms before rerunning scalar passes. */
final class FunctionInliner {
    private static final Pattern DEFINE = Pattern.compile("(?m)^define ");
    private static final Pattern HEADER = Pattern.compile(
            "define (.+?) (@[^ (]+)\\(([^)]*)\\) \\{");
    private static final Pattern CALL = Pattern.compile(
            "^  (?:(%v[0-9]+) = )?call (.+?) (@[^ (]+)\\((.*)\\)$");
    private static final Pattern LOCAL = Pattern.compile("%(?:arg|v|merge)[0-9]+\\b");
    private static final Pattern VALUE = Pattern.compile("%v([0-9]+)\\b");
    private static final Pattern ARGUMENT_VALUE = Pattern.compile("%arg[0-9]+\\b");
    private static final Pattern BRANCH_TARGET = Pattern.compile("label %([^, ]+)");
    private static final Pattern USER_CALL = Pattern.compile(
            "@spl\\.fn\\.[A-Za-z_][A-Za-z0-9_.]*");
    private static final int MAX_INLINE_INSTRUCTIONS = 24;
    private static final int MAX_INLINE_BLOCKS = 6;
    private static final int MAX_INLINE_GROWTH = 96;
    private static final int MAX_SPECIALIZATIONS = 16;
    private static final boolean MULTIBLOCK = enabled("multiblock");
    private static final boolean CALL_CHAIN = enabled("chain");
    private static final boolean SPECIALIZATION = enabled("specialize");
    private static final boolean TAIL_RECURSION = enabled("tail");

    private static boolean enabled(String feature) {
        return Boolean.parseBoolean(System.getProperty("spl.v5.ipo." + feature, "true"));
    }

    private static final class Stats {
        int singleBlock, multiBlock, chain, specialized, tail;
        int legalityRejected, costRejected;

        void report() {
            if (Boolean.getBoolean("spl.v5.stats")) {
                System.err.printf(
                        "v5 ipo single=%d multi=%d chain=%d specialized=%d tail=%d legality=%d cost=%d%n",
                        singleBlock, multiBlock, chain, specialized, tail, legalityRejected, costRejected);
            }
        }
    }

    private record ModuleFunction(String header, String body) {}
    private record InlineExpansion(List<String> instructions, String returnedValue, String continuation) {}

    private FunctionInliner() {}

    static String optimize(String module) {
        var functions = new LinkedHashMap<String, ModuleFunction>();
        var prefix = new StringBuilder();
        int cursor = 0;
        Matcher definition = DEFINE.matcher(module);
        while (definition.find(cursor)) {
            int start = definition.start();
            prefix.append(module, cursor, start);
            int open = module.indexOf("{\n", start);
            int close = module.indexOf("\n}", open);
            if (open < 0 || close < 0) {
                throw new IllegalStateException("Unterminated function definition");
            }
            String header = module.substring(start, open + 1);
            Matcher parsed = HEADER.matcher(header);
            if (!parsed.matches()) {
                throw new IllegalStateException("Unsupported function header: " + header);
            }
            functions.put(parsed.group(2),
                    new ModuleFunction(header, module.substring(open + 2, close)));
            cursor = close + 2;
        }
        prefix.append(module.substring(cursor));
        var stats = new Stats();
        if (TAIL_RECURSION) {
            for (var entry : new ArrayList<>(functions.entrySet())) {
                ModuleFunction function = entry.getValue();
                String converted = TailRecursionConverter.convert(function.header(), function.body());
                if (!converted.equals(function.body())) {
                    stats.tail++;
                    functions.put(entry.getKey(), new ModuleFunction(function.header(),
                            ScalarOptimizer.optimize(converted)));
                }
            }
        }
        if (SPECIALIZATION) specializeConstantArguments(functions, stats);

        var budgets = new HashMap<String, Integer>();
        Set<String> recursive = recursiveFunctions(functions);
        boolean changed;
        do {
            changed = false;
            Map<String, ModuleFunction> eligible = eligibleFunctions(functions, recursive, stats);
            for (var entry : new ArrayList<>(functions.entrySet())) {
                String callerName = entry.getKey();
                ModuleFunction caller = entry.getValue();
                var rewritten = new ArrayList<String>();
                var callerPhis = new ArrayList<Integer>();
                var callResults = new HashMap<String, String>();
                var redirectedPredecessors = new HashMap<String, String>();
                Set<String> labels = labelsIn(caller.body());
                int[] nextValue = {nextValueNumber(caller.body())};
                String callerBlock = null;
                String currentBlock = null;
                int budget = budgets.getOrDefault(callerName, MAX_INLINE_GROWTH);
                boolean callerChanged = false;
                for (String original : caller.body().split("\n", -1)) {
                    String line = replaceLocals(original, callResults);
                    if (line.endsWith(":")) {
                        callerBlock = line.substring(0, line.length() - 1).strip();
                        currentBlock = callerBlock;
                    }
                    if (line.contains(" = phi ")) callerPhis.add(rewritten.size());
                    Matcher call = CALL.matcher(line);
                    ModuleFunction callee = call.matches() ? eligible.get(call.group(3)) : null;
                    if (callee == null || callerName.equals(call.group(3))) {
                        rewritten.add(line);
                        continue;
                    }
                    boolean multiblock = labelsIn(callee.body()).size() > 1;
                    InlineExpansion expansion = inlineCall(call, callee, nextValue, labels, currentBlock,
                            multiblock);
                    if (expansion == null) {
                        stats.legalityRejected++;
                        rewritten.add(line);
                        continue;
                    }
                    if (expansion.instructions().size() > budget) {
                        stats.costRejected++;
                        rewritten.add(line);
                        continue;
                    }
                    budget -= expansion.instructions().size();
                    if (multiblock) stats.multiBlock++;
                    else stats.singleBlock++;
                    if (USER_CALL.matcher(callee.body()).find()) stats.chain++;
                    changed = true;
                    callerChanged = true;
                    rewritten.addAll(expansion.instructions());
                    if (call.group(1) != null && expansion.returnedValue() != null) {
                        callResults.put(call.group(1), expansion.returnedValue());
                    }
                    if (multiblock) {
                        currentBlock = expansion.continuation();
                        redirectedPredecessors.put(callerBlock, currentBlock);
                    }
                }
                budgets.put(callerName, budget);
                if (callerChanged) {
                    if (!redirectedPredecessors.isEmpty()) {
                        for (int index : callerPhis) {
                            rewritten.set(index, rewritePhi(rewritten.get(index), redirectedPredecessors));
                        }
                    }
                    String body = replaceLocals(String.join("\n", rewritten), callResults);
                    functions.put(callerName, new ModuleFunction(caller.header(),
                            ScalarOptimizer.optimize(body)));
                }
            }
        } while (changed);

        var output = new StringBuilder(prefix);
        for (ModuleFunction function : functions.values()) {
            output.append(function.header()).append('\n')
                    .append(function.body()).append('\n')
                    .append("}\n\n");
        }
        stats.report();
        return output.toString().stripTrailing() + "\n";
    }

    private static void specializeConstantArguments(
            Map<String, ModuleFunction> functions, Stats stats) {
        var specialized = new HashMap<String, String>();
        int[] cloneNumber = {0};
        boolean changed;
        do {
            changed = false;
            for (var callerEntry : new ArrayList<>(functions.entrySet())) {
                String callerName = callerEntry.getKey();
                ModuleFunction caller = callerEntry.getValue();
                var lines = new ArrayList<String>();
                boolean callerChanged = false;
                for (String line : caller.body().split("\n", -1)) {
                    Matcher call = CALL.matcher(line);
                    if (!call.matches() || !functions.containsKey(call.group(3))
                            || sameFamily(callerName, call.group(3))
                            || call.group(3).contains(".const.")) {
                        lines.add(line);
                        continue;
                    }
                    List<String> arguments = split(call.group(4));
                    boolean hasConstant = false;
                    var signature = new StringBuilder(call.group(3));
                    var replacements = new HashMap<String, String>();
                    ModuleFunction callee = functions.get(call.group(3));
                    Matcher calleeHeader = HEADER.matcher(callee.header());
                    if (!calleeHeader.matches()) {
                        lines.add(line);
                        continue;
                    }
                    List<String> parameters = split(calleeHeader.group(3));
                    for (int i = 0; i < arguments.size() && i < parameters.size(); i++) {
                        String argument = arguments.get(i).strip();
                        String operand = argument.substring(argument.lastIndexOf(' ') + 1);
                        if (!argument.startsWith("i32 ")) continue;
                        try {
                            Integer.parseInt(operand);
                            hasConstant = true;
                            signature.append('|').append(i).append('=').append(operand);
                            String parameter = parameters.get(i).strip();
                            replacements.put(parameter.substring(parameter.lastIndexOf(' ') + 1),
                                    operand);
                        } catch (NumberFormatException ignored) {
                            // Non-constant parameters retain their runtime values.
                        }
                    }
                    if (!hasConstant) {
                        lines.add(line);
                        continue;
                    }
                    String key = signature.toString();
                    String cloneName = specialized.get(key);
                    if (cloneName == null) {
                        if (specialized.size() >= MAX_SPECIALIZATIONS) {
                            stats.costRejected++;
                            lines.add(line);
                            continue;
                        }
                        stats.specialized++;
                        cloneName = call.group(3) + ".const." + cloneNumber[0]++;
                        String cloneBody = ARGUMENT_VALUE.matcher(callee.body()).replaceAll(match ->
                                Matcher.quoteReplacement(replacements.getOrDefault(
                                        match.group(), match.group())));
                        String cloneHeader = callee.header().replace(call.group(3), cloneName);
                        functions.put(cloneName, new ModuleFunction(cloneHeader,
                                ScalarOptimizer.optimize(cloneBody)));
                        specialized.put(key, cloneName);
                        changed = true;
                    }
                    String rewritten = line.replace(call.group(3), cloneName);
                    lines.add(rewritten);
                    if (!rewritten.equals(line)) {
                        callerChanged = true;
                        changed = true;
                    }
                }
                if (callerChanged) {
                    functions.put(callerName, new ModuleFunction(caller.header(),
                            String.join("\n", lines)));
                }
            }
        } while (changed);
    }

    private static boolean sameFamily(String left, String right) {
        String leftBase = left.replaceFirst("\\.const\\.[0-9]+$", "");
        String rightBase = right.replaceFirst("\\.const\\.[0-9]+$", "");
        return leftBase.equals(rightBase);
    }

    private static Map<String, ModuleFunction> eligibleFunctions(
            Map<String, ModuleFunction> functions, Set<String> recursive, Stats stats) {
        var eligible = new LinkedHashMap<String, ModuleFunction>();
        for (var entry : functions.entrySet()) {
            String name = entry.getKey();
            ModuleFunction function = entry.getValue();
            List<String> lines = function.body().lines()
                    .map(String::strip).filter(line -> !line.isEmpty()).toList();
            Set<String> labels = labelsIn(function.body());
            if (name.equals("@main0")) continue;
            boolean multiblock = labels.size() > 1;
            boolean chain = USER_CALL.matcher(function.body()).find();
            if ((multiblock && !MULTIBLOCK) || (chain && !CALL_CHAIN)) continue;
            if (recursive.contains(name) || lines.isEmpty() || !lines.get(0).equals("entry:")
                    || lines.stream().noneMatch(line -> line.startsWith("ret "))
                    || lines.stream().anyMatch(line -> line.contains(" = alloca ")
                            || line.startsWith("alloca ") || line.contains("@llvm.stack"))) {
                stats.legalityRejected++;
                continue;
            }
            if (lines.size() - labels.size() > MAX_INLINE_INSTRUCTIONS + 1
                    || labels.size() > MAX_INLINE_BLOCKS) {
                stats.costRejected++;
                continue;
            }
            if (multiblock ? acyclic(lines, labels) : lines.get(lines.size() - 1).startsWith("ret ")) {
                eligible.put(name, function);
            } else {
                stats.legalityRejected++;
            }
        }
        return eligible;
    }

    private static Set<String> recursiveFunctions(Map<String, ModuleFunction> functions) {
        var graph = new HashMap<String, Set<String>>();
        functions.forEach((name, function) -> {
            var calls = new HashSet<String>();
            Matcher matcher = USER_CALL.matcher(function.body());
            while (matcher.find()) {
                if (functions.containsKey(matcher.group())) calls.add(matcher.group());
            }
            graph.put(name, calls);
        });
        var recursive = new HashSet<String>();
        for (String start : functions.keySet()) {
            if (reaches(start, start, graph, new HashSet<>())) {
                recursive.add(start);
            }
        }
        return recursive;
    }

    private static boolean reaches(String current, String target,
                                   Map<String, Set<String>> graph, Set<String> visiting) {
        for (String next : graph.getOrDefault(current, Set.of())) {
            if (next.equals(target) || (visiting.add(next)
                    && reaches(next, target, graph, visiting))) {
                return true;
            }
        }
        return false;
    }

    private static Set<String> labelsIn(String body) {
        var labels = new HashSet<String>();
        body.lines().filter(line -> line.endsWith(":"))
                .forEach(line -> labels.add(line.substring(0, line.length() - 1).strip()));
        return labels;
    }

    private static boolean acyclic(List<String> lines, Set<String> labels) {
        var successors = new HashMap<String, List<String>>();
        var incoming = new HashMap<String, Integer>();
        labels.forEach(label -> incoming.put(label, 0));
        String block = null;
        for (String line : lines) {
            if (line.endsWith(":")) {
                block = line.substring(0, line.length() - 1);
            } else if (line.startsWith("br ")) {
                var targets = IrInstruction.parse(line).successors;
                successors.put(block, targets);
                for (String target : targets) incoming.merge(target, 1, Integer::sum);
            }
        }
        var ready = new ArrayDeque<String>();
        incoming.forEach((label, count) -> {
            if (count == 0) ready.add(label);
        });
        int visited = 0;
        while (!ready.isEmpty()) {
            visited++;
            for (String target : successors.getOrDefault(ready.remove(), List.of())) {
                if (incoming.merge(target, -1, Integer::sum) == 0) ready.add(target);
            }
        }
        return visited == labels.size();
    }

    private static InlineExpansion inlineCall(Matcher call, ModuleFunction callee, int[] nextValue,
                                              Set<String> labels, String callerBlock, boolean multiblock) {
        Matcher header = HEADER.matcher(callee.header());
        if (!header.matches()) throw new IllegalStateException(callee.header());
        List<String> parameters = split(header.group(3));
        List<String> arguments = split(call.group(4));
        if (parameters.size() != arguments.size()) {
            return null;
        }

        var replacements = new HashMap<String, String>();
        for (int i = 0; i < parameters.size(); i++) {
            String parameter = parameters.get(i).strip();
            String parameterName = parameter.substring(parameter.lastIndexOf(' ') + 1);
            String argument = arguments.get(i).strip();
            replacements.put(parameterName, argument.substring(argument.lastIndexOf(' ') + 1));
        }

        List<String> body = callee.body().lines().map(String::strip)
                .filter(item -> !item.isEmpty())
                .toList();
        for (String line : body) {
            int assignment = line.indexOf(" = ");
            if (assignment >= 0) {
                replacements.put(line.substring(0, assignment), "%v" + nextValue[0]++);
            }
        }

        if (!multiblock) {
            IrInstruction ret = IrInstruction.parse(body.get(body.size() - 1));
            List<String> instructions = body.subList(1, body.size() - 1).stream()
                    .map(line -> "  " + replaceLocals(line, replacements)).toList();
            String returned = ret.operands.isEmpty() ? null : replaceLocals(ret.operands.get(0).value(), replacements);
            return new InlineExpansion(instructions, returned, null);
        }

        // Splice the callee entry into the caller's current block, and give
        // every return a common continuation for the instructions after the call.
        var blockNames = new HashMap<String, String>();
        blockNames.put("entry", callerBlock);
        for (String line : body) {
            if (line.endsWith(":") && !line.equals("entry:")) {
                blockNames.put(line.substring(0, line.length() - 1), freshLabel(labels, nextValue));
            }
        }
        String continuation = freshLabel(labels, nextValue);
        var instructions = new ArrayList<String>();
        var returns = new StringJoiner(", ");
        String block = callerBlock;
        for (String line : body.subList(1, body.size())) {
            if (line.endsWith(":")) {
                block = blockNames.get(line.substring(0, line.length() - 1));
                instructions.add(block + ":");
                continue;
            }
            String rewritten = replaceLocals(line, replacements);
            if (line.startsWith("ret ")) {
                IrInstruction ret = IrInstruction.parse(rewritten);
                if (!ret.operands.isEmpty()) {
                    returns.add("[ " + ret.operands.get(0).value() + ", %" + block + " ]");
                }
                instructions.add("  br label %" + continuation);
            } else if (line.startsWith("br ")) {
                instructions.add("  " + BRANCH_TARGET.matcher(rewritten).replaceAll(match ->
                        Matcher.quoteReplacement("label %" + blockNames.get(match.group(1)))));
            } else {
                instructions.add(rewritePhi("  " + rewritten, blockNames));
            }
        }
        instructions.add(continuation + ":");
        if (call.group(1) != null) {
            instructions.add("  " + call.group(1) + " = phi " + call.group(2) + " " + returns);
        }
        return new InlineExpansion(instructions, null, continuation);
    }

    private static String freshLabel(Set<String> used, int[] nextValue) {
        String label;
        do {
            label = "inline." + nextValue[0]++;
        } while (!used.add(label));
        return label;
    }

    private static String rewritePhi(String line, Map<String, String> labels) {
        if (!line.contains(" = phi ")) return line;
        IrInstruction phi = IrInstruction.parse(line);
        var inputs = phi.phiInputs.stream().map(input -> new IrInstruction.PhiInput(input.value(),
                labels.getOrDefault(input.predecessor(), input.predecessor()))).toList();
        return "  " + phi.result + " = " + phi.withPhiInputs(inputs).rhs;
    }

    private static String replaceLocals(String text, Map<String, String> replacements) {
        return LOCAL.matcher(text).replaceAll(match ->
                Matcher.quoteReplacement(replacements.getOrDefault(match.group(), match.group())));
    }

    private static List<String> split(String text) {
        if (text.isBlank()) return List.of();
        var result = new ArrayList<String>();
        int depth = 0;
        int start = 0;
        for (int i = 0; i < text.length(); i++) {
            char c = text.charAt(i);
            if (c == '[' || c == '{' || c == '(') depth++;
            else if (c == ']' || c == '}' || c == ')') depth--;
            if (c == ',' && depth == 0) {
                result.add(text.substring(start, i));
                start = i + 1;
            }
        }
        result.add(text.substring(start));
        return result;
    }

    private static int nextValueNumber(String body) {
        int highest = 0;
        Matcher matcher = VALUE.matcher(body);
        while (matcher.find()) {
            highest = Math.max(highest, Integer.parseInt(matcher.group(1)));
        }
        return highest + 1;
    }
}
