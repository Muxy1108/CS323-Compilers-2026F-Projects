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

/*
SPL 源代码
  → SplLexer                         把字符切分为 token
  → Splc.program()                   按 Splc.g4 解析，返回 ProgramContext
  → IRGenerator.generate(tree)       遍历语法树，生成并优化 LLVM IR
      → visitProgram()
          → visitStructDef()         生成结构体类型定义
          → visitGlobalVarDef()      生成全局变量定义
          → visitFunctionDef()       生成函数体，对每个函数分别执行
              → begin("entry")
              → bindParameters()
              → visitBlock()         递归处理语句和表达式
              → FunctionIR.writeTo()
              → ScalarOptimizer.optimize()
      → FunctionInliner.optimize()   对整个模块做内联，并再次优化函数体
  → 返回最终 LLVM IR 字符串 
*/

// 遍历 SPL 语法树，生成 LLVM IR。函数体先构建控制流并做函数内优化，最后对整个模块执行内联。
public class IRGenerator extends SplcBaseVisitor<Void> {
    // 生成器内部的类型统一通过 ir() 提供 LLVM 类型名。
    private interface Type {
        String ir();
    }

    // SPL 整数使用 i32，比较和短路逻辑的中间结果使用 i1。
    private static final Type INT = () -> "i32";
    private static final Type BOOL = () -> "i1";

    // 数组记录当前维度的长度与元素类型，元素本身也可以是数组。
    private record ArrayType(String length, Type element) implements Type {
        public String ir() {
            return "[" + length + " x " + element.ir() + "]";
        }
    }

    // 按结构体名称引用模块中的 LLVM 命名类型。
    private record StructType(String name) implements Type {
        public String ir() {
            return "%struct." + name;
        }
    }

    // 表达式求值结果分为可寻址的位置和已读取的值。
    private sealed interface ExpressionResult permits Address, Value {}

    // 记录指针指向的对象类型，供后续取址、加载和写入使用。
    private record Address(Type type, String pointer) implements ExpressionResult {}

    // 操作数可以是立即数或 SSA 名称，typed() 返回带类型的操作数文本。
    private record Value(Type type, String operand) implements ExpressionResult {
        static Value integer(int n) {
            return new Value(INT, Integer.toString(n));
        }

        Integer constant() {
            // 生成器把整数操作数表示为带符号的十进制字面量或带 % 前缀的 SSA 名称。
            return type == INT && !operand.startsWith("%") ? Integer.valueOf(operand) : null;
        }

        String typed() {
            return type.ir() + " " + operand;
        }
    }

    // 字段索引按声明顺序编号，供 getelementptr 和 extractvalue 定位。
    private record Field(int index, Type type) {}

    // 保存声明名称及包含所有数组维度的完整类型。
    private record Declaration(String name, Type type) {}

    // 保存 LLVM 函数符号、返回类型和有序形参类型，供声明和调用共用。
    private record Signature(String symbol, Type result, List<Type> parameters) {}

    // 每个词法作用域记录本层变量，以及分配局部聚合对象前保存的栈位置。
    private static final class Scope {
        final Map<String, Address> variables = new LinkedHashMap<>();
        String savedStack;
    }

    // 保存当前函数的作用域栈、控制流、SSA 临时量编号和基本块标签编号。
    private static final class FunctionState {
        final Deque<Scope> scopes = new ArrayDeque<>();
        final FunctionIR body = new FunctionIR();
        int nextTemp;
        int nextLabel;
        String currentBlock;
        // 当前基本块是否已发出跳转、返回等终结指令。
        boolean terminated;
    }

    // 模块输出缓冲区，以及按 SPL 名称查询结构体布局、全局地址和函数签名的表。
    private final StringBuilder ir = new StringBuilder();
    private final Map<String, Map<String, Field>> structs = new LinkedHashMap<>();
    private final Map<String, Address> globals = new LinkedHashMap<>();
    private final Map<String, Signature> functions = new LinkedHashMap<>();
    private FunctionState function;

    // 访问器返回 Void。各表达式访问方法通过此字段交付地址或值。
    private ExpressionResult expressionResult;

    // 向模块输出缓冲区追加一行文本。
    protected void emit(String line) {
        ir.append(line).append('\n');
    }

    // 清空上次生成的模块状态。访问语法树后，对整个模块进行函数内联。
    public String generate(Splc.ProgramContext tree) {
        ir.setLength(0);
        structs.clear();
        globals.clear();
        functions.clear();
        expressionResult = null;
        visit(tree);
        return FunctionInliner.optimize(ir.toString());
    }

