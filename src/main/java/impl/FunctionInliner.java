package impl;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * 在模块级查找可直接内联的小型函数，将函数体展开到调用点。
 * 展开后的实参会参与调用者的标量优化，例如常量传播和死代码消除。
 */
final class FunctionInliner {
    // 模块解析先定位函数定义，再提取返回类型、符号名和形参列表。
    private static final Pattern DEFINE = Pattern.compile("(?m)^define ");
    private static final Pattern HEADER = Pattern.compile(
            "define (.+?) (@[^ (]+)\\(([^)]*)\\) \\{");
    // 匹配带可选结果名的直接调用，并提取被调函数符号和实参列表。
    private static final Pattern CALL = Pattern.compile(
            "^  (?:(%v[0-9]+) = )?call (.+?) (@[^ (]+)\\((.*)\\)$");
    // LOCAL 匹配需要替换的局部名字，VALUE 用于分配新的临时值编号。
    private static final Pattern LOCAL = Pattern.compile("%(?:arg|v|merge)[0-9]+\\b");
    private static final Pattern VALUE = Pattern.compile("%v([0-9]+)");
    // 入口标签和返回指令不计入上限，用于限制每次展开的代码体积。
    private static final int MAX_INLINE_INSTRUCTIONS = 24;

    /** 保存函数定义头和可优化的函数体。 */
    private record ModuleFunction(String header, String body) {}

    /** 保存要插入调用点的 IR 指令，以及用于替换调用结果的操作数。 */
    private record InlineExpansion(List<String> instructions, String returnedValue) {}

    // 此类通过静态入口处理模块。
    private FunctionInliner() {}

    /** 拆分模块，迭代展开符合条件的调用，再拼回完整模块。 */
    static String optimize(String module) {
        // 保持函数定义的顺序，将声明、全局变量等非函数文本收集到模块头部。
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

        // 一轮展开可能消除函数中的内部调用，使该函数在下一轮满足内联条件。
        boolean changed;
        do {
            changed = false;
            Map<String, ModuleFunction> eligible = eligibleFunctions(functions);
            for (var entry : new ArrayList<>(functions.entrySet())) {
                String callerName = entry.getKey();
                ModuleFunction caller = entry.getValue();
                var rewritten = new ArrayList<String>();
                // 将原调用的 SSA 结果名映射到展开后的返回操作数。
                var callResults = new HashMap<String, String>();
                // 同一个调用者内的展开共享编号，避免新临时值与已有值重名。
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
                // 先替换调用结果，再运行标量优化，让实参参与后续传播和化简。
                if (!rewritten.isEmpty()) {
                    String body = replaceLocals(String.join("\n", rewritten), callResults);
                    functions.put(callerName, new ModuleFunction(caller.header(),
                            ScalarOptimizer.optimize(body)));
                }
            }
        } while (changed);

        // 输出全部函数定义，包括本轮被内联的函数。
        var output = new StringBuilder(prefix);
        for (ModuleFunction function : functions.values()) {
            output.append(function.header()).append('\n')
                    .append(function.body()).append('\n')
                    .append("}\n\n");
        }
        return output.toString().stripTrailing() + "\n";
    }

    /**
     * 筛选以 entry 开始、以 ret 结束并满足大小限制的单基本块函数。
     * 跳过主函数、含栈槽或 phi 的函数，以及仍引用 SPL 内部函数符号的函数。
     */
    private static Map<String, ModuleFunction> eligibleFunctions(
            Map<String, ModuleFunction> functions) {
        var eligible = new LinkedHashMap<String, ModuleFunction>();
        for (var entry : functions.entrySet()) {
            String name = entry.getKey();
            ModuleFunction function = entry.getValue();
            List<String> instructions = function.body().lines()
                    .map(String::strip).filter(line -> !line.isEmpty()).toList();
            if (name.equals("@main0") || instructions.size() > MAX_INLINE_INSTRUCTIONS + 2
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

    /** 将一次调用转换为重命名后的函数体指令和返回操作数。 */
    private static InlineExpansion inlineCall(Matcher call, ModuleFunction callee,
                                              int[] nextValue) {
        Matcher header = HEADER.matcher(callee.header());
        if (!header.matches()) throw new IllegalStateException(callee.header());
        List<String> parameters = split(header.group(3));
        List<String> arguments = split(call.group(4));
        if (parameters.size() != arguments.size()) {
            return new InlineExpansion(List.of(call.group()), null);
        }

        // 形参从调用实参取值，临时值随后获得调用者内的新编号。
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
        // 拷贝返回前的指令。被调函数的 ret 只提供要替换的结果操作数。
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

    /** 按局部名字的边界替换，避免将较短名字误匹配为其他名字的一部分。 */
    private static String replaceLocals(String text, Map<String, String> replacements) {
        return LOCAL.matcher(text).replaceAll(match ->
                Matcher.quoteReplacement(replacements.getOrDefault(match.group(), match.group())));
    }

    /** 按顶层逗号切分参数，保留括号及聚合类型内部的逗号。 */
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

    /** 返回大于当前函数所有已有 %v 编号的起始编号。 */
    private static int nextValueNumber(String body) {
        int highest = 0;
        Matcher matcher = VALUE.matcher(body);
        while (matcher.find()) {
            highest = Math.max(highest, Integer.parseInt(matcher.group(1)));
        }
        return highest + 1;
    }
}
