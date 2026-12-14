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
    // Type 描述 SPL 对象在 LLVM IR 中的类型；ir() 给 alloca、load、函数签名等提供类型文本。
    private interface Type {
        String ir();
    }

    // SPL 的 int 固定映射到 LLVM 的 i32；这是 Type 的一个函数式接口实现。
    private static final Type INT = () -> "i32";

    // 数组保留长度和元素类型；多维数组通过 ArrayType 嵌套表示。
    private record ArrayType(String length, Type element) implements Type {
        public String ir() {
            return "[" + length + " x " + element.ir() + "]";
        }
    }

    // 结构体使用命名类型；字段顺序和字段类型另存在 structs 中。
    private record StructType(String name) implements Type {
        public String ir() {
            return "%struct." + name;
        }
    }

    // 表达式求值可能得到对象地址，也可能已经得到可用于计算的值。
    private sealed interface ExpressionResult permits Address, Value {}

    // Address 保存对象的 SPL 类型及其 LLVM 地址；赋值左侧需要它来确定写入位置。
    private record Address(Type type, String pointer) implements ExpressionResult {}

    // Value 保存计算结果的类型和 LLVM 操作数；加法、乘法和函数实参使用它。
    private record Value(Type type, String operand) implements ExpressionResult {
        String typed() {
            return type.ir() + " " + operand;
        }
    }

    // 结构体字段的声明顺序决定 GEP 使用的字段索引。
    private record Field(int index, Type type) {}

    // 从语法树提取变量名和类型后，供全局、局部及参数声明共用。
    private record Declaration(String name, Type type) {}

    // 函数签名记录 IR 符号、返回类型和参数类型，生成 call 时据此组织操作数。
    private record Signature(String symbol, Type result, List<Type> parameters) {}

    // 每个函数独立维护作用域、栈槽、临时值编号和当前基本块的终结状态。
    private static final class FunctionState {
        // 栈顶是最内层作用域；同名变量从内向外查找，退出块时移除内层绑定。
        final Deque<Map<String, Address>> scopes = new ArrayDeque<>();
        // 局部变量的 alloca 先暂存，最后统一放到 entry 基本块。
        final StringBuilder allocas = new StringBuilder();
        int nextTemp;
        int nextLabel;
        String currentBlock;
        boolean terminated;
    }

    // 整个模块的 IR 文本，以及跨函数可见的结构体、全局变量和函数信息。
    private final StringBuilder ir = new StringBuilder();
    private final Map<String, Map<String, Field>> structs = new LinkedHashMap<>();
    private final Map<String, Address> globals = new LinkedHashMap<>();
    private final Map<String, Signature> functions = new LinkedHashMap<>();
    private FunctionState function;

    // Visitor 返回 Void；表达式方法通过此字段把 Address 或 Value 交回调用者。
    private ExpressionResult expressionResult;

    // 这里仅拼接 IR 文本；不会执行生成的指令。
    protected void emit(String line) {
        ir.append(line).append('\n');
    }

    // Main.translate() 把解析出的 ProgramContext 交到这里：
    // generate -> visitProgram -> visitFunctionDef -> visitBlock -> 各语句和表达式 Visitor。
    // read() 的实际输入值要等生成的程序运行时才由 Runtime 读取。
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
    // 先声明 Runtime 函数，再按源码顺序访问结构体、全局变量和函数定义。
    public Void visitProgram(Splc.ProgramContext ctx) {
        functions.put("read", new Signature("@read", INT, List.of()));
        functions.put("write", new Signature("@write", INT, List.of(INT)));
        emit("declare i32 @read()");
        emit("declare i32 @write(i32)");
        emit("declare i32 @__spl_pow(i32, i32)");
        emit("");

        for (var definition : ctx.globalDef()) {
            visit(definition);
        }
        return null;
    }

    @Override
    // 逐字段记录类型和索引，生成 %struct.Name = type { ... }；成员访问会用到这些索引。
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
    // 全局变量生成全局存储对象，并把 SPL 名称映射到该对象的地址。
    public Void visitGlobalVarDef(Splc.GlobalVarDefContext ctx) {
        Declaration variable = declaration(ctx.variableDecl());
        String symbol = "@spl.global." + variable.name();
        globals.put(variable.name(), new Address(variable.type(), symbol));
        emit(symbol + " = global " + variable.type().ir() + " zeroinitializer");
        return null;
    }

    @Override
    // 先登记函数签名，函数体中的递归调用才能找到自身；随后访问函数体生成指令。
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
            // 即使在嵌套块中才遇到局部变量，也把它的 alloca 插入 entry。
            ir.insert(entryBodyStart, function.allocas);
            emit("}");
        } finally {
            function = null;
        }
        return null;
    }

    // 标量和结构体参数复制到本函数的栈槽；数组参数保留传入的地址。
    private void bindParameters(List<Declaration> parameters) {
        Map<String, Address> scope = new LinkedHashMap<>();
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
            scope.put(parameter.name(), slot);
        }
    }

    @Override
    // 进入块时压入新作用域，退出时弹出；已终结的路径不再追加普通语句。
    public Void visitBlock(Splc.BlockContext ctx) {
        function.scopes.push(new LinkedHashMap<>());
        try {
            for (var statement : ctx.statement()) {
                if (function.terminated) {
                    break;
                }
                visit(statement);
            }
        } finally {
            function.scopes.pop();
        }
        return null;
    }

    @Override
    // 如 int c;，先产生 alloca 并记录 c -> 地址；有初始化式时再求值并 store。
    public Void visitLocalVarDef(Splc.LocalVarDefContext ctx) {
        Declaration variable = declaration(ctx.variableDecl());
        Address slot = allocate(variable.type());
        function.scopes.peek().put(variable.name(), slot);
        if (ctx.expression() != null) {
            store(slot, value(ctx.expression()));
        }
        return null;
    }

    @Override
    // 条件产生 i1，br 选择 then/else；未 return 的分支才跳到汇合块。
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
    // 条件块每轮重新计算条件；循环体未终结时跳回条件块，形成回边。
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
    // return 先取得表达式的值，再用 ret 终结当前基本块。
    public Void visitReturnStatement(Splc.ReturnStatementContext ctx) {
        Value returned = value(ctx.expression());
        end("ret " + returned.typed());
        return null;
    }

    @Override
    // 表达式语句仍须求值，以保留赋值和函数调用等副作用。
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
    // 标识符先解析为存储地址；只有需要数值的上下文才通过 value() 发出 load。
    public Void visitNameExpr(Splc.NameExprContext ctx) {
        expressionResult = lookup(ctx.Identifier().getText());
        return null;
    }

    @Override
    // a[i]：先取得数组地址和下标值，再用 GEP 求元素地址；GEP 本身不读写元素。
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
    // p.x：根据结构体字段表取得 x 的序号，用 GEP 从 p 的地址定位字段。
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
    // c = (a+b)*2：左侧求 c 的地址；右侧递归产生 load、add、mul；最后 store。
    // 赋值表达式还把所赋的值交给外层表达式，支持嵌套赋值。
    public Void visitAssignExpr(Splc.AssignExprContext ctx) {
        Address target = address(ctx.expression(0));
        Value assigned = value(ctx.expression(1));
        store(target, assigned);
        expressionResult = assigned;
        return null;
    }

    @Override
    // 根据签名生成 call；read() 在此只生成调用指令，运行时才真正读取 stdin。
    // write(c) 的实参先由 value() 从 c 的地址 load，运行时才真正打印。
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
    // SPL 的 ^ 使用 Runtime 的幂函数；普通乘法 * 由 visitMulExpr 生成 mul。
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
    // + 和 * 各自交给 emitBinary；语法树先分出子表达式，再生成对应指令。
    public Void visitMulExpr(Splc.MulExprContext ctx) {
        expressionResult = emitBinary(ctx.op, ctx.expression(0), ctx.expression(1));
        return null;
    }

    @Override
    // 对 (a+b)*2，先在这里生成 add，其结果再供 visitMulExpr 生成 mul。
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
    // 生成 && 的右侧 IR，但运行时只有左侧为真才跳入右侧块，保留副作用语义。
    public Void visitAndExpr(Splc.AndExprContext ctx) {
        expressionResult = emitShortCircuit(ctx.expression(0), ctx.expression(1), true);
        return null;
    }

    @Override
    // 生成 || 的右侧 IR，但运行时只有左侧为假才跳入右侧块。
    public Void visitOrExpr(Splc.OrExprContext ctx) {
        expressionResult = emitShortCircuit(ctx.expression(0), ctx.expression(1), false);
        return null;
    }

    // 统一取得一次表达式的 Address 或 Value，供 address() 和 value() 按上下文使用。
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

    // 需要数值时，若表达式给的是变量地址，就发出 load；常量和计算结果无需再 load。
    private Value value(Splc.ExpressionContext ctx) {
        ExpressionResult evaluated = evaluate(ctx);
        return evaluated instanceof Address location ? load(location) : (Value) evaluated;
    }

    // 需要可访问的地址时直接使用 Address；结构体返回值等临时聚合值先放入栈槽。
    private Address address(Splc.ExpressionContext ctx) {
        ExpressionResult evaluated = evaluate(ctx);
        if (evaluated instanceof Address location) {
            return location;
        }
        // 例如 make().x：先暂存 make() 返回的结构体，才能定位其中的 x 字段。
        Value aggregate = (Value) evaluated;
        Address slot = allocate(aggregate.type());
        store(slot, aggregate);
        return slot;
    }

    // 先递归求左右操作数的值，再按运算符生成 add、mul、icmp 等 IR 指令。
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

    // 短路表达式本身也形成控制流：左侧决定是否进入右侧块，phi 按实际前驱选结果。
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
        // 跳过右侧时 && 为假、|| 为真；否则采用右侧求得的真假值。
        String skipped = isAnd ? "false" : "true";
        return asInt(result("phi i1 [ " + skipped + ", %" + leftExit
                + " ], [ " + right + ", %" + rightExit + " ]"));
    }

    // SPL 用 i32 的 0/非 0 表示假/真；br 需要 i1，因此比较是否不等于 0。
    private String condition(Splc.ExpressionContext ctx) {
        Value integer = value(ctx);
        return result("icmp ne " + integer.typed() + ", 0");
    }

    // 比较或 phi 的 i1 结果扩展为 SPL 表达式需要的 i32 0/1。
    private Value asInt(String bit) {
        return new Value(INT, result("zext i1 " + bit + " to i32"));
    }

    private static Type typeOf(Splc.TypeContext ctx) {
        return ctx.INT() != null ? INT : new StructType(ctx.Identifier().getText());
    }

    // 数组维度从内向外包装，如 int a[2][3] -> [2 x [3 x i32]]。
    private static Declaration declaration(Splc.VariableDeclContext ctx) {
        Type type = typeOf(ctx.type());
        var dimensions = ctx.arrayDimension();
        for (int i = dimensions.size() - 1; i >= 0; i--) {
            type = new ArrayType(dimensions.get(i).Number().getText(), type);
        }
        return new Declaration(ctx.Identifier().getText(), type);
    }

    // 为局部对象分配新的 %v... 地址；alloca 文本留待插入函数入口。
    private Address allocate(Type type) {
        String slot = temp();
        function.allocas.append("  ").append(slot).append(" = alloca ")
                .append(type.ir()).append('\n');
        return new Address(type, slot);
    }

    // 先查最内层局部作用域，再查外层和全局变量，实现词法作用域与遮蔽。
    private Address lookup(String name) {
        for (var scope : function.scopes) {
            Address location = scope.get(name);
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

    // store 将计算得到的值写入对象地址；不会改变该地址本身。
    private void store(Address location, Value value) {
        emit("  store " + value.typed() + ", ptr " + location.pointer());
    }

    // load 从对象地址读取值，返回新的 SSA 临时操作数。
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

    // begin 开始一个基本块；end 发出 br/ret 等终结指令并标记该块已结束。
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
