package impl;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Converts direct tail self-calls into a parameter loop. */
final class TailRecursionConverter {
    private static final Pattern HEADER = Pattern.compile(
            "define (.+?) (@[^ (]+)\\(([^)]*)\\) \\{");
    private static final Pattern ARGUMENT = Pattern.compile("%arg[0-9]+\\b");
    private static final Pattern VALUE = Pattern.compile("%v([0-9]+)\\b");

    private TailRecursionConverter() {}

    static String convert(String header, String body) {
        Matcher parsed = HEADER.matcher(header);
        if (!parsed.matches()) return body;
        String function = parsed.group(2);
        List<String> parameters = split(parsed.group(3));
        if (parameters.stream().anyMatch(parameter -> !parameter.strip().matches("i32 %arg[0-9]+"))
                || body.contains(" = alloca ") || body.contains("@llvm.stack")) {
            return body;
        }
        var blocks = parse(body);
        var calls = new ArrayList<TailCall>();
        for (var entry : blocks.entrySet()) {
            List<IrInstruction> instructions = entry.getValue();
            for (int i = 0; i + 1 < instructions.size(); i++) {
                IrInstruction call = instructions.get(i);
                IrInstruction ret = instructions.get(i + 1);
                if (call.opcode == IrInstruction.Opcode.CALL
                        && callee(call).equals(function)
                        && call.result != null
                        && ret.opcode == IrInstruction.Opcode.RET
                        && ret.operands.size() == 1
                        && ret.operands.get(0).value().equals(call.result)
                        && call.operands.size() == parameters.size()) {
                    calls.add(new TailCall(entry.getKey(), i, call));
                }
            }
        }
        if (calls.isEmpty()) return body;

        Set<String> labels = blocks.keySet();
        if (labels.contains("tail.loop") || labels.contains("tail.body")) return body;
        int[] next = {nextValueNumber(blocks)};
        var parameterValues = new ArrayList<String>();
        var parameterTypes = new ArrayList<String>();
        for (String parameter : parameters) {
            String typed = parameter.strip();
            int space = typed.lastIndexOf(' ');
            parameterTypes.add(typed.substring(0, space));
            parameterValues.add("%v" + next[0]++);
        }
        var argumentNames = new HashMap<String, String>();
        for (int i = 0; i < parameterValues.size(); i++) {
            argumentNames.put("%arg" + i, parameterValues.get(i));
        }
        blocks.values().forEach(instructions -> instructions.replaceAll(instruction ->
                instruction.withRhs(renameArguments(instruction.rhs, argumentNames))));

        for (TailCall tail : calls) {
            List<IrInstruction> instructions = blocks.get(tail.block);
            instructions.remove(tail.instructionIndex + 1);
            instructions.remove(tail.instructionIndex);
            instructions.add(IrInstruction.parse("br label %tail.loop"));
        }

        var headerPhiInputs = new ArrayList<List<String>>();
        for (int i = 0; i < parameters.size(); i++) {
            var incoming = new ArrayList<String>();
            incoming.add("%arg" + i);
            for (TailCall tail : calls) {
                incoming.add(renameArguments(tail.call.operands.get(i).value(), argumentNames));
            }
            headerPhiInputs.add(incoming);
        }

        var output = new LinkedHashMap<String, List<IrInstruction>>();
        output.put("entry", List.of(IrInstruction.parse("br label %tail.loop")));
        var loop = new ArrayList<IrInstruction>();
        for (int i = 0; i < parameters.size(); i++) {
            var inputs = new ArrayList<String>();
            inputs.add("[ %arg" + i + ", %entry ]");
            for (int j = 0; j < calls.size(); j++) {
                inputs.add("[ " + headerPhiInputs.get(i).get(j + 1) + ", %"
                        + calls.get(j).block + " ]");
            }
            loop.add(IrInstruction.parse(parameterValues.get(i) + " = phi "
                    + parameterTypes.get(i) + " " + String.join(", ", inputs)));
        }
        loop.add(IrInstruction.parse("br label %tail.body"));
        output.put("tail.loop", loop);

        List<IrInstruction> originalEntry = blocks.remove("entry");
        output.put("tail.body", originalEntry);
        output.putAll(blocks);
        return serialize(output);
    }

    private static String callee(IrInstruction call) {
        int open = call.rhs.indexOf('(');
        return call.rhs.substring(call.rhs.lastIndexOf(' ', open) + 1, open);
    }

    private static Map<String, List<IrInstruction>> parse(String body) {
        var blocks = new LinkedHashMap<String, List<IrInstruction>>();
        List<IrInstruction> current = null;
        for (String line : body.split("\n")) {
            String stripped = line.strip();
            if (stripped.isEmpty()) continue;
            if (stripped.endsWith(":")) {
                current = new ArrayList<>();
                blocks.put(stripped.substring(0, stripped.length() - 1), current);
            } else {
                current.add(IrInstruction.parse(stripped));
            }
        }
        return blocks;
    }

    private static String serialize(Map<String, List<IrInstruction>> blocks) {
        var output = new StringBuilder();
        blocks.forEach((label, instructions) -> {
            output.append(label).append(":\n");
            for (IrInstruction instruction : instructions) {
                output.append("  ");
                if (instruction.result != null) output.append(instruction.result).append(" = ");
                output.append(instruction.rhs).append('\n');
            }
        });
        return output.toString().stripTrailing();
    }

    private static String renameArguments(String text, Map<String, String> replacements) {
        return ARGUMENT.matcher(text).replaceAll(match ->
                Matcher.quoteReplacement(replacements.getOrDefault(
                        match.group(), match.group())));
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

    private static int nextValueNumber(Map<String, List<IrInstruction>> blocks) {
        int next = 0;
        for (List<IrInstruction> instructions : blocks.values()) {
            for (IrInstruction instruction : instructions) {
                if (instruction.result != null) {
                    Matcher matcher = VALUE.matcher(instruction.result);
                    if (matcher.matches()) {
                        next = Math.max(next, Integer.parseInt(matcher.group(1)) + 1);
                    }
                }
            }
        }
        return next;
    }

    private record TailCall(String block, int instructionIndex, IrInstruction call) {}
}
