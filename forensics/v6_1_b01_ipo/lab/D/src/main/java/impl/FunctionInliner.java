package impl;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.HashSet;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Inlines small single-block, multi-block leaf, specialized, and acyclic-chain calls. */
final class FunctionInliner {
    private static final Pattern DEFINE = Pattern.compile("(?m)^define ");
    private static final Pattern HEADER = Pattern.compile(
            "define (.+?) (@[^ (]+)\\(([^)]*)\\) \\{");
    private static final Pattern CALL = Pattern.compile(
            "^  (?:(%v[0-9]+) = )?call (.+?) (@[^ (]+)\\((.*)\\)$");
    private static final Pattern LOCAL = Pattern.compile("%(?:arg|v|merge)[0-9]+\\b");
    private static final Pattern VALUE = Pattern.compile("%v([0-9]+)");
    private static final int MAX_INLINE_INSTRUCTIONS = 24;
    private static final int MAX_CHAIN_DEPTH = 2;
    private static final int MAX_CHAIN_INSTRUCTIONS = 32;
    private static final int MAX_CHAIN_BLOCKS = 4;
    private static final int MAX_CHAIN_GROWTH = 72;

    private record ModuleFunction(String header, String body) {}
    private record InlineExpansion(List<String> instructions, String returnedValue) {}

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

        if (Boolean.parseBoolean(System.getProperty("spl.a2.tail", "true"))) {
            functions.replaceAll((name, fn) -> fn.header().startsWith("define i32 ")
                    ? new ModuleFunction(fn.header(), TailRecursionConverter.convert(fn.header(), fn.body()))
                    : fn);
        }
        boolean changed;
        do {
            changed = false;
            Map<String, ModuleFunction> eligible = eligibleFunctions(functions);
            for (var entry : new ArrayList<>(functions.entrySet())) {
                String callerName = entry.getKey();
                ModuleFunction caller = entry.getValue();
                var rewritten = new ArrayList<String>();
                var callResults = new HashMap<String, String>();
                int[] nextValue = {nextValueNumber(caller.body())};
                for (String line : caller.body().split("\n", -1)) {
                    Matcher call = CALL.matcher(line);
                    ModuleFunction callee = call.matches() ? eligible.get(call.group(3)) : null;
                    if (callee == null || callerName.equals(call.group(3))) {
                        rewritten.add(line);
                        continue;
                    }
                    changed = true;
                    InlineExpansion expansion = inlineCall(call, callee, nextValue);
                    rewritten.addAll(expansion.instructions());
                    if (call.group(1) != null && expansion.returnedValue() != null) {
                        callResults.put(call.group(1), expansion.returnedValue());
                    }
                }
                if (!rewritten.isEmpty()) {
                    String body = replaceLocals(String.join("\n", rewritten), callResults);
                    functions.put(callerName, new ModuleFunction(caller.header(),
                            ScalarOptimizer.optimize(body)));
                }
            }
        } while (changed);

