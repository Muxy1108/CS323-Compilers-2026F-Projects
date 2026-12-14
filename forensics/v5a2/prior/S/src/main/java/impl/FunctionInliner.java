package impl;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Inlines small single-block functions before the caller's scalar passes. */
final class FunctionInliner {
    private static final Pattern DEFINE = Pattern.compile("(?m)^define ");
    private static final Pattern HEADER = Pattern.compile(
            "define (.+?) (@[^ (]+)\\(([^)]*)\\) \\{");
    private static final Pattern CALL = Pattern.compile(
            "^  (?:(%v[0-9]+) = )?call (.+?) (@[^ (]+)\\((.*)\\)$");
    private static final Pattern LOCAL = Pattern.compile("%(?:arg|v|merge)[0-9]+\\b");
    private static final Pattern VALUE = Pattern.compile("%v([0-9]+)");
    private static final int MAX_INLINE_INSTRUCTIONS = 24;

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

        if (Boolean.parseBoolean(System.getProperty("spl.a2.tail", "false"))) {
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

        var output = new StringBuilder(prefix);
        for (ModuleFunction function : functions.values()) {
            output.append(function.header()).append('\n')
                    .append(function.body()).append('\n')
                    .append("}\n\n");
        }
        return output.toString().stripTrailing() + "\n";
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
                    && Boolean.parseBoolean(System.getProperty("spl.a2.leaf", "true"))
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
