package impl;

import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * A typed instruction from the restricted LLVM form emitted by IRGenerator.
 *
 * <p>The raw right-hand side is retained so instructions outside the scalar
 * optimizer's current rewrite set still round-trip exactly. Instructions that
 * participate in CFG, SCCP, CSE, and DCE expose their opcode, type, operands,
 * and phi inputs structurally.</p>
 */
final class IrInstruction {
    private static final Pattern PHI_INPUT = Pattern.compile(
            "\\[ ((?:<[^>]+>)|[^ ,]+), %([^ ]+) \\]");
    private static final Pattern CALL = Pattern.compile("call (.+?) (@[^ (]+)\\((.*)\\)");
    private static final Pattern CAST = Pattern.compile(
            "(sext|zext|trunc) (.+?) ([^ ]+) to (.+)");
    private static final Pattern ICMP = Pattern.compile(
            "icmp (eq|ne|slt|sle|sgt|sge) (.+?) ([^,]+), (.+)");
    private static final Pattern EXTRACT_VALUE = Pattern.compile(
            "extractvalue (.+?) ([^,]+), ([0-9]+(?:, [0-9]+)*)");

    enum Opcode {
        ALLOCA, LOAD, STORE, GEP, EXTRACT_VALUE, INSERT_VALUE, PHI, BR, RET, UNREACHABLE,
        ADD, SUB, MUL, AND, ASHR, LSHR, SDIV, SREM, ICMP, SEXT, ZEXT, TRUNC,
        SELECT, CALL, OTHER;

        boolean pure() {
            return switch (this) {
                case GEP, EXTRACT_VALUE, INSERT_VALUE, PHI, ADD, SUB, MUL, AND, ASHR, LSHR,
                        SDIV, SREM, ICMP, SEXT, ZEXT, TRUNC, SELECT -> true;
                default -> false;
            };
        }

        boolean terminator() {
            return this == BR || this == RET || this == UNREACHABLE;
        }
    }

    record Type(String text) {
        boolean integer() {
            return text.equals("i1") || text.equals("i32") || text.equals("i64");
        }

        boolean pointer() {
            return text.equals("ptr");
        }
    }

    record Operand(Type type, String value) {}

    record PhiInput(Operand value, String predecessor) {}

    final String result;
    final Opcode opcode;
    final Type type;
    final String predicate;
    final List<Operand> operands;
    final List<PhiInput> phiInputs;
    final List<String> successors;
    final String rhs;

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

    static IrInstruction parse(String line) {
        String stripped = line.strip();
        String[] definition = stripped.split(" = ", 2);
        String result = definition.length == 2 ? definition[0] : null;
        String rhs = definition.length == 2 ? definition[1] : stripped;
        return parse(result, rhs);
    }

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

    private static IrInstruction parseLoad(String result, String rhs) {
        String body = rhs.substring(5);
        String[] parts = body.split(", ptr ", 2);
        String type = parts[0].strip();
        String pointer = parts[1].strip();
        int alignment = pointer.indexOf(", align ");
        if (alignment >= 0) pointer = pointer.substring(0, alignment);
        return new IrInstruction(result, Opcode.LOAD, new Type(type), null,
                List.of(new Operand(new Type("ptr"), pointer)),
                List.of(), List.of(), rhs);
    }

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

    private static IrInstruction parseInsertValue(String result, String rhs) {
        List<String> parts = splitTopLevel(rhs.substring("insertvalue ".length()), ',');
        String aggregate = parts.get(0).strip();
        int aggregateSplit = aggregate.indexOf(' ');
        String aggregateType = aggregate.substring(0, aggregateSplit);
        var operands = new ArrayList<Operand>();
        operands.add(new Operand(new Type(aggregateType), aggregate.substring(aggregateSplit + 1)));
        String value = parts.get(1).strip();
        int valueSplit = value.lastIndexOf(' ');
        operands.add(new Operand(new Type(value.substring(0, valueSplit)),
                value.substring(valueSplit + 1)));
        return new IrInstruction(result, Opcode.INSERT_VALUE, new Type(aggregateType), null,
                operands, List.of(), List.of(), rhs);
    }


    private static IrInstruction parseBinary(String result, Opcode opcode, String rhs) {
        String body = rhs.substring(rhs.indexOf(' ') + 1);
        int typeEnd = body.startsWith("<") ? body.indexOf("> ") + 1 : body.indexOf(' ');
        String type = body.substring(0, typeEnd);
        String[] values = body.substring(typeEnd + 1).split(", ", 2);
        return new IrInstruction(result, opcode, new Type(type), null,
                List.of(new Operand(new Type(type), values[0]),
                        new Operand(new Type(type), values[1])),
                List.of(), List.of(), rhs);
    }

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

    String callee() {
        Matcher matcher = CALL.matcher(rhs);
        if (!matcher.matches()) throw new IllegalStateException(rhs);
        return matcher.group(2);
    }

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

    boolean pure() {
        return opcode.pure();
    }

    boolean terminator() {
        return opcode.terminator();
    }

    String cseKey() {
        if (!pure() || opcode == Opcode.PHI) return null;
        var operandKeys = operands.stream()
                .map(operand -> operand.type().text() + " " + operand.value())
                .collect(java.util.stream.Collectors.toCollection(ArrayList::new));
        if (opcode == Opcode.ADD || opcode == Opcode.MUL || opcode == Opcode.AND) {
            operandKeys.sort(Comparator.naturalOrder());
        } else if (opcode == Opcode.ICMP
                && (predicate.equals("eq") || predicate.equals("ne"))) {
            operandKeys.sort(Comparator.naturalOrder());
        }
        return opcode + "|" + type.text() + "|" + predicate + "|"
                + String.join("|", operandKeys);
    }

    IrInstruction withRhs(String rewrittenRhs) {
        return parse(result, rewrittenRhs);
    }

    IrInstruction withPhiInputs(List<PhiInput> rewrittenInputs) {
        String prefix = "phi " + type.text() + " ";
        String inputs = rewrittenInputs.stream()
                .map(input -> "[ " + input.value().value() + ", %"
                        + input.predecessor() + " ]")
                .collect(java.util.stream.Collectors.joining(", "));
        return parse(result, prefix + inputs);
    }
}
