package impl;

import generated.Splc;
import generated.SplcBaseVisitor;
import org.antlr.v4.runtime.Token;

import java.math.BigInteger;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Deque;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.StringJoiner;

public class IRGenerator extends SplcBaseVisitor<Void> {
    private interface Type {
        String ir();
    }

    private static final Type INT = () -> "i32";

    private record ArrayType(String length, Type element) implements Type {
        public String ir() {
            return "[" + length + " x " + element.ir() + "]";
        }
    }

    private record StructType(String name) implements Type {
        public String ir() {
            return "%struct." + name;
        }
    }

    // Expression result -> Address or Value
    private sealed interface ExpressionResult permits Address, Value {}

    private record Address(Type type, String pointer) implements ExpressionResult {}

    private record Value(Type type, String operand) implements ExpressionResult {
        String typed() {
            return type.ir() + " " + operand;
        }
    }

    // 记录结构体的字段
    private record Field(int index, Type type) {}

    // 变量声明
    private record Declaration(String name, Type type) {}

    // 函数调用
    private record Signature(String symbol, Type result, List<Type> parameters) {}

    private static final class Scope {
        final Map<String, Address> variables = new LinkedHashMap<>();
        String savedStack;
    }

    private static final class FunctionState {
        final Deque<Scope> scopes = new ArrayDeque<>();
        final StringBuilder allocas = new StringBuilder();
        int nextTemp;
        int nextLabel;
        String currentBlock;
        boolean terminated;
    }

    private final StringBuilder ir = new StringBuilder();
    private final Map<String, Map<String, Field>> structs = new LinkedHashMap<>();
    private final Map<String, Address> globals = new LinkedHashMap<>();
    private final Map<String, Signature> functions = new LinkedHashMap<>();
    private FunctionState function;

    // Expression overrides publish one address or value through this field.
    private ExpressionResult expressionResult;

    protected void emit(String line) {
        ir.append(line).append('\n');
    }

    public String generate(Splc.ProgramContext tree) {
        ir.setLength(0);
        structs.clear();
        globals.clear();
        functions.clear();
        expressionResult = null;
        visit(tree);
        return ir.toString();
    }

    @Override
    public Void visitProgram(Splc.ProgramContext ctx) {
        functions.put("read", new Signature("@read", INT, List.of()));
        functions.put("write", new Signature("@write", INT, List.of(INT)));
        emit("declare i32 @read()");
        emit("declare i32 @write(i32)");
        emit("declare i32 @__spl_pow(i32, i32)");
        emit("declare ptr @llvm.stacksave.p0()");
        emit("declare void @llvm.stackrestore.p0(ptr)");
        emit("");

        for (var definition : ctx.globalDef()) {
            visit(definition);
        }
        return null;
    }

    @Override
    public Void visitStructDef(Splc.StructDefContext ctx) {
        String name = ctx.Identifier().getText();
        Map<String, Field> fields = new LinkedHashMap<>();
        StringJoiner layout = new StringJoiner(", ", "{ ", " }");
        for (var fieldNode : ctx.fieldDef()) {
            Declaration field = declaration(fieldNode.variableDecl());
            fields.put(field.name(), new Field(fields.size(), field.type()));
            layout.add(field.type().ir());
        }
        structs.put(name, fields);
        emit(new StructType(name).ir() + " = type " + layout);
        return null;
    }

    @Override
    public Void visitGlobalVarDef(Splc.GlobalVarDefContext ctx) {
        Declaration variable = declaration(ctx.variableDecl());
        String symbol = "@spl.global." + variable.name();
        globals.put(variable.name(), new Address(variable.type(), symbol));
        emit(symbol + " = global " + variable.type().ir() + " zeroinitializer");
        return null;
    }

    @Override
    public Void visitFunctionDef(Splc.FunctionDefContext ctx) {
        String name = ctx.Identifier().getText();
        List<Declaration> parameters = new ArrayList<>();
        if (ctx.parameterList() != null) {
            for (var parameter : ctx.parameterList().parameter()) {
                parameters.add(declaration(parameter.variableDecl()));
            }
        }
        String symbol = name.equals("main0") ? "@main0" : "@spl.fn." + name;
        Signature signature = new Signature(symbol, typeOf(ctx.type()),
                parameters.stream().map(Declaration::type).toList());
        functions.put(name, signature);

        StringJoiner header = new StringJoiner(", ");
        for (int i = 0; i < parameters.size(); i++) {
            Type type = parameters.get(i).type();
            String irType = type instanceof ArrayType ? "ptr" : type.ir();
            header.add(irType + " %arg" + i);
        }
        emit("");
        emit("define " + signature.result().ir() + " " + symbol + "(" + header + ") {");
        function = new FunctionState();
        try {
            begin("entry");
            int entryBodyStart = ir.length();
            bindParameters(parameters);
            visit(ctx.block());
            if (!function.terminated) {
                end("unreachable");
            }
            // Insert the slots that live for the entire call.
            ir.insert(entryBodyStart, function.allocas);
            emit("}");
        } finally {
            function = null;
        }
        return null;
    }

