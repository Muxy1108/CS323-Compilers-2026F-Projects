package impl;

import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * 将 IRGenerator 生成的 LLVM IR 子集表示为带类型的指令。
 *
 * <p>保留指令右侧文本用于回写，并将操作码、类型、操作数、跳转目标和 phi 输入
 * 结构化，供控制流分析、条件常量传播、公共子表达式消除和死代码消除使用。</p>
 */
final class IrInstruction {
    // 匹配本项目发出的 phi 输入、直接调用、类型转换、比较和聚合值读取格式。
    private static final Pattern PHI_INPUT = Pattern.compile("\\[ ([^ ,]+), %([^ ]+) \\]");
    private static final Pattern CALL = Pattern.compile("call (.+?) (@[^ (]+)\\((.*)\\)");
    private static final Pattern CAST = Pattern.compile(
            "(sext|zext|trunc) (.+?) ([^ ]+) to (.+)");
    private static final Pattern ICMP = Pattern.compile(
            "icmp (eq|ne|slt|sle|sgt|sge) (.+?) ([^,]+), (.+)");
    private static final Pattern EXTRACT_VALUE = Pattern.compile(
            "extractvalue (.+?) ([^,]+), ([^ ]+)");

    /** 优化器识别的操作码。OTHER 保存未识别的指令。 */
    enum Opcode {
        ALLOCA, LOAD, STORE, GEP, EXTRACT_VALUE, INSERT_VALUE, PHI, BR, RET, UNREACHABLE,
        ADD, SUB, MUL, AND, ASHR, LSHR, SDIV, SREM, ICMP, SEXT, ZEXT, TRUNC,
        SELECT, CALL, OTHER;

        /** 判断能否作为纯定义分析。内存访问、函数调用和未知指令按保守策略处理。 */
        boolean pure() {
            return switch (this) {
                case GEP, EXTRACT_VALUE, INSERT_VALUE, PHI, ADD, SUB, MUL, AND, ASHR, LSHR,
                        SDIV, SREM, ICMP, SEXT, ZEXT, TRUNC, SELECT -> true;
                default -> false;
            };
        }

        /** 判断是否为结束当前基本块的指令。 */
        boolean terminator() {
            return this == BR || this == RET || this == UNREACHABLE;
        }
    }

    /** 保留 LLVM IR 的类型拼写，便于比较和输出。 */
    record Type(String text) {
        /** 判断是否为本项目生成的整数类型之一。 */
        boolean integer() {
            return text.equals("i1") || text.equals("i32") || text.equals("i64");
        }

        /** 判断是否为不透明指针类型。 */
        boolean pointer() {
            return text.equals("ptr");
        }
    }

    /** 一个带类型的常量、局部值或全局符号。 */
    record Operand(Type type, String value) {}

    /** phi 在指定前驱边上取得的输入值。 */
    record PhiInput(Operand value, String predecessor) {}

    final String result; // 指令定义的 SSA 名。无结果时为 null。
    final Opcode opcode;
    final Type type; // 指令记录的类型，例如 icmp 的比较操作数类型。
    final String predicate; // icmp 的比较谓词。其他指令通常为 null。
    final List<Operand> operands; // 普通操作数按指令语义顺序保存。
    final List<PhiInput> phiInputs;
    final List<String> successors; // 条件分支依次保存真分支和假分支的标签。
    final String rhs; // 去掉 SSA 结果名后的指令文本，用于回写和重新解析。

    /** 创建不可变指令对象，避免解析时的临时列表被后续修改。 */
    private IrInstruction(String result, Opcode opcode, Type type, String predicate,
                           List<Operand> operands, List<PhiInput> phiInputs,
                           List<String> successors, String rhs) {
        this.result = result;
        this.opcode = opcode;
        this.type = type;
        this.predicate = predicate;
        this.operands = List.copyOf(operands);
        this.phiInputs = List.copyOf(phiInputs);
        this.successors = List.copyOf(successors);
        this.rhs = rhs;
    }

    /** 分离可选的结果名和指令右侧，再按操作码解析。 */
    static IrInstruction parse(String line) {
        String stripped = line.strip();
        String[] definition = stripped.split(" = ", 2);
        String result = definition.length == 2 ? definition[0] : null;
        String rhs = definition.length == 2 ? definition[1] : stripped;
        return parse(result, rhs);
    }

