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
    private static final Type BOOL = () -> "i1";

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
        static Value integer(int n) {
            return new Value(INT, Integer.toString(n));
        }

        Integer constant() {
            // Integer operands are signed decimal literals or named SSA values.
            return type == INT && !operand.startsWith("%") ? Integer.valueOf(operand) : null;
        }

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
        final FunctionIR body = new FunctionIR();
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
        return MemoryOptimizer.optimize(FunctionInliner.optimize(ir.toString()));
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
            bindParameters(parameters);
            visit(ctx.block());
            if (!function.terminated) {
                end("unreachable");
            }
            var body = new StringBuilder();
            function.body.writeTo(body);
            ir.append(ScalarOptimizer.optimize(body.toString()));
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
                function.body.instruction("call void @llvm.stackrestore.p0(ptr " + scope.savedStack + ")");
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
        String thenLabel = label("if.then");
        String merge = label("if.end");
        boolean hasElse = ctx.ELSE() != null;
        String elseLabel = hasElse ? label("if.else") : merge;
        branchOn(ctx.expression(), thenLabel, elseLabel);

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

    private static boolean simpleOperand(Splc.ExpressionContext ctx) {
        while (ctx instanceof Splc.ParenExprContext paren) {
            ctx = paren.expression();
        }
        return ctx instanceof Splc.NameExprContext || ctx instanceof Splc.IntLiteralContext;
    }

    @Override
    public Void visitWhileStatement(Splc.WhileStatementContext ctx) {
        String loop = label("while.body");
        String exit = label("while.end");
        // Keep the loop-carried values and their uses in one block at Clang -O0.
        // Duplicate only small tests, with one evaluation per condition check.
        var test = ctx.expression();
        while (test instanceof Splc.ParenExprContext paren) {
            test = paren.expression();
        }
        boolean rotate = (test instanceof Splc.RelationExprContext relation
                && simpleOperand(relation.expression(0)) && simpleOperand(relation.expression(1)))
                || (test instanceof Splc.EqualityExprContext equality
                && simpleOperand(equality.expression(0)) && simpleOperand(equality.expression(1)));
        String head = rotate ? null : label("while.cond");
        if (!rotate) {
            jump(head);
            begin(head);
        }
        branchOn(test, loop, exit);
        begin(loop);
        visit(ctx.block());
        if (!function.terminated) {
            if (rotate) {
                branchOn(test, loop, exit);
            } else {
                jump(head);
            }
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
        expressionResult = Value.integer(bits);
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
        ExpressionResult evaluated = evaluate(ctx.expression());
        StructType struct = (StructType) (evaluated instanceof Address address
                ? address.type() : ((Value) evaluated).type());
        Field field = structs.get(struct.name()).get(ctx.Identifier().getText());
        if (evaluated instanceof Address base) {
            String pointer = result("getelementptr " + struct.ir() + ", ptr "
                    + base.pointer() + ", i32 0, i32 " + field.index());
            expressionResult = new Address(field.type(), pointer);
        } else {
            Value aggregate = (Value) evaluated;
            String value = result("extractvalue " + struct.ir() + " "
                    + aggregate.operand() + ", " + field.index());
            expressionResult = new Value(field.type(), value);
        }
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
        Integer power = exponent.constant();
        // Limit code growth for variable bases. Constant products emit no instructions.
        if (power == null || (base.constant() == null && !expandPower(power))) {
            expressionResult = new Value(INT, result("call i32 @__spl_pow("
                    + base.typed() + ", " + exponent.typed() + ")"));
        } else if (power < 0) {
            expressionResult = Value.integer(0);
        } else {
            expressionResult = emitPower(base, power);
        }
        return null;
    }

    private static boolean expandPower(int power) {
        if (!Boolean.parseBoolean(System.getProperty("p6.v5.power-budget", "true"))) {
            return power <= 16;
        }
        if (power <= 1) return true;
        int multiplies = 31 - Integer.numberOfLeadingZeros(power) + Integer.bitCount(power) - 1;
        boolean expand = multiplies <= 7;
        if (Boolean.getBoolean("p6.v5.stats")) {
            boolean changed = expand && power > 16;
            System.err.printf("p6.v5 E-power applied=%d legality=0 cost=%d%n",
                    changed ? 1 : 0, expand ? 0 : 1);
        }
        return expand;
    }

    private Value emitPower(Value base, int power) {
        if (power == 0) {
            return Value.integer(1);
        }
        if (power == 1) {
            return base;
        }
        Value half = emitPower(base, power / 2);
        Value square = multiply(half, half);
        return (power & 1) == 0 ? square : multiply(square, base);
    }

    private Value multiply(Value left, Value right) {
        Integer a = left.constant();
        Integer b = right.constant();
        if (a != null && b != null) {
            return Value.integer(a * b);
        }
        if (a != null && (a == 0 || a == 1)) {
            return a == 0 ? left : right;
        }
        if (b != null && (b == 0 || b == 1)) {
            return b == 0 ? right : left;
        }
        return new Value(INT, result("mul " + left.typed() + ", " + right.operand()));
    }

    @Override
    public Void visitUnaryExpr(Splc.UnaryExprContext ctx) {
        expressionResult = switch (ctx.op.getType()) {
            case Splc.PLUS -> readValue(ctx.expression());
            case Splc.MINUS -> {
                Value operand = value(ctx.expression());
                Integer constant = operand.constant();
                yield constant == null ? new Value(INT, result("sub i32 0, " + operand.operand()))
                        : Value.integer(-constant);
            }
            case Splc.NOT -> {
                Value operand = readValue(ctx.expression());
                Integer constant = operand.constant();
                yield constant == null ? new Value(BOOL, result("icmp eq " + operand.typed() + ", 0"))
                        : Value.integer(constant == 0 ? 1 : 0);
            }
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
        Value evaluated = readValue(ctx);
        if (evaluated.type() == BOOL) {
            return new Value(INT, result("zext " + evaluated.typed() + " to i32"));
        }
        return evaluated;
    }

    private Value readValue(Splc.ExpressionContext ctx) {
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
        int op = operator.getType();
        // Evaluate both operands before simplifying so calls and assignments still run.
        if (op == Splc.MUL) {
            return multiply(left, right);
        }
        Integer a = left.constant();
        Integer b = right.constant();
        if (a != null && b != null) {
            Value folded = foldBinary(op, a, b);
            if (folded != null) {
                return folded;
            }
        } else if ((op == Splc.DIV || op == Splc.MOD) && b != null && b != 0) {
            return emitConstantDivision(left, b, op == Splc.MOD);
        }
        if ((op == Splc.PLUS || op == Splc.MINUS) && b != null && b == 0) {
            return left;
        }
        if (op == Splc.PLUS && a != null && a == 0) {
            return right;
        }
        String instruction = switch (op) {
            case Splc.PLUS -> "add";
            case Splc.MINUS -> "sub";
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
        return new Value(instruction.startsWith("icmp ") ? BOOL : INT, operand);
    }

    private static Value foldBinary(int op, int left, int right) {
        if ((op == Splc.DIV || op == Splc.MOD)
                && (right == 0 || (left == Integer.MIN_VALUE && right == -1))) {
            return null;
        }
        return Value.integer(switch (op) {
            case Splc.PLUS -> left + right;
            case Splc.MINUS -> left - right;
            case Splc.DIV -> left / right;
            case Splc.MOD -> left % right;
            case Splc.LT -> left < right ? 1 : 0;
            case Splc.LE -> left <= right ? 1 : 0;
            case Splc.GT -> left > right ? 1 : 0;
            case Splc.GE -> left >= right ? 1 : 0;
            case Splc.EQ -> left == right ? 1 : 0;
            case Splc.NEQ -> left != right ? 1 : 0;
            default -> throw new IllegalArgumentException("Unexpected binary operator " + op);
        });
    }

    private Value emitConstantDivision(Value left, int divisor, boolean remainder) {
        String x = left.operand();
        if (divisor == 1 || divisor == -1) {
            if (remainder) {
                return Value.integer(0);
            }
            return divisor == 1 ? left : new Value(INT, result("sub i32 0, " + x));
        }
        if (divisor == Integer.MIN_VALUE) {
            String equal = result("icmp eq i32 " + x + ", " + divisor);
            return new Value(INT, remainder
                    ? result("select i1 " + equal + ", i32 0, i32 " + x)
                    : result("zext i1 " + equal + " to i32"));
        }

        int magnitude = Math.abs(divisor);
        String quotient;
        if ((magnitude & (magnitude - 1)) == 0) {
            int shift = Integer.numberOfTrailingZeros(magnitude);
            // Bias negative dividends so arithmetic shift rounds toward zero.
            String bias;
            if (shift == 1) {
                bias = result("lshr i32 " + x + ", 31");
            } else {
                String sign = result("ashr i32 " + x + ", 31");
                bias = result("and i32 " + sign + ", " + (magnitude - 1));
            }
            String biased = result("add i32 " + x + ", " + bias);
            if (remainder) {
                String multiple = result("and i32 " + biased + ", " + -magnitude);
                return new Value(INT, result("sub i32 " + x + ", " + multiple));
            }
            quotient = result("ashr i32 " + biased + ", " + shift);
        } else {
            quotient = emitMagicQuotient(x, magnitude);
            if (remainder) {
                String multiple = result("mul i32 " + quotient + ", " + magnitude);
                return new Value(INT, result("sub i32 " + x + ", " + multiple));
            }
        }
        return new Value(INT, divisor < 0 ? result("sub i32 0, " + quotient) : quotient);
    }

    private String emitMagicQuotient(String dividend, int divisor) {
        int mask = divisor - 1;
        // Round the reciprocal up and keep its error at |dividend| <= 2^31 below 1/divisor.
        int shift = 31;
        long scale = 1L << shift;
        long multiplier = (scale + mask) / divisor;
        while (multiplier * divisor - scale >= (scale >>> 31)) {
            scale <<= 1;
            shift++;
            multiplier = (scale + mask) / divisor;
        }

        String wide = result("sext i32 " + dividend + " to i64");
        String product = result("mul i64 " + wide + ", " + multiplier);
        String shifted = result("ashr i64 " + product + ", " + shift);
        String rounded = result("trunc i64 " + shifted + " to i32");
        // For a negative dividend the upward reciprocal and floor give one less than truncation.
        String sign = result("ashr i32 " + dividend + ", 31");
        return result("sub i32 " + rounded + ", " + sign);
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
        return new Value(BOOL, result("phi i1 [ " + skipped + ", %" + leftExit
                + " ], [ " + right + ", %" + rightExit + " ]"));
    }

    private String condition(Splc.ExpressionContext ctx) {
        Value evaluated = readValue(ctx);
        if (evaluated.type() == BOOL) {
            return evaluated.operand();
        }
        Integer constant = evaluated.constant();
        return constant == null ? result("icmp ne " + evaluated.typed() + ", 0")
                : Boolean.toString(constant != 0);
    }

    private void branchOn(Splc.ExpressionContext ctx, String yes, String no) {
        if (ctx instanceof Splc.ParenExprContext paren) {
            branchOn(paren.expression(), yes, no);
        } else if (ctx instanceof Splc.AndExprContext and) {
            String rhs = label("logic.rhs");
            branchOn(and.expression(0), rhs, no);
            begin(rhs);
            branchOn(and.expression(1), yes, no);
        } else if (ctx instanceof Splc.OrExprContext or) {
            String rhs = label("logic.rhs");
            branchOn(or.expression(0), yes, rhs);
            begin(rhs);
            branchOn(or.expression(1), yes, no);
        } else if (ctx instanceof Splc.UnaryExprContext unary && unary.op.getType() == Splc.PLUS) {
            branchOn(unary.expression(), yes, no);
        } else if (ctx instanceof Splc.UnaryExprContext unary && unary.op.getType() == Splc.NOT) {
            branchOn(unary.expression(), no, yes);
        } else {
            conditionalBranch(condition(ctx), yes, no);
        }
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
        function.body.allocate(slot, type.ir());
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
        function.body.store(location.pointer(), value.operand(), "store " + value.typed() + ", ptr " + location.pointer());
    }

    private Value load(Address location) {
        String operand = temp();
        function.body.load(location.pointer(), operand,
                operand + " = load " + location.type().ir() + ", ptr " + location.pointer());
        return new Value(location.type(), operand);
    }

    private String temp() {
        return "%v" + function.nextTemp++;
    }

    private String label(String prefix) {
        return prefix + "." + function.nextLabel++;
    }

    private void begin(String label) {
        function.body.begin(label);
        function.currentBlock = label;
        function.terminated = false;
    }

    private String result(String instruction) {
        String name = temp();
        function.body.instruction(name + " = " + instruction);
        return name;
    }

    private void end(String instruction) {
        function.body.instruction(instruction);
        function.terminated = true;
    }

    private void jump(String destination) {
        function.body.edge(destination);
        end("br label %" + destination);
    }

    private void conditionalBranch(String bit, String yes, String no) {
        function.body.edge(yes);
        function.body.edge(no);
        end("br i1 " + bit + ", label %" + yes + ", label %" + no);
    }
}