    private void bindParameters(List<Declaration> parameters) {
        Scope scope = new Scope();
        function.scopes.push(scope);
        for (int i = 0; i < parameters.size(); i++) {
            Declaration parameter = parameters.get(i);
            Type type = parameter.type();
            String incoming = "%arg" + i;
            Address slot = new Address(type, incoming);
            if (!(type instanceof ArrayType)) {
                slot = allocate(type);
                store(slot, new Value(type, incoming));
            }
            scope.variables.put(parameter.name(), slot);
        }
    }

    @Override
    public Void visitBlock(Splc.BlockContext ctx) {
        Scope scope = new Scope();
        function.scopes.push(scope);
        try {
            for (var statement : ctx.statement()) {
                if (function.terminated) {
                    break;
                }
                visit(statement);
            }
            if (scope.savedStack != null && !function.terminated) {
                emit("  call void @llvm.stackrestore.p0(ptr " + scope.savedStack + ")");
            }
        } finally {
            function.scopes.pop();
        }
        return null;
    }

    @Override
    public Void visitLocalVarDef(Splc.LocalVarDefContext ctx) {
        Declaration variable = declaration(ctx.variableDecl());
        Type type = variable.type();
        Scope scope = function.scopes.peek();
        Address slot;
        // The parameter and function body scopes already live for the entire call.
        if (function.scopes.size() > 2 && (type instanceof ArrayType || type instanceof StructType)) {
            if (scope.savedStack == null) {
                // A bare nested block can start in entry, where constant allocas are static.
                if (function.currentBlock.equals("entry")) {
                    String block = label("scope");
                    jump(block);
                    begin(block);
                }
                scope.savedStack = result("call ptr @llvm.stacksave.p0()");
            }
            slot = new Address(type, result("alloca " + type.ir()));
        } else {
            slot = allocate(type);
        }
        scope.variables.put(variable.name(), slot);
        if (ctx.expression() != null) {
            store(slot, value(ctx.expression()));
        }
        return null;
    }

    @Override
    public Void visitIfStatement(Splc.IfStatementContext ctx) {
        String bit = condition(ctx.expression());
        String thenLabel = label("if.then");
        String merge = label("if.end");
        boolean hasElse = ctx.ELSE() != null;
        String elseLabel = hasElse ? label("if.else") : merge;
        conditionalBranch(bit, thenLabel, elseLabel);

        begin(thenLabel);
        visit(ctx.block(0));
        boolean thenFallsThrough = !function.terminated;
        if (thenFallsThrough) {
            jump(merge);
        }

        if (hasElse) {
            begin(elseLabel);
            visit(ctx.block(1));
            boolean elseFallsThrough = !function.terminated;
            if (elseFallsThrough) {
                jump(merge);
            }
            if (!thenFallsThrough && !elseFallsThrough) {
                return null;
            }
        }
        begin(merge);
        return null;
    }

    @Override
    public Void visitWhileStatement(Splc.WhileStatementContext ctx) {
        String head = label("while.cond");
        String loop = label("while.body");
        String exit = label("while.end");
        jump(head);
        begin(head);
        conditionalBranch(condition(ctx.expression()), loop, exit);
        begin(loop);
        visit(ctx.block());
        if (!function.terminated) {
            jump(head);
        }
        begin(exit);
        return null;
    }

    @Override
    public Void visitReturnStatement(Splc.ReturnStatementContext ctx) {
        Value returned = value(ctx.expression());
        end("ret " + returned.typed());
        return null;
    }

    @Override
    public Void visitExpressionStatement(Splc.ExpressionStatementContext ctx) {
        evaluate(ctx.expression());
        return null;
    }

    @Override
    public Void visitIntLiteral(Splc.IntLiteralContext ctx) {
        int bits = new BigInteger(ctx.Number().getText()).intValue();
        expressionResult = new Value(INT, Integer.toString(bits));
        return null;
    }

    @Override
    public Void visitParenExpr(Splc.ParenExprContext ctx) {
        visit(ctx.expression());
        return null;
    }