        if (enabled("leaf")) inlineLeaves(functions);
        if (enabled("specialize")) specialize(functions);
        if (enabled("chain")) inlineChains(functions);
        var output = new StringBuilder(prefix);
        for (ModuleFunction function : functions.values()) {
            output.append(function.header()).append('\n')
                    .append(function.body()).append('\n')
                    .append("}\n\n");
        }
        return output.toString().stripTrailing() + "\n";
    }

    private record Signature(String name, Map<String, String> constants) {}

    // One pass over original callers. A clone retains the generic ABI so
    // argument evaluation, including side effects, is unchanged.
    private static void specialize(Map<String, ModuleFunction> functions) {
        var clones = new LinkedHashMap<Signature, ModuleFunction>();
        var residual = new LinkedHashMap<String, ModuleFunction>();
        var counts = new HashMap<String, Integer>();
        for (var entry : functions.entrySet()) {
            var caller = entry.getValue();
            var lines = new ArrayList<String>();
            var replacements = new HashMap<String, String>();
            int[] next = {nextValueNumber(caller.body)};
            int budget = 32;
            boolean changed = false;
            for (String line : caller.body.lines().toList()) {
                var call = CALL.matcher(line);
                ModuleFunction fn = call.matches() ? functions.get(call.group(3)) : null;
                if (fn == null || !acyclicLeaf(fn, 64, 20)) {
                    lines.add(line);
                    continue;
                }
                String name = call.group(3);
                var args = split(call.group(4));
                var constants = new HashMap<String, String>();
                for (int i = 0; i < args.size(); i++) {
                    String arg = args.get(i).strip();
                    if (arg.matches("i32 -?[0-9]+")) constants.put("%arg" + i, arg.substring(4));
                }
                var key = new Signature(name, Map.copyOf(constants));
                ModuleFunction specialized = clones.get(key);
                if (specialized == null && !constants.isEmpty() && clones.size() < 8
                        && counts.getOrDefault(name, 0) < 2) {
                    String body = ScalarOptimizer.cleanAfterInlining(replaceLocals(fn.body, constants));
                    if (body.lines().count() < fn.body.lines().count()
                            && body.lines().count() <= 24
                            && body.lines().filter(l -> l.endsWith(":")).count()
                            < fn.body.lines().filter(l -> l.endsWith(":")).count()) {
                        String symbol = name + ".spec." + clones.size();
                        specialized = new ModuleFunction(fn.header.replace(name + "(", symbol + "("), body);
                        clones.put(key, specialized);
                        counts.merge(name, 1, Integer::sum);
                    }
                }
                if (specialized == null) {
                    lines.add(line);
                    continue;
                }
                changed = true;
                int cost = (int) specialized.body.lines().count();
                if (cost <= budget && !specialized.body.contains("br ")
                        && !specialized.body.contains(" = phi ") && !specialized.body.contains("%merge")) {
                    budget -= cost;
                    var expansion = inlineCall(call, specialized, next);
                    lines.addAll(expansion.instructions);
                    if (call.group(1) != null) replacements.put(call.group(1), expansion.returnedValue);
                } else {
                    var header = HEADER.matcher(specialized.header);
                    if (!header.matches()) throw new IllegalStateException(specialized.header);
                    String symbol = header.group(2);
                    residual.put(symbol, specialized);
                    lines.add(line.replace(name + "(", symbol + "("));
                }
            }
            if (changed) {
                replacements.replaceAll((key, value) -> {
                    while (replacements.containsKey(value)) value = replacements.get(value);
                    return value;
                });
                String body = replaceLocals(String.join("\n", lines), replacements);
                entry.setValue(new ModuleFunction(caller.header, ScalarOptimizer.cleanAfterInlining(body)));
            }
        }
        functions.putAll(residual);
    }

    private static boolean enabled(String feature) {
        return Boolean.parseBoolean(System.getProperty("v61." + feature, "true"));
    }

    private static final Pattern TOKEN = Pattern.compile("%[a-zA-Z_][a-zA-Z0-9_.]*");

    // Only forward edges in source order. This also rejects converted tail loops.
    private static boolean acyclicLeaf(ModuleFunction fn, int maxCost, int maxBlocks) {
        return acyclicFunction(fn, maxCost, maxBlocks, 2, false);
    }

    private static boolean acyclicFunction(ModuleFunction fn, int maxCost, int maxBlocks,
                                           int minBlocks, boolean allowCalls) {
        if (!fn.header.startsWith("define i32 ") || !fn.body.startsWith("entry:")
                || fn.body.contains("alloca ")
                || !allowCalls && fn.body.contains("call ")) return false;
        var labels = new HashSet<String>();
        int count = 0;
        for (String line : fn.body.lines().toList()) {
            if (line.isBlank()) continue;
            if (line.endsWith(":")) {
                labels.add(line.substring(0, line.length() - 1));
            } else {
                if (++count > maxCost) return false;
                if (line.startsWith("  br ")) {
                    for (String target : IrInstruction.parse(line.strip()).successors)
                        if (labels.contains(target)) return false;
                }
            }
        }
        return labels.size() >= minBlocks && labels.size() <= maxBlocks
                && fn.body.contains("ret i32 ");
    }

    private static void inlineLeaves(Map<String, ModuleFunction> functions) {
        var leaves = new HashMap<String, ModuleFunction>();
        functions.forEach((name, fn) -> {
            if (!name.equals("@main0") && acyclicLeaf(fn, 24, 4)) leaves.put(name, fn);
        });
        functions.replaceAll((name, fn) -> expandSites(fn, leaves));
    }

    // A bounded second pass collapses short acyclic chains after leaf inlining.
    // Functions in recursive cycles are never cloned.
    private static void inlineChains(Map<String, ModuleFunction> functions) {
        Set<String> recursive = recursiveFunctions(functions);
        var eligible = new LinkedHashMap<String, ModuleFunction>();
        functions.forEach((name, fn) -> {
            if (!name.equals("@main0") && !recursive.contains(name)
                    && acyclicFunction(fn, MAX_CHAIN_INSTRUCTIONS, MAX_CHAIN_BLOCKS, 1, true))
                eligible.put(name, fn);
        });
        if (eligible.isEmpty()) return;
        for (var entry : new ArrayList<>(functions.entrySet())) {
            if (recursive.contains(entry.getKey())) continue;
            ModuleFunction expanded = expandSites(entry.getValue(), eligible,
                    MAX_CHAIN_DEPTH, MAX_CHAIN_GROWTH, entry.getKey());
            if (expanded != entry.getValue()) entry.setValue(expanded);
        }
    }

    private static Set<String> recursiveFunctions(Map<String, ModuleFunction> functions) {
        var graph = new HashMap<String, Set<String>>();
        functions.forEach((name, fn) -> {
            var targets = new HashSet<String>();
            for (String line : fn.body().lines().toList()) {
                Matcher call = CALL.matcher(line);
                if (call.matches() && functions.containsKey(call.group(3)))
                    targets.add(call.group(3));
            }
            graph.put(name, targets);
        });
        var recursive = new HashSet<String>();
        for (String start : functions.keySet()) {
            for (String next : graph.getOrDefault(start, Set.of())) {
                if (next.equals(start) || reaches(next, start, graph)) {
                    recursive.add(start);
                    break;
                }
            }
        }
        return recursive;
    }

    private static boolean reaches(String start, String target,
                                   Map<String, Set<String>> graph) {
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

    private static String rename(String line, Map<String, String> names) {
        return TOKEN.matcher(line).replaceAll(m ->
                Matcher.quoteReplacement(names.getOrDefault(m.group(), m.group())));
    }

    private static ModuleFunction expandSites(ModuleFunction caller, Map<String, ModuleFunction> leaves) {
        return expandSites(caller, leaves, 1, 48, null);
    }

    private static ModuleFunction expandSites(ModuleFunction caller,
                                              Map<String, ModuleFunction> leaves,
                                              int depth, int budget, String callerName) {
        var lines = new ArrayList<String>();
        var originalPhis = new ArrayList<Integer>();
        var redirected = new HashMap<String, String>();
        var callResults = new HashMap<String, String>();
        int[] next = {nextValueNumber(caller.body)};
        String original = null;
        String current = null;
        int remaining = budget;
        for (String line : caller.body.lines().toList()) {
            if (line.endsWith(":")) {
                original = current = line.substring(0, line.length() - 1);
            }
            Matcher call = CALL.matcher(line);
            ModuleFunction leaf = call.matches() && !call.group(3).equals(callerName)
                    ? leaves.get(call.group(3)) : null;
            if (leaf == null) {
                if (line.contains(" = phi ")) originalPhis.add(lines.size());
                lines.add(line);
                continue;
            }
            ModuleFunction expanded = leaf;
            if (depth > 1) {
                expanded = expandSites(leaf, leaves, depth - 1,
                        Math.min(MAX_CHAIN_GROWTH, remaining), call.group(3));
            }
            int labels = (int) expanded.body.lines().filter(s -> s.endsWith(":")).count();
            if (labels == 1) {
                InlineExpansion expansion = inlineCall(call, expanded, next);
                int cost = expansion.instructions().size();
                if (cost > remaining) {
                    if (line.contains(" = phi ")) originalPhis.add(lines.size());
                    lines.add(line);
                    continue;
                }
                remaining -= cost;
                lines.addAll(expansion.instructions());
                if (call.group(1) != null && expansion.returnedValue() != null)
                    callResults.put(call.group(1), expansion.returnedValue());
            } else {
                int cost = (int) expanded.body.lines().count();
                if (cost > remaining) {
                    if (line.contains(" = phi ")) originalPhis.add(lines.size());
                    lines.add(line);
                    continue;
                }
                remaining -= cost;
                current = splice(lines, current, call, expanded, next);
                redirected.put("%" + original, "%" + current);
            }
        }
        if (redirected.isEmpty() && callResults.isEmpty()) return caller;
        // A split changes every old outgoing edge, including backedges to an
        // earlier header. Newly emitted PHIs already use the new block names.
        for (int index : originalPhis)
            lines.set(index, rename(lines.get(index), redirected));
        callResults.replaceAll((key, value) -> {
            while (callResults.containsKey(value)) value = callResults.get(value);
            return value;
        });
        String body = ScalarOptimizer.cleanAfterInlining(
                replaceLocals(String.join("\n", lines), callResults));
        return new ModuleFunction(caller.header, body);
    }

    private static String splice(List<String> out, String current, Matcher call,
                                 ModuleFunction leaf, int[] next) {
        Matcher header = HEADER.matcher(leaf.header);
        if (!header.matches()) throw new IllegalStateException(leaf.header);
        var parameters = split(header.group(3));
        var arguments = split(call.group(4));
        var names = new HashMap<String, String>();
        for (int i = 0; i < parameters.size(); i++) {
            String formal = parameters.get(i).strip();
            String actual = arguments.get(i).strip();
            names.put(formal.substring(formal.lastIndexOf(' ') + 1),
                    actual.substring(actual.lastIndexOf(' ') + 1));
        }
        String prefix = "ipo." + next[0]++ + ".";
        String join = prefix + "return";
        var body = leaf.body.lines().map(String::strip).filter(s -> !s.isEmpty()).toList();
        names.put("%entry", "%" + current);
        for (String line : body) {
            if (line.endsWith(":") && !line.equals("entry:")) {
                String label = line.substring(0, line.length() - 1);
                names.put("%" + label, "%" + prefix + label);
            } else if (line.startsWith("%")) {
                names.put(line.substring(0, line.indexOf(' ')), "%v" + next[0]++);
            }
        }
        var results = new ArrayList<String>();
        for (String line : body.subList(1, body.size())) {
            if (line.endsWith(":")) {
                current = prefix + line.substring(0, line.length() - 1);
                out.add(current + ":");
            } else if (line.startsWith("ret i32 ")) {
                results.add("[ " + rename(line.substring(8), names) + ", %" + current + " ]");
                out.add("  br label %" + join);
            } else {
                out.add("  " + rename(line, names));
            }
        }
        out.add(join + ":");
        if (call.group(1) != null)
            out.add("  " + call.group(1) + " = phi i32 " + String.join(", ", results));
        return join;
    }

    private static Map<String, ModuleFunction> eligibleFunctions(
            Map<String, ModuleFunction> functions) {
        var eligible = new LinkedHashMap<String, ModuleFunction>();
        for (var entry : functions.entrySet()) {
            String name = entry.getKey();
            ModuleFunction function = entry.getValue();
            List<String> instructions = function.body().lines()
                    .map(String::strip).filter(line -> !line.isEmpty()).toList();
            // Extra budget only for a call-free leaf with one direct use.
            int budget = MAX_INLINE_INSTRUCTIONS;
            if (instructions.size() > budget + 2 && instructions.size() <= 34
                    && Boolean.parseBoolean(System.getProperty("spl.a2.leaf", "false"))
                    && !function.body().contains("call ")
                    && functions.values().stream().flatMap(fn -> fn.body().lines())
                            .filter(line -> line.contains(" " + name + "(")).limit(2).count() == 1) {
                budget = 32;
            }
            if (name.equals("@main0") || instructions.size() > budget + 2
                    || instructions.isEmpty() || !instructions.get(0).equals("entry:")
                    || !instructions.get(instructions.size() - 1).startsWith("ret ")) {
                continue;
            }
            boolean singleBlock = instructions.stream()
                    .skip(1)
                    .noneMatch(line -> line.endsWith(":") || line.startsWith("br ")
                            || line.startsWith("alloca ") || line.contains(" = alloca ")
                            || line.startsWith("phi ") || line.contains(" = phi "));
            if (singleBlock && !function.body().contains("@spl.fn.")) {
                eligible.put(name, function);
            }
        }
        return eligible;
    }

    private static InlineExpansion inlineCall(Matcher call, ModuleFunction callee,
                                              int[] nextValue) {
        Matcher header = HEADER.matcher(callee.header());
        if (!header.matches()) throw new IllegalStateException(callee.header());
        List<String> parameters = split(header.group(3));
        List<String> arguments = split(call.group(4));
        if (parameters.size() != arguments.size()) {
            return new InlineExpansion(List.of(call.group()), null);
        }

        var replacements = new HashMap<String, String>();
        for (int i = 0; i < parameters.size(); i++) {
            String parameter = parameters.get(i).strip();
            String parameterName = parameter.substring(parameter.lastIndexOf(' ') + 1);
            String argument = arguments.get(i).strip();
            replacements.put(parameterName, argument.substring(argument.lastIndexOf(' ') + 1));
        }

        List<String> body = callee.body().lines().map(String::strip)
                .filter(item -> !item.isEmpty() && !item.equals("entry:"))
                .toList();
        String ret = body.get(body.size() - 1);
        List<String> instructions = body.subList(0, body.size() - 1);
        for (String instruction : instructions) {
            Matcher locals = VALUE.matcher(instruction);
            while (locals.find()) {
                String old = locals.group();
                replacements.putIfAbsent(old, "%v" + nextValue[0]++);
            }
        }

        var output = new StringBuilder();
        for (String instruction : instructions) {
            output.append("  ").append(replaceLocals(instruction, replacements)).append('\n');
        }
        String retValue = ret.substring(ret.indexOf(' ', 4) + 1);
        String replacedReturn = replaceLocals(retValue, replacements);
        return new InlineExpansion(output.toString().stripTrailing().lines().toList(),
                retValue.equals("void") ? null : replacedReturn);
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