    /** 根据操作码选择解析方式，未知指令保留为文本。 */
    private static IrInstruction parse(String result, String rhs) {
        String opcodeText = rhs.split(" ", 2)[0];
        Opcode opcode = switch (opcodeText) {
            case "alloca" -> Opcode.ALLOCA;
            case "load" -> Opcode.LOAD;
            case "store" -> Opcode.STORE;
            case "getelementptr" -> Opcode.GEP;
            case "extractvalue" -> Opcode.EXTRACT_VALUE;
            case "insertvalue" -> Opcode.INSERT_VALUE;
            case "phi" -> Opcode.PHI;
            case "br" -> Opcode.BR;
            case "ret" -> Opcode.RET;
            case "unreachable" -> Opcode.UNREACHABLE;
            case "add" -> Opcode.ADD;
            case "sub" -> Opcode.SUB;
            case "mul" -> Opcode.MUL;
            case "and" -> Opcode.AND;
            case "ashr" -> Opcode.ASHR;
            case "lshr" -> Opcode.LSHR;
            case "sdiv" -> Opcode.SDIV;
            case "srem" -> Opcode.SREM;
            case "icmp" -> Opcode.ICMP;
            case "sext" -> Opcode.SEXT;
            case "zext" -> Opcode.ZEXT;
            case "trunc" -> Opcode.TRUNC;
            case "select" -> Opcode.SELECT;
            case "call" -> Opcode.CALL;
            default -> Opcode.OTHER;
        };

        return switch (opcode) {
            case PHI -> parsePhi(result, rhs);
            case BR -> parseBranch(rhs);
            case RET -> parseReturn(rhs);
            case UNREACHABLE -> new IrInstruction(result, opcode, new Type("void"),
                    null, List.of(), List.of(), List.of(), rhs);
            case ALLOCA -> new IrInstruction(result, opcode, new Type(rhs.substring(7)),
                    null, List.of(), List.of(), List.of(), rhs);
            case LOAD -> parseLoad(result, rhs);
            case STORE -> parseStore(rhs);
            case GEP -> parseGetElementPtr(result, rhs);
            case EXTRACT_VALUE -> parseExtractValue(result, rhs);
            case INSERT_VALUE -> parseInsertValue(result, rhs);
            case ADD, SUB, MUL, AND, ASHR, LSHR, SDIV, SREM -> parseBinary(result, opcode, rhs);
            case ICMP -> parseIcmp(result, rhs);
            case SEXT, ZEXT, TRUNC -> parseCast(result, opcode, rhs);
            case SELECT -> parseSelect(result, rhs);
            case CALL -> parseCall(result, rhs);
            case OTHER -> new IrInstruction(result, opcode, new Type("unknown"),
                    null, List.of(), List.of(), List.of(), rhs);
        };
    }

    /** 提取每个前驱基本块及其对应的输入值。 */
    private static IrInstruction parsePhi(String result, String rhs) {
        int inputsStart = rhs.indexOf('[');
        String type = rhs.substring(4, inputsStart).strip();
        Matcher matcher = PHI_INPUT.matcher(rhs);
        var inputs = new ArrayList<PhiInput>();
        while (matcher.find()) {
            inputs.add(new PhiInput(new Operand(new Type(type), matcher.group(1)), matcher.group(2)));
        }
        return new IrInstruction(result, Opcode.PHI, new Type(type), null,
                List.of(), inputs, List.of(), rhs);
    }

    /** 提取分支的后继块和可选条件，供控制流和可达性分析使用。 */
    private static IrInstruction parseBranch(String rhs) {
        String body = rhs.substring(3);
        var operands = new ArrayList<Operand>();
        var successors = new ArrayList<String>();
        if (body.startsWith("label ")) {
            successors.add(body.substring("label %".length()));
        } else {
            String[] parts = body.split(", ");
            String conditionType = parts[0].substring(0, parts[0].indexOf(' '));
            String condition = parts[0].substring(parts[0].indexOf(' ') + 1);
            operands.add(new Operand(new Type(conditionType), condition));
            successors.add(parts[1].substring("label %".length()));
            successors.add(parts[2].substring("label %".length()));
        }
        return new IrInstruction(null, Opcode.BR, new Type("void"), null,
                operands, List.of(), successors, rhs);
    }

    /** 解析函数退出指令及其可选返回值，供依赖追踪使用。 */
    private static IrInstruction parseReturn(String rhs) {
        String body = rhs.substring(4);
        if (body.equals("void")) {
            return new IrInstruction(null, Opcode.RET, new Type("void"), null,
                    List.of(), List.of(), List.of(), rhs);
        }
        int space = body.indexOf(' ');
        return new IrInstruction(null, Opcode.RET, new Type(body.substring(0, space)), null,
                List.of(new Operand(new Type(body.substring(0, space)), body.substring(space + 1))),
                List.of(), List.of(), rhs);
    }

    /** 保存加载的数据类型和源指针，供内存相关分析使用。 */
    private static IrInstruction parseLoad(String result, String rhs) {
        String body = rhs.substring(5);
        String[] parts = body.split(", ptr ", 2);
        String type = parts[0].strip();
        return new IrInstruction(result, Opcode.LOAD, new Type(type), null,
                List.of(new Operand(new Type("ptr"), parts[1].strip())),
                List.of(), List.of(), rhs);
    }