    @Override
    public Void visitNameExpr(Splc.NameExprContext ctx) {
        expressionResult = lookup(ctx.Identifier().getText());
        return null;
    }

    @Override
    public Void visitSubscriptExpr(Splc.SubscriptExprContext ctx) {
        Address base = address(ctx.expression(0));
        ArrayType array = (ArrayType) base.type();
        Value index = value(ctx.expression(1));
        String pointer = result("getelementptr " + array.ir() + ", ptr "
                + base.pointer() + ", i32 0, " + index.typed());
        expressionResult = new Address(array.element(), pointer);
        return null;
    }

    @Override
    public Void visitFieldExpr(Splc.FieldExprContext ctx) {
        Address base = address(ctx.expression());
        StructType struct = (StructType) base.type();
        Field field = structs.get(struct.name()).get(ctx.Identifier().getText());
        String pointer = result("getelementptr " + struct.ir() + ", ptr "
                + base.pointer() + ", i32 0, i32 " + field.index());
        expressionResult = new Address(field.type(), pointer);
        return null;
    }

    @Override
    public Void visitAssignExpr(Splc.AssignExprContext ctx) {
        Address target = address(ctx.expression(0));
        Value assigned = value(ctx.expression(1));
        store(target, assigned);
        expressionResult = assigned;
        return null;
    }

    @Override
    public Void visitCallExpr(Splc.CallExprContext ctx) {
        Signature signature = functions.get(ctx.Identifier().getText());
        List<Splc.ExpressionContext> arguments = ctx.argumentList() == null
                ? List.of() : ctx.argumentList().expression();
        StringJoiner operands = new StringJoiner(", ");
        for (int i = 0; i < arguments.size(); i++) {
            var argument = arguments.get(i);
            Type parameter = signature.parameters().get(i);
            if (parameter instanceof ArrayType) {
                operands.add("ptr " + address(argument).pointer());
            } else {
                operands.add(value(argument).typed());
            }
        }
        String operand = result("call " + signature.result().ir() + " "
                + signature.symbol() + "(" + operands + ")");
        expressionResult = new Value(signature.result(), operand);
        return null;
    }

    @Override
    public Void visitPowerExpr(Splc.PowerExprContext ctx) {
        Value base = value(ctx.expression(0));
        Value exponent = value(ctx.expression(1));
        expressionResult = new Value(INT, result("call i32 @__spl_pow("
                + base.typed() + ", " + exponent.typed() + ")"));
        return null;
    }

    @Override
    public Void visitUnaryExpr(Splc.UnaryExprContext ctx) {
        Value operand = value(ctx.expression());
        expressionResult = switch (ctx.op.getType()) {
            case Splc.PLUS -> operand;
            case Splc.MINUS -> new Value(INT, result("sub i32 0, " + operand.operand()));
            case Splc.NOT -> asInt(result("icmp eq " + operand.typed() + ", 0"));
            default -> throw new IllegalStateException("Unknown unary operator: " + ctx.op.getText());
        };
        return null;
    }

    @Override
    public Void visitMulExpr(Splc.MulExprContext ctx) {
        expressionResult = emitBinary(ctx.op, ctx.expression(0), ctx.expression(1));
        return null;
    }

    @Override
    public Void visitAddExpr(Splc.AddExprContext ctx) {
        expressionResult = emitBinary(ctx.op, ctx.expression(0), ctx.expression(1));
        return null;
    }

    @Override
    public Void visitRelationExpr(Splc.RelationExprContext ctx) {
        expressionResult = emitBinary(ctx.op, ctx.expression(0), ctx.expression(1));
        return null;
    }

    @Override
    public Void visitEqualityExpr(Splc.EqualityExprContext ctx) {
        expressionResult = emitBinary(ctx.op, ctx.expression(0), ctx.expression(1));
        return null;
    }

    @Override
    public Void visitAndExpr(Splc.AndExprContext ctx) {
        expressionResult = emitShortCircuit(ctx.expression(0), ctx.expression(1), true);
        return null;
    }

    @Override
    public Void visitOrExpr(Splc.OrExprContext ctx) {
        expressionResult = emitShortCircuit(ctx.expression(0), ctx.expression(1), false);
        return null;
    }

    private ExpressionResult evaluate(Splc.ExpressionContext ctx) {
        expressionResult = null;
        visit(ctx);
        ExpressionResult evaluated = expressionResult;
        expressionResult = null;
        if (evaluated == null) {
            throw new IllegalStateException("Missing expression result: " + ctx.getText());
        }
        return evaluated;
    }