    // 写入运行时函数声明，并按源码顺序处理顶层定义。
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

    // 为字段分配索引，并按声明顺序生成 LLVM 结构体布局。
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

    // 为全局变量登记符号和类型，并生成零初始化定义。
    @Override
    public Void visitGlobalVarDef(Splc.GlobalVarDefContext ctx) {
        Declaration variable = declaration(ctx.variableDecl());
        String symbol = "@spl.global." + variable.name();
        globals.put(variable.name(), new Address(variable.type(), symbol));
        emit(symbol + " = global " + variable.type().ir() + " zeroinitializer");
        return null;
    }

    // 建立函数签名和入口块，生成函数体并在写入模块前运行标量优化。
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
            // 先由 FunctionIR 输出提升后的函数体，再执行基于指令与控制流的标量优化。
            var body = new StringBuilder();
            function.body.writeTo(body);
            ir.append(ScalarOptimizer.optimize(body.toString()));
            emit("}");
        } finally {
            function = null;
        }
        return null;
    }

    // 数组形参直接使用传入的指针，其余形参先写入局部槽，允许函数体对形参赋值。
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

    // 管理块作用域。遇到终结指令后停止生成该块后续语句，并在正常离开作用域时按需恢复栈。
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

    // 登记局部变量、分配存储，并在有初始化表达式时写入初值。
    @Override
    public Void visitLocalVarDef(Splc.LocalVarDefContext ctx) {
        Declaration variable = declaration(ctx.variableDecl());
        Type type = variable.type();
        Scope scope = function.scopes.peek();
        Address slot;
        // 参数及函数体最外一层的作用域贯穿整个调用，无须在中途恢复栈。
        if (function.scopes.size() > 2 && (type instanceof ArrayType || type instanceof StructType)) {
            if (scope.savedStack == null) {
                // 若嵌套块从 entry 开始，先跳到新块，使需要恢复的分配位于入口块之外。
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

    // 生成条件、分支和汇合块。分支已终结时省去对应的汇合跳转。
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

    // 剥开括号，判断操作数是否仅为变量名或整数字面量。
    private static boolean simpleOperand(Splc.ExpressionContext ctx) {
        while (ctx instanceof Splc.ParenExprContext paren) {
            ctx = paren.expression();
        }
        return ctx instanceof Splc.NameExprContext || ctx instanceof Splc.IntLiteralContext;
    }

    // 构造循环体和出口，并根据条件形式选择循环检查的位置。
    @Override
    public Void visitWhileStatement(Splc.WhileStatementContext ctx) {
        String loop = label("while.body");
        String exit = label("while.end");
        // 简单比较用循环旋转，将循环携带值与循环末尾的比较放得更近，有利于 Clang -O0 生成代码。
        // 条件分别在进入循环前和迭代末尾生成，实际每次检查仍只求值一次。
        var test = ctx.expression();
        while (test instanceof Splc.ParenExprContext paren) {
            test = paren.expression();
        }
        // 仅旋转由名字或整数常量参与的关系或相等比较，避免复制复杂条件。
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

    // 求出返回值，并以 ret 结束当前基本块。
    @Override
    public Void visitReturnStatement(Splc.ReturnStatementContext ctx) {
        Value returned = value(ctx.expression());
        end("ret " + returned.typed());
        return null;
    }

    // 求值以产生赋值、调用等副作用，随后丢弃表达式结果。
    @Override
    public Void visitExpressionStatement(Splc.ExpressionStatementContext ctx) {
        evaluate(ctx.expression());
        return null;
    }

    // 解析整数字面量，并保留其低 32 位作为 i32 值。
    @Override
    public Void visitIntLiteral(Splc.IntLiteralContext ctx) {
        int bits = new BigInteger(ctx.Number().getText()).intValue();
        expressionResult = Value.integer(bits);
        return null;
    }

    // 括号用于分组，直接保留内部表达式求出的地址或值。
    @Override
    public Void visitParenExpr(Splc.ParenExprContext ctx) {
        visit(ctx.expression());
        return null;
    }

    // 名字表达式先返回变量的地址，由使用方决定是否加载。
    @Override
    public Void visitNameExpr(Splc.NameExprContext ctx) {
        expressionResult = lookup(ctx.Identifier().getText());
        return null;
    }

    // 用数组地址和下标生成 getelementptr，返回元素地址。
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

    // 结构体在内存中时计算字段地址，已有聚合值时直接使用 extractvalue。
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

    // 求出左侧地址和右侧值，写入后以所写的值作为赋值表达式的结果。
    @Override
    public Void visitAssignExpr(Splc.AssignExprContext ctx) {
        Address target = address(ctx.expression(0));
        Value assigned = value(ctx.expression(1));
        store(target, assigned);
        expressionResult = assigned;
        return null;
    }

    // 按形参类型生成调用参数，数组传地址，其他类型传值。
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

    // 根据底数和指数能否在编译期确定，选择展开乘法、常量结果或运行时调用。
    @Override
    public Void visitPowerExpr(Splc.PowerExprContext ctx) {
        Value base = value(ctx.expression(0));
        Value exponent = value(ctx.expression(1));
        Integer power = exponent.constant();
        // 变量底数只展开较小的指数以控制代码体积。常量底数的乘积可直接折叠。
        if (power == null || (power > 16 && base.constant() == null)) {
            expressionResult = new Value(INT, result("call i32 @__spl_pow("
                    + base.typed() + ", " + exponent.typed() + ")"));
        } else if (power < 0) {
            expressionResult = Value.integer(0);
        } else {
            expressionResult = emitPower(base, power);
        }
        return null;
    }

    // 用平方求幂展开非负常指数，复用一半指数的计算结果。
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

    // 折叠两个常量的乘法，并化简乘以 0 或 1 的情形。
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

    // 处理单目加、取负和逻辑非，优先在生成时折叠可确定的常量。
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

    // 乘、除、取模统一交给二元运算生成逻辑。
    @Override
    public Void visitMulExpr(Splc.MulExprContext ctx) {
        expressionResult = emitBinary(ctx.op, ctx.expression(0), ctx.expression(1));
        return null;
    }

    // 加减法共用二元运算生成逻辑及其恒等式化简。
    @Override
    public Void visitAddExpr(Splc.AddExprContext ctx) {
        expressionResult = emitBinary(ctx.op, ctx.expression(0), ctx.expression(1));
        return null;
    }

    // 生成有符号大小比较，常量操作数可直接折叠。
    @Override
    public Void visitRelationExpr(Splc.RelationExprContext ctx) {
        expressionResult = emitBinary(ctx.op, ctx.expression(0), ctx.expression(1));
        return null;
    }

    // 生成相等或不等比较。
    @Override
    public Void visitEqualityExpr(Splc.EqualityExprContext ctx) {
        expressionResult = emitBinary(ctx.op, ctx.expression(0), ctx.expression(1));
        return null;
    }

    // 左侧为真时才计算逻辑与的右侧。
    @Override
    public Void visitAndExpr(Splc.AndExprContext ctx) {
        expressionResult = emitShortCircuit(ctx.expression(0), ctx.expression(1), true);
        return null;
    }

    // 左侧为假时才计算逻辑或的右侧。
    @Override
    public Void visitOrExpr(Splc.OrExprContext ctx) {
        expressionResult = emitShortCircuit(ctx.expression(0), ctx.expression(1), false);
        return null;
    }

    // 访问表达式，并提取访问方法交付的地址或值。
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

    // 读取表达式的值，并在需要整数表示时把 i1 零扩展到 i32。
    private Value value(Splc.ExpressionContext ctx) {
        Value evaluated = readValue(ctx);
        if (evaluated.type() == BOOL) {
            return new Value(INT, result("zext " + evaluated.typed() + " to i32"));
        }
        return evaluated;
    }

    // 结果为地址时发出加载，已经是值时直接返回。
    private Value readValue(Splc.ExpressionContext ctx) {
        ExpressionResult evaluated = evaluate(ctx);
        return evaluated instanceof Address location ? load(location) : (Value) evaluated;
    }

    // 提取表达式地址，必要时把已有的聚合值写入临时槽以便寻址。
    private Address address(Splc.ExpressionContext ctx) {
        ExpressionResult evaluated = evaluate(ctx);
        if (evaluated instanceof Address location) {
            return location;
        }
        // 若某个用法要求函数返回的聚合值可寻址，就先把该值物化到栈槽。
        Value aggregate = (Value) evaluated;
        Address slot = allocate(aggregate.type());
        store(slot, aggregate);
        return slot;
    }

    // 按运算符生成 LLVM 指令，并在生成阶段施加常量折叠与恒等式化简。
    private Value emitBinary(Token operator, Splc.ExpressionContext lhs,
                             Splc.ExpressionContext rhs) {
        Value left = value(lhs);
        Value right = value(rhs);
        int op = operator.getType();
        // 先生成两侧的求值，再做化简，保留其中的调用和赋值等副作用。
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

    // 求出两个常量的运算结果。除零及最小整数除以 -1 的特殊组合保留供后续处理。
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

    // 将已知非零除数的有符号除法或取模改写成比较、移位、掩码或乘减。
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
            // 给负被除数加上偏置，使算术右移的结果符合有符号整数除法向零截断的规则。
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

    // 对不是 2 的幂的正除数，用预计算乘数、移位和符号修正计算整数商。
    private String emitMagicQuotient(String dividend, int divisor) {
        int mask = divisor - 1;
        // 向上取近似倒数并调整精度，让 32 位被除数乘积的误差小于除数倒数。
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
        // 负被除数经算术右移得到的商比向零截断小 1，用符号值修正。
        String sign = result("ashr i32 " + dividend + ", 31");
        return result("sub i32 " + rounded + ", " + sign);
    }

    // 在需要逻辑结果值时，用条件跳转跳过不必要的右侧求值，再用 phi 合并结果。
    private Value emitShortCircuit(Splc.ExpressionContext lhs, Splc.ExpressionContext rhs,
                                   boolean isAnd) {
        String left = condition(lhs);
        // 左表达式可能已生成短路分支，记录实际退出块作为 phi 的前驱。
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

    // 将表达式转换成条件分支所需的 i1，整数按是否非零判断。
    private String condition(Splc.ExpressionContext ctx) {
        Value evaluated = readValue(ctx);
        if (evaluated.type() == BOOL) {
            return evaluated.operand();
        }
        Integer constant = evaluated.constant();
        return constant == null ? result("icmp ne " + evaluated.typed() + ", 0")
                : Boolean.toString(constant != 0);
    }

    // 条件位置直接生成短路分支。处理逻辑非时交换真假出口，省去构造中间布尔值。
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

    // 把语法树中的基本类型或结构体名映射到内部类型。
    private static Type typeOf(Splc.TypeContext ctx) {
        return ctx.INT() != null ? INT : new StructType(ctx.Identifier().getText());
    }

    // 从内层到外层包装数组维度，构造声明的完整类型。
    private static Declaration declaration(Splc.VariableDeclContext ctx) {
        Type type = typeOf(ctx.type());
        var dimensions = ctx.arrayDimension();
        for (int i = dimensions.size() - 1; i >= 0; i--) {
            type = new ArrayType(dimensions.get(i).Number().getText(), type);
        }
        return new Declaration(ctx.Identifier().getText(), type);
    }

    // 分配函数级局部槽，并把记录交给 FunctionIR，以便识别可提升的标量。
    private Address allocate(Type type) {
        String slot = temp();
        function.body.allocate(slot, type.ir());
        return new Address(type, slot);
    }

    // 按从内到外的顺序查找局部作用域，最后查找全局变量。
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

    // 记录写入操作，同时向 FunctionIR 提供指针和值以便跟踪局部栈槽。
    private void store(Address location, Value value) {
        function.body.store(location.pointer(), value.operand(), "store " + value.typed() + ", ptr " + location.pointer());
    }

    // 生成加载结果名称，并让 FunctionIR 判断能否复用已知值。
    private Value load(Address location) {
        String operand = temp();
        function.body.load(location.pointer(), operand,
                operand + " = load " + location.type().ir() + ", ptr " + location.pointer());
        return new Value(location.type(), operand);
    }

    // 生成当前函数内唯一的 SSA 临时量名称。
    private String temp() {
        return "%v" + function.nextTemp++;
    }

    // 按用途前缀和函数内编号生成唯一基本块标签。
    private String label(String prefix) {
        return prefix + "." + function.nextLabel++;
    }

    // 开始新的基本块，并重置当前块的终结状态。
    private void begin(String label) {
        function.body.begin(label);
        function.currentBlock = label;
        function.terminated = false;
    }

    // 输出会生成值的指令，并返回新分配的 SSA 名称。
    private String result(String instruction) {
        String name = temp();
        function.body.instruction(name + " = " + instruction);
        return name;
    }

    // 输出终结指令，并标记当前块不再继续发出普通指令。
    private void end(String instruction) {
        function.body.instruction(instruction);
        function.terminated = true;
    }

    // 同时登记控制流边并输出无条件跳转。
    private void jump(String destination) {
        function.body.edge(destination);
        end("br label %" + destination);
    }

    // 登记真假两条控制流边，并输出条件跳转。
    private void conditionalBranch(String bit, String yes, String no) {
        function.body.edge(yes);
        function.body.edge(no);
        end("br i1 " + bit + ", label %" + yes + ", label %" + no);
    }
}