    /** 分别保存写入值和目的指针，供优化器判断可能的内存影响。 */
    private static IrInstruction parseStore(String rhs) {
        String body = rhs.substring(6);
        int comma = body.indexOf(", ptr ");
        String typedValue = body.substring(0, comma).strip();
        int split = typedValue.lastIndexOf(' ');
        String type = typedValue.substring(0, split);
        String value = typedValue.substring(split + 1);
        String pointer = body.substring(comma + ", ptr ".length()).strip();
        return new IrInstruction(null, Opcode.STORE, new Type(type), null,
                List.of(new Operand(new Type(type), value), new Operand(new Type("ptr"), pointer)),
                List.of(), List.of(), rhs);
    }

    /** 提取 GEP 的基类型、基指针和索引，供地址分析和循环优化使用。 */
    private static IrInstruction parseGetElementPtr(String result, String rhs) {
        List<String> parts = splitTopLevel(rhs.substring("getelementptr ".length()), ',');
        String type = parts.get(0).strip();
        var operands = new ArrayList<Operand>();
        for (int i = 1; i < parts.size(); i++) {
            String part = parts.get(i).strip();
            int space = part.indexOf(' ');
            operands.add(new Operand(new Type(part.substring(0, space)), part.substring(space + 1)));
        }
        return new IrInstruction(result, Opcode.GEP, new Type(type), null,
                operands, List.of(), List.of(), rhs);
    }

    /** 提取聚合值和索引文本，供结构体提升后的指令分析使用。 */
    private static IrInstruction parseExtractValue(String result, String rhs) {
        Matcher matcher = EXTRACT_VALUE.matcher(rhs);
        if (!matcher.matches()) {
            return new IrInstruction(result, Opcode.OTHER, new Type("unknown"), null,
                    List.of(), List.of(), List.of(), rhs);
        }
        return new IrInstruction(result, Opcode.EXTRACT_VALUE, new Type(matcher.group(1)), null,
                List.of(new Operand(new Type(matcher.group(1)), matcher.group(2)),
                        new Operand(new Type("i32"), matcher.group(3))),
                List.of(), List.of(), rhs);
    }

    /** 提取原聚合值和待写入值。字段索引仍保存在指令右侧文本中。 */
    private static IrInstruction parseInsertValue(String result, String rhs) {
        List<String> parts = splitTopLevel(rhs.substring("insertvalue ".length()), ',');
        String aggregate = parts.get(0).strip();
        int aggregateSplit = aggregate.indexOf(' ');
        String aggregateType = aggregate.substring(0, aggregateSplit);
        var operands = new ArrayList<Operand>();
        operands.add(new Operand(new Type(aggregateType), aggregate.substring(aggregateSplit + 1)));
        String value = parts.get(1).strip();
        int valueSplit = value.indexOf(' ');
        operands.add(new Operand(new Type(value.substring(0, valueSplit)),
                value.substring(valueSplit + 1)));
        return new IrInstruction(result, Opcode.INSERT_VALUE, new Type(aggregateType), null,
                operands, List.of(), List.of(), rhs);
    }


    /** 解析使用同一类型的两个算术或位运算操作数。 */
    private static IrInstruction parseBinary(String result, Opcode opcode, String rhs) {
        String body = rhs.substring(rhs.indexOf(' ') + 1);
        int typeEnd = body.indexOf(' ');
        String type = body.substring(0, typeEnd);
        String[] values = body.substring(typeEnd + 1).split(", ", 2);
        return new IrInstruction(result, opcode, new Type(type), null,
                List.of(new Operand(new Type(type), values[0]),
                        new Operand(new Type(type), values[1])),
                List.of(), List.of(), rhs);
    }

    /** 解析比较谓词和两个同类型操作数，供常量求值和表达式判等使用。 */
    private static IrInstruction parseIcmp(String result, String rhs) {
        Matcher matcher = ICMP.matcher(rhs);
        if (!matcher.matches()) {
            return new IrInstruction(result, Opcode.OTHER, new Type("unknown"), null,
                    List.of(), List.of(), List.of(), rhs);
        }
        Type type = new Type(matcher.group(2));
        return new IrInstruction(result, Opcode.ICMP, type, matcher.group(1),
                List.of(new Operand(type, matcher.group(3)),
                        new Operand(type, matcher.group(4))),
                List.of(), List.of(), rhs);
    }