    private Value value(Splc.ExpressionContext ctx) {
        ExpressionResult evaluated = evaluate(ctx);
        return evaluated instanceof Address location ? load(location) : (Value) evaluated;
    }

    private Address address(Splc.ExpressionContext ctx) {
        ExpressionResult evaluated = evaluate(ctx);
        if (evaluated instanceof Address location) {
            return location;
        }
        // A field access such as make().x needs an address for the returned struct.
        Value aggregate = (Value) evaluated;
        Address slot = allocate(aggregate.type());
        store(slot, aggregate);
        return slot;
    }

    private Value emitBinary(Token operator, Splc.ExpressionContext lhs,
                             Splc.ExpressionContext rhs) {
        Value left = value(lhs);
        Value right = value(rhs);
        String instruction = switch (operator.getType()) {
            case Splc.PLUS -> "add";
            case Splc.MINUS -> "sub";
            case Splc.MUL -> "mul";
            case Splc.DIV -> "sdiv";
            case Splc.MOD -> "srem";
            case Splc.LT -> "icmp slt";
            case Splc.LE -> "icmp sle";
            case Splc.GT -> "icmp sgt";
            case Splc.GE -> "icmp sge";
            case Splc.EQ -> "icmp eq";
            case Splc.NEQ -> "icmp ne";
            default -> throw new IllegalStateException("Unknown operator: " + operator.getText());
        };
        String operand = result(instruction + " " + left.typed() + ", " + right.operand());
        return instruction.startsWith("icmp ") ? asInt(operand) : new Value(INT, operand);
    }

    private Value emitShortCircuit(Splc.ExpressionContext lhs, Splc.ExpressionContext rhs,
                                   boolean isAnd) {
        String left = condition(lhs);
        String leftExit = function.currentBlock;
        String evaluateRight = label("logic.rhs");
        String merge = label("logic.end");
        if (isAnd) {
            conditionalBranch(left, evaluateRight, merge);
        } else {
            conditionalBranch(left, merge, evaluateRight);
        }

        begin(evaluateRight);
        String right = condition(rhs);
        String rightExit = function.currentBlock;
        jump(merge);

        begin(merge);
        String skipped = isAnd ? "false" : "true";
        return asInt(result("phi i1 [ " + skipped + ", %" + leftExit
                + " ], [ " + right + ", %" + rightExit + " ]"));
    }

    private String condition(Splc.ExpressionContext ctx) {
        Value integer = value(ctx);
        return result("icmp ne " + integer.typed() + ", 0");
    }

    private Value asInt(String bit) {
        return new Value(INT, result("zext i1 " + bit + " to i32"));
    }

    private static Type typeOf(Splc.TypeContext ctx) {
        return ctx.INT() != null ? INT : new StructType(ctx.Identifier().getText());
    }

    private static Declaration declaration(Splc.VariableDeclContext ctx) {
        Type type = typeOf(ctx.type());
        var dimensions = ctx.arrayDimension();
        for (int i = dimensions.size() - 1; i >= 0; i--) {
            type = new ArrayType(dimensions.get(i).Number().getText(), type);
        }
        return new Declaration(ctx.Identifier().getText(), type);
    }

    private Address allocate(Type type) {
        String slot = temp();
        function.allocas.append("  ").append(slot).append(" = alloca ")
                .append(type.ir()).append('\n');
        return new Address(type, slot);
    }

    private Address lookup(String name) {
        for (var scope : function.scopes) {
            Address location = scope.variables.get(name);
            if (location != null) {
                return location;
            }
        }
        Address global = globals.get(name);
        if (global == null) {
            throw new IllegalStateException("Unknown variable: " + name);
        }
        return global;
    }

    private void store(Address location, Value value) {
        emit("  store " + value.typed() + ", ptr " + location.pointer());
    }

    private Value load(Address location) {
        String operand = result("load " + location.type().ir() + ", ptr " + location.pointer());
        return new Value(location.type(), operand);
    }

    private String temp() {
        return "%v" + function.nextTemp++;
    }

    private String label(String prefix) {
        return prefix + "." + function.nextLabel++;
    }

    private void begin(String label) {
        emit(label + ":");
        function.currentBlock = label;
        function.terminated = false;
    }

    private String result(String instruction) {
        String name = temp();
        emit("  " + name + " = " + instruction);
        return name;
    }

    private void end(String instruction) {
        emit("  " + instruction);
        function.terminated = true;
    }

    private void jump(String destination) {
        end("br label %" + destination);
    }

    private void conditionalBranch(String bit, String yes, String no) {
        end("br i1 " + bit + ", label %" + yes + ", label %" + no);
    }
}