    /** 提取类型转换的源操作数，目标类型保留在右侧文本中。 */
    private static IrInstruction parseCast(String result, Opcode opcode, String rhs) {
        Matcher matcher = CAST.matcher(rhs);
        if (!matcher.matches()) {
            return new IrInstruction(result, Opcode.OTHER, new Type("unknown"), null,
                    List.of(), List.of(), List.of(), rhs);
        }
        return new IrInstruction(result, opcode, new Type(matcher.group(2)), null,
                List.of(new Operand(new Type(matcher.group(2)), matcher.group(3))),
                List.of(), List.of(), rhs);
    }

    /** 按条件、真值、假值的顺序保存操作数，结果类型从真值操作数取得。 */
    private static IrInstruction parseSelect(String result, String rhs) {
        List<String> parts = splitTopLevel(rhs.substring("select ".length()), ',');
        var operands = new ArrayList<Operand>();
        Type resultType = null;
        for (int i = 0; i < parts.size(); i++) {
            String part = parts.get(i).strip();
            int space = part.indexOf(' ');
            Type type = new Type(part.substring(0, space));
            operands.add(new Operand(type, part.substring(space + 1)));
            if (i == 1) resultType = type;
        }
        return new IrInstruction(result, Opcode.SELECT,
                resultType == null ? new Type("unknown") : resultType,
                null, operands, List.of(), List.of(), rhs);
    }

    /** 提取调用的返回类型和实参列表，被调符号保留在右侧文本中。 */
    private static IrInstruction parseCall(String result, String rhs) {
        Matcher matcher = CALL.matcher(rhs);
        if (!matcher.matches()) {
            return new IrInstruction(result, Opcode.OTHER, new Type("unknown"), null,
                    List.of(), List.of(), List.of(), rhs);
        }
        String resultType = matcher.group(1).strip();
        var operands = parseTypedOperands(matcher.group(3));
        return new IrInstruction(result, Opcode.CALL, new Type(resultType), null,
                operands, List.of(), List.of(), rhs);
    }

    /** 将带类型的实参列表转换为操作数，无法分离类型时保留原值。 */
    private static List<Operand> parseTypedOperands(String text) {
        if (text.isBlank()) return List.of();
        var result = new ArrayList<Operand>();
        for (String part : splitTopLevel(text, ',')) {
            String value = part.strip();
            int space = value.indexOf(' ');
            if (space < 0) {
                result.add(new Operand(new Type("unknown"), value));
            } else {
                result.add(new Operand(new Type(value.substring(0, space)), value.substring(space + 1)));
            }
        }
        return result;
    }

    /** 跟踪括号嵌套层数，只在最外层遇到分隔符时切分。 */
    private static List<String> splitTopLevel(String text, char separator) {
        var result = new ArrayList<String>();
        int depth = 0;
        int start = 0;
        for (int i = 0; i < text.length(); i++) {
            char c = text.charAt(i);
            if (c == '[' || c == '{' || c == '(') depth++;
            else if (c == ']' || c == '}' || c == ')') depth--;
            if (c == separator && depth == 0) {
                result.add(text.substring(start, i));
                start = i + 1;
            }
        }
        result.add(text.substring(start));
        return result;
    }

    /** 查询当前操作码是否被优化器视为纯指令。 */
    boolean pure() {
        return opcode.pure();
    }

    /** 查询当前指令是否结束基本块。 */
    boolean terminator() {
        return opcode.terminator();
    }

    /** 为可参与公共子表达式消除的指令生成比较键。 */
    String cseKey() {
        if (!pure() || opcode == Opcode.PHI) return null;
        var operandKeys = operands.stream()
                .map(operand -> operand.type().text() + " " + operand.value())
                .collect(java.util.stream.Collectors.toCollection(ArrayList::new));
        // 对支持交换操作数的指令排序，使 a + b 与 b + a 等表达式得到同一个键。
        if (opcode == Opcode.ADD || opcode == Opcode.MUL || opcode == Opcode.AND) {
            operandKeys.sort(Comparator.naturalOrder());
        } else if (opcode == Opcode.ICMP
                && (predicate.equals("eq") || predicate.equals("ne"))) {
            operandKeys.sort(Comparator.naturalOrder());
        }
        return opcode + "|" + type.text() + "|" + predicate + "|"
                + String.join("|", operandKeys);
    }

    /** 保留结果名，重新解析右侧文本，使结构化字段与改写结果一致。 */
    IrInstruction withRhs(String rewrittenRhs) {
        return parse(result, rewrittenRhs);
    }

    /** 根据新的前驱和值重建 phi，供控制流改写后更新输入。 */
    IrInstruction withPhiInputs(List<PhiInput> rewrittenInputs) {
        String prefix = "phi " + type.text() + " ";
        String inputs = rewrittenInputs.stream()
                .map(input -> "[ " + input.value().value() + ", %"
                        + input.predecessor() + " ]")
                .collect(java.util.stream.Collectors.joining(", "));
        return parse(result, prefix + inputs);
    }
}
