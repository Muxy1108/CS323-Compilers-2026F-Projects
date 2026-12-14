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
    private static final int MATRIX_TILE = 32;
    // Local -O0 sweeps across 1x8/2x8/4x8/1x16/2x16 showed that 4x8 is the
    // only schedule that consistently wins once the matrix leaves L1.
    private static final int MATRIX_ROWS =
            Math.max(1, Integer.getInteger("p6.matrix.rows", 4));
    private static final int MATRIX_VECTOR_LANES =
            Math.max(1, Integer.getInteger("p6.matrix.vector.lanes", 8));
    private static final int MATRIX_PANEL_MODE =
            Integer.getInteger("p6.matrix.pack.b", 0);
    private static final int MATRIX_K_TILE =
            Math.max(0, Integer.getInteger("p6.matrix.k.tile", 0));
    private static final boolean MATRIX_OPTIMIZATIONS =
            Boolean.parseBoolean(System.getProperty("p6.matrix.optimize", "true"));
    private static final boolean MATRIX_UPDATE_OPTIMIZATIONS =
            Boolean.parseBoolean(System.getProperty("p6.matrix.update.optimize", "false"));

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

    private interface LoopBody {
        void emit(String index);
    }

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
        return FunctionInliner.optimize(ir.toString());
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
        if (MATRIX_OPTIMIZATIONS
                && ((MATRIX_UPDATE_OPTIMIZATIONS && emitStreamingMatrixUpdate(ctx))
                || emitTiledMatrixMultiply(ctx))) {
            return null;
        }
        emitRegularWhile(ctx);
        return null;
    }

    private void emitRegularWhile(Splc.WhileStatementContext ctx) {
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
    }

    /**
     * Recognizes a pure row-major pointwise matrix update:
     *
     * <pre>while (i &lt; n) { int j = 0; while (j &lt; m) {
     *   A[i][j] = f(A[i][j], B[i][j]); j = j + 1; } i = i + 1; }</pre>
     *
     * <p>Independent streaming updates have no tile reuse, so the compiler
     * keeps the contiguous row sweep and lets the vector pass process eight
     * elements. Calls, shifted indices, and loop-carried element dependencies
     * are deliberately rejected.</p>
     */
    private boolean emitStreamingMatrixUpdate(Splc.WhileStatementContext outer) {
        CountedLoop outerLoop = countedLoop(outer);
        if (outerLoop == null || !simpleBound(outerLoop.limit)) return false;
        List<Splc.StatementContext> outerStatements = outer.block().statement();
        if (outerStatements.size() != 3) return false;
        Splc.LocalVarDefContext jDefinition = localDefinition(outerStatements.get(0));
        Splc.WhileStatementContext inner = whileLoop(outerStatements.get(1));
        Splc.ExpressionStatementContext outerUpdate = expressionStatement(outerStatements.get(2));
        if (jDefinition == null || inner == null || outerUpdate == null
                || !zeroInitializer(jDefinition)
                || !incrementByOne(outerUpdate.expression(), outerLoop.variable)) return false;
        CountedLoop innerLoop = countedLoop(inner);
        String j = jDefinition.variableDecl().Identifier().getText();
        if (innerLoop == null || !innerLoop.variable.equals(j)
                || !simpleBound(innerLoop.limit)) return false;
        List<Splc.StatementContext> innerStatements = inner.block().statement();
        if (innerStatements.size() != 2) return false;
        Splc.ExpressionStatementContext body = expressionStatement(innerStatements.get(0));
        Splc.ExpressionStatementContext innerUpdate = expressionStatement(innerStatements.get(1));
        if (body == null || innerUpdate == null
                || !(body.expression() instanceof Splc.AssignExprContext assignment)
                || !incrementByOne(innerUpdate.expression(), j)) return false;

        MatrixAccess target = matrixAccess(assignment.expression(0),
                outerLoop.variable, j);
        if (target == null || !purePointwiseExpression(assignment.expression(1),
                outerLoop.variable, j)) return false;
        if (!largeEnoughForTiling(target)) return false;

        Address iLocation = lookup(outerLoop.variable);
        Address jLocation = allocate(INT);
        Value outerStart = load(iLocation);
        Value outerLimit = readValue(outerLoop.limit);
        Value innerLimit = readValue(innerLoop.limit);

        Scope outerScope = new Scope();
        function.scopes.push(outerScope);
        outerScope.variables.put(j, jLocation);
        try {
            store(jLocation, Value.integer(0));
            emitAffineLoop("matrix.update.i", outerStart, outerLimit,
                    1, iLocation, ignored -> emitAffineLoop(
                            "matrix.update.j", Value.integer(0), innerLimit,
                            1, jLocation, unused -> evaluate(assignment)));
            store(iLocation, outerLimit);
            store(jLocation, innerLimit);
        } finally {
            function.scopes.pop();
        }
        return true;
    }

    /**
     * Rewrites the canonical three-loop matrix multiplication into a tiled
     * i-j-k nest. The inner two dimensions are blocked and traversed k-major,
     * so B's row accesses are contiguous while C remains the accumulator.
     */
    private boolean emitTiledMatrixMultiply(Splc.WhileStatementContext outer) {
        CountedLoop outerLoop = countedLoop(outer);
        if (outerLoop == null || !simpleBound(outerLoop.limit)) return false;
        List<Splc.StatementContext> outerStatements = outer.block().statement();
        if (outerStatements.size() != 3) return false;
        Splc.LocalVarDefContext jDefinition = localDefinition(outerStatements.get(0));
        Splc.WhileStatementContext inner = whileLoop(outerStatements.get(1));
        Splc.ExpressionStatementContext outerUpdate = expressionStatement(outerStatements.get(2));
        if (jDefinition == null || inner == null || outerUpdate == null
                || !zeroInitializer(jDefinition)
                || !incrementByOne(outerUpdate.expression(), outerLoop.variable)) return false;
        String j = jDefinition.variableDecl().Identifier().getText();
        CountedLoop innerLoop = countedLoop(inner);
        if (innerLoop == null || !innerLoop.variable.equals(j)
                || !simpleBound(innerLoop.limit)) return false;

        List<Splc.StatementContext> innerStatements = inner.block().statement();
        if (innerStatements.size() != 5) return false;
        Splc.LocalVarDefContext kDefinition = localDefinition(innerStatements.get(0));
        Splc.LocalVarDefContext sumDefinition = localDefinition(innerStatements.get(1));
        Splc.WhileStatementContext kLoop = whileLoop(innerStatements.get(2));
        Splc.ExpressionStatementContext resultStore = expressionStatement(innerStatements.get(3));
        Splc.ExpressionStatementContext innerUpdate = expressionStatement(innerStatements.get(4));
        if (kDefinition == null || sumDefinition == null || kLoop == null
                || resultStore == null || innerUpdate == null
                || !zeroInitializer(kDefinition) || !zeroInitializer(sumDefinition)
                || !incrementByOne(innerUpdate.expression(), j)) return false;
        String k = kDefinition.variableDecl().Identifier().getText();
        String sum = sumDefinition.variableDecl().Identifier().getText();
        CountedLoop dotLoop = countedLoop(kLoop);
        if (dotLoop == null || !dotLoop.variable.equals(k)
                || !simpleBound(dotLoop.limit)) return false;

        List<Splc.StatementContext> dotStatements = kLoop.block().statement();
        if (dotStatements.size() != 2) return false;
        Splc.ExpressionStatementContext dot = expressionStatement(dotStatements.get(0));
        Splc.ExpressionStatementContext kUpdate = expressionStatement(dotStatements.get(1));
        if (dot == null || kUpdate == null
                || !(dot.expression() instanceof Splc.AssignExprContext sumAssignment)
                || !incrementByOne(kUpdate.expression(), k)) return false;
        Splc.ExpressionContext sumValue = unwrap(sumAssignment.expression(0));
        if (!(sumValue instanceof Splc.NameExprContext sumName)
                || !sumName.Identifier().getText().equals(sum)) return false;
        if (!(sumAssignment.expression(1) instanceof Splc.AddExprContext addition)
                || addition.op.getType() != Splc.PLUS
                || !(addition.expression(0) instanceof Splc.NameExprContext accumulated)
                || !accumulated.Identifier().getText().equals(sum)
                || !(addition.expression(1) instanceof Splc.MulExprContext product)) return false;
        MatrixAccess a = matrixAccess(product.expression(0), outerLoop.variable, k);
        MatrixAccess b = matrixAccess(product.expression(1), k, j);
        if (!(resultStore.expression() instanceof Splc.AssignExprContext resultAssignment)) {
            return false;
        }
        MatrixAccess c = matrixAccess(resultAssignment.expression(0),
                outerLoop.variable, j);
        if (a == null || b == null || c == null
                || !hasShape(a, c.rows, b.columns)
                || b.rows != a.columns || b.columns != c.columns
                || !largeEnoughForTiling(a) || !largeEnoughForTiling(b)
                || !largeEnoughForTiling(c)
                || a.name.equals(c.name) || b.name.equals(c.name)) return false;

        Address userILocation = lookup(outerLoop.variable);
        Address iLocation = allocate(INT);
        Address jLocation = allocate(INT);
        Address kLocation = allocate(INT);
        Value outerStart = load(userILocation);
        Value outerLimit = readValue(outerLoop.limit);
        Value innerLimit = readValue(innerLoop.limit);
        Value dotLimit = readValue(dotLoop.limit);

        String aliasSafe = matrixAliasSafeCondition(a, b, c);
        if (aliasSafe == null) {
            emitOptimizedMatrixPath(product, resultAssignment,
                    outerStart, outerLimit, innerLimit, dotLimit,
                    userILocation, iLocation, jLocation, kLocation,
                    outerLoop.variable, j, k, a, b, c);
        } else {
            String optimized = label("matrix.alias.optimized");
            String fallback = label("matrix.alias.fallback");
            String merge = label("matrix.alias.end");
            conditionalBranch(aliasSafe, optimized, fallback);
            begin(optimized);
            emitOptimizedMatrixPath(product, resultAssignment,
                    outerStart, outerLimit, innerLimit, dotLimit,
                    userILocation, iLocation, jLocation, kLocation,
                    outerLoop.variable, j, k, a, b, c);
            jump(merge);
            begin(fallback);
            emitScalarMatrixFallback(product, resultAssignment,
                    outerStart, outerLimit, innerLimit, dotLimit,
                    userILocation, iLocation, jLocation, kLocation,
                    outerLoop.variable, j, k);
            if (!function.terminated) jump(merge);
            begin(merge);
        }
        return true;
    }

    private void emitOptimizedMatrixPath(
            Splc.MulExprContext product,
            Splc.AssignExprContext resultAssignment,
            Value outerStart, Value outerLimit, Value innerLimit, Value dotLimit,
            Address userILocation, Address iLocation, Address jLocation,
            Address kLocation, String iVariable, String j, String k,
            MatrixAccess a, MatrixAccess b, MatrixAccess c) {
        Scope outerScope = new Scope();
        function.scopes.push(outerScope);
        outerScope.variables.put(iVariable, iLocation);
        outerScope.variables.put(j, jLocation);
        Scope innerScope = new Scope();
        function.scopes.push(innerScope);
        innerScope.variables.put(k, kLocation);
        try {
            store(jLocation, Value.integer(0));
            store(kLocation, Value.integer(0));
            if (usePackedB(a, b, c)) {
                emitPackedBMatrixMultiplyKernel(product, resultAssignment,
                        outerStart, outerLimit, innerLimit, dotLimit,
                        iLocation, jLocation, kLocation,
                        MATRIX_ROWS, MATRIX_VECTOR_LANES);
            } else {
                emitMatrixMultiplyKernel(product, resultAssignment, outerStart,
                        outerLimit, innerLimit, dotLimit, iLocation, jLocation,
                        kLocation, MATRIX_ROWS, MATRIX_VECTOR_LANES);
            }
            store(userILocation, outerLimit);
            store(jLocation, innerLimit);
            store(kLocation, dotLimit);
        } finally {
            function.scopes.pop();
            function.scopes.pop();
        }
    }

    private void emitScalarMatrixFallback(
            Splc.MulExprContext product,
            Splc.AssignExprContext resultAssignment,
            Value outerStart, Value outerLimit, Value innerLimit, Value dotLimit,
            Address userILocation, Address iLocation, Address jLocation,
            Address kLocation, String iVariable, String j, String k) {
        Scope outerScope = new Scope();
        function.scopes.push(outerScope);
        outerScope.variables.put(iVariable, iLocation);
        outerScope.variables.put(j, jLocation);
        Scope innerScope = new Scope();
        function.scopes.push(innerScope);
        innerScope.variables.put(k, kLocation);
        try {
            emitAffineLoop("matrix.fallback.i", outerStart, outerLimit,
                    1, iLocation, ignored ->
                    emitAffineLoop("matrix.fallback.j", Value.integer(0),
                            innerLimit, 1, jLocation, jIndex -> {
                                Value sum = new Value(INT, emitScalarMatrixDot(
                                        product, dotLimit, kLocation, jIndex,
                                        null, "0"));
                                store(address(resultAssignment.expression(0)), sum);
                            }));
            store(userILocation, outerLimit);
        } finally {
            function.scopes.pop();
            function.scopes.pop();
        }
    }

    private static boolean usePackedB(
            MatrixAccess a, MatrixAccess b, MatrixAccess c) {
        if (MATRIX_PANEL_MODE >= 0) return MATRIX_PANEL_MODE > 0;
        return a.rows >= MATRIX_ROWS * 4
                && a.columns >= 64
                && b.rows >= 64
                && c.columns >= MATRIX_TILE;
    }

    private void emitMatrixMultiplyKernel(
            Splc.MulExprContext product, Splc.AssignExprContext resultAssignment,
            Value outerStart, Value outerLimit, Value innerLimit, Value dotLimit,
            Address iLocation, Address jLocation, Address kLocation,
            int rowCount, int lanes) {
        emitAffineLoop("matrix.i", outerStart, outerLimit, rowCount,
                null, iBase -> {
            Value iEnd = clampedEnd(integerValue(iBase), outerLimit, rowCount);
            Value[] rows = matrixRows(integerValue(iBase), iEnd, rowCount);
            emitAffineLoop("matrix.j.tile", Value.integer(0), innerLimit,
                    MATRIX_TILE, null, jBase -> {
                        Value jEnd = clampedEnd(
                                integerValue(jBase), innerLimit, MATRIX_TILE);
                        String span = result("sub i32 " + jEnd.operand()
                                + ", " + jBase);
                        String remainder = result("srem i32 " + span + ", " + lanes);
                        Value vectorEnd = integerValue(result("sub i32 "
                                + jEnd.operand() + ", " + remainder));
                        emitAffineLoop("matrix.vector.j", integerValue(jBase),
                                vectorEnd, lanes, jLocation, jIndex -> {
                                    String[] accumulators = emitMatrixMicrokernelDot(
                                            product, dotLimit, kLocation, iLocation,
                                            rows, lanes, jIndex, null, jBase);
                                    for (int row = 0; row < rows.length; row++) {
                                        store(iLocation, rows[row]);
                                        Address destination = address(
                                                resultAssignment.expression(0));
                                        function.body.instruction("store "
                                                + vectorType(lanes) + " "
                                                + accumulators[row] + ", ptr "
                                                + destination.pointer() + ", align 4");
                                    }
                                });
                        emitAffineLoop("matrix.scalar.j", vectorEnd,
                                jEnd, 1, jLocation, jIndex -> {
                                    for (Value row : rows) {
                                        store(iLocation, row);
                                        Value scalarSum = new Value(INT,
                                                emitScalarMatrixDot(product, dotLimit,
                                                        kLocation, jIndex, null, jBase));
                                        store(address(resultAssignment.expression(0)),
                                                scalarSum);
                                    }
                                });
                    });
        });
    }

    private void emitPackedBMatrixMultiplyKernel(
            Splc.MulExprContext product, Splc.AssignExprContext resultAssignment,
            Value outerStart, Value outerLimit, Value innerLimit, Value dotLimit,
            Address iLocation, Address jLocation, Address kLocation,
            int rowCount, int lanes) {
        emitAffineLoop("matrix.pack.j.tile", Value.integer(0), innerLimit,
                MATRIX_TILE, null, jBase -> {
                    Value jEnd = clampedEnd(
                            integerValue(jBase), innerLimit, MATRIX_TILE);
                    String span = result("sub i32 " + jEnd.operand()
                            + ", " + jBase);
                    String remainder = result("srem i32 " + span + ", " + lanes);
                    String vectorSpan = result("sub i32 " + span + ", " + remainder);
                    String absoluteVectorEnd = result("add i32 " + jBase
                            + ", " + vectorSpan);
                    String stack = result("call ptr @llvm.stacksave.p0()");
                    String panel = result("alloca [32 x i32], i32 "
                            + dotLimit.operand());
                    emitAffineLoop("matrix.pack.k", Value.integer(0), dotLimit,
                            1, kLocation, kIndex -> {
                            emitAffineLoop("matrix.pack.vector.j", Value.integer(0),
                                    integerValue(vectorSpan), lanes, null, localJ -> {
                                        String absoluteJ = result("add i32 "
                                                + jBase + ", " + localJ);
                                        store(jLocation, new Value(INT, absoluteJ));
                                        String source = address(
                                                product.expression(1)).pointer();
                                        String value = result("load " + vectorType(lanes)
                                                + ", ptr " + source + ", align 4");
                                        String row = result("getelementptr [32 x i32], ptr "
                                                + panel + ", i32 " + kIndex);
                                        String packed = result("getelementptr i32, ptr "
                                                + row + ", i32 " + localJ);
                                        function.body.instruction("store " + vectorType(lanes)
                                                + " " + value + ", ptr " + packed
                                                + ", align 4");
                                    });
                            emitAffineLoop("matrix.pack.scalar.tail.j",
                                    integerValue(vectorSpan), integerValue(span),
                                    1, null, localJ -> {
                                        String absoluteJ = result("add i32 "
                                                + jBase + ", " + localJ);
                                        store(jLocation, new Value(INT, absoluteJ));
                                        Value value = load(address(product.expression(1)));
                                        String row = result("getelementptr [32 x i32], ptr "
                                                + panel + ", i32 " + kIndex);
                                        String packed = result("getelementptr i32, ptr "
                                                + row + ", i32 " + localJ);
                                        store(new Address(INT, packed), value);
                                    });
                    });
                    Value vectorEnd = integerValue(absoluteVectorEnd);
                    emitAffineLoop("matrix.pack.vector.j", integerValue(jBase),
                            vectorEnd, lanes, jLocation, jIndex ->
                            emitAffineLoop("matrix.pack.i", outerStart, outerLimit,
                                    rowCount, null, iBase -> {
                                        Value iEnd = clampedEnd(integerValue(iBase),
                                                outerLimit, rowCount);
                                        Value[] rows = matrixRows(
                                                integerValue(iBase), iEnd, rowCount);
                                        String[] accumulators = emitMatrixMicrokernelDot(
                                                product, dotLimit, kLocation, iLocation,
                                                rows, lanes, jIndex, panel, jBase);
                                        for (int row = 0; row < rows.length; row++) {
                                            store(iLocation, rows[row]);
                                            Address destination = address(
                                                    resultAssignment.expression(0));
                                            function.body.instruction("store "
                                                    + vectorType(lanes) + " "
                                                    + accumulators[row] + ", ptr "
                                                    + destination.pointer() + ", align 4");
                                        }
                                    }));
                    emitAffineLoop("matrix.pack.scalar.j", vectorEnd,
                            jEnd, 1, jLocation, jIndex ->
                            emitAffineLoop("matrix.pack.i.tail", outerStart, outerLimit,
                                    rowCount, null, iBase -> {
                                        Value iEnd = clampedEnd(integerValue(iBase),
                                                outerLimit, rowCount);
                                        Value[] rows = matrixRows(
                                                integerValue(iBase), iEnd, rowCount);
                                        for (Value row : rows) {
                                            store(iLocation, row);
                                            Value scalarSum = new Value(INT,
                                                    emitScalarMatrixDot(product, dotLimit,
                                                            kLocation, jIndex, panel, jBase));
                                            store(address(resultAssignment.expression(0)),
                                                    scalarSum);
                                        }
                                    }));
                    function.body.instruction("call void @llvm.stackrestore.p0(ptr "
                            + stack + ")");
                });
    }

    private Value[] matrixRows(Value base, Value end, int rowCount) {
        var rows = new Value[rowCount];
        rows[0] = base;
        for (int row = 1; row < rowCount; row++) {
            String candidate = result("add i32 " + base.operand() + ", " + row);
            String available = result("icmp slt i32 " + candidate + ", " + end.operand());
            rows[row] = integerValue(result("select i1 " + available
                    + ", i32 " + candidate + ", i32 " + base.operand()));
        }
        return rows;
    }

    private String[] emitMatrixMicrokernelDot(
            Splc.MulExprContext product, Value dotLimit, Address kLocation,
            Address iLocation, Value[] rows, int lanes, String jValue,
            String packedBPointer, String tileBase) {
        store(kLocation, Value.integer(0));
        if (MATRIX_K_TILE == 0) {
            var initial = new String[rows.length];
            java.util.Arrays.fill(initial, "zeroinitializer");
            return emitMatrixMicrokernelRange(product, Value.integer(0), dotLimit,
                    kLocation, iLocation, rows, lanes, jValue,
                    packedBPointer, tileBase, initial);
        }

        var slots = new String[rows.length];
        for (int row = 0; row < rows.length; row++) {
            slots[row] = temp();
            function.body.allocate(slots[row], vectorType(lanes));
            function.body.instruction("store " + vectorType(lanes)
                    + " zeroinitializer, ptr " + slots[row] + ", align 4");
        }
        emitAffineLoop("matrix.k.block", Value.integer(0), dotLimit,
                MATRIX_K_TILE, null, kBase -> {
                    Value kEnd = clampedEnd(integerValue(kBase), dotLimit,
                            MATRIX_K_TILE);
                    var accumulators = new String[rows.length];
                    for (int row = 0; row < rows.length; row++) {
                        accumulators[row] = result("load " + vectorType(lanes)
                                + ", ptr " + slots[row] + ", align 4");
                    }
                    String[] updated = emitMatrixMicrokernelRange(
                            product, integerValue(kBase), kEnd, kLocation,
                            iLocation, rows, lanes, jValue,
                            packedBPointer, tileBase, accumulators);
                    for (int row = 0; row < rows.length; row++) {
                        function.body.instruction("store " + vectorType(lanes)
                                + " " + updated[row] + ", ptr " + slots[row]
                                + ", align 4");
                    }
                });
        var resultAccumulators = new String[rows.length];
        for (int row = 0; row < rows.length; row++) {
            resultAccumulators[row] = result("load " + vectorType(lanes)
                    + ", ptr " + slots[row] + ", align 4");
        }
        return resultAccumulators;
    }

    private String[] emitMatrixMicrokernelRange(
            Splc.MulExprContext product, Value kStart, Value kEnd,
            Address kLocation, Address iLocation, Value[] rows, int lanes,
            String jValue, String packedBPointer, String tileBase,
            String[] initialAccumulators) {
        String prefix = "matrix.vector." + rows.length + "x" + lanes;
        String head = label(prefix + ".k");
        String exit = label(prefix + ".k.exit");
        String predecessor = function.currentBlock;
        store(kLocation, kStart);
        String initialCondition = result("icmp slt i32 " + kStart.operand()
                + ", " + kEnd.operand());
        conditionalBranch(initialCondition, head, exit);
        begin(head);
        String next = temp();
        String kValue = temp();
        String[] accumulators = new String[rows.length];
        String[] nextAccumulators = new String[rows.length];
        function.body.instruction(kValue + " = phi i32 [ " + kStart.operand()
                + ", %" + predecessor
                + " ], [ " + next + ", %" + head + " ]");
        for (int row = 0; row < rows.length; row++) {
            accumulators[row] = temp();
            nextAccumulators[row] = temp();
            function.body.instruction(accumulators[row]
                    + " = phi " + vectorType(lanes) + " [ "
                    + initialAccumulators[row] + ", %"
                    + predecessor + " ], [ " + nextAccumulators[row]
                    + ", %" + head + " ]");
        }
        store(kLocation, new Value(INT, kValue));
        String right = matrixBPointer(product, kValue, jValue,
                packedBPointer, tileBase);
        String rightVector = result("load " + vectorType(lanes) + ", ptr "
                + right + ", align 4");
        for (int row = 0; row < rows.length; row++) {
            store(iLocation, rows[row]);
            Value left = readValue(product.expression(0));
            String splat = emitVectorSplat(left, lanes);
            String term = result("mul " + vectorType(lanes) + " "
                    + splat + ", " + rightVector);
            function.body.instruction(nextAccumulators[row]
                    + " = add " + vectorType(lanes) + " "
                    + accumulators[row] + ", " + term);
        }
        function.body.instruction(next + " = add i32 " + kValue + ", 1");
        String condition = result("icmp slt i32 " + next + ", " + kEnd.operand());
        conditionalBranch(condition, head, exit);
        begin(exit);
        String exitK = result("phi i32 [ " + kStart.operand() + ", %"
                + predecessor + " ], [ "
                + next + ", %" + head + " ]");
        var resultAccumulators = new String[rows.length];
        for (int row = 0; row < rows.length; row++) {
            resultAccumulators[row] = result("phi " + vectorType(lanes)
                    + " [ " + initialAccumulators[row] + ", %"
                    + predecessor + " ], [ " + nextAccumulators[row]
                    + ", %" + head + " ]");
        }
        store(kLocation, new Value(INT, exitK));
        return resultAccumulators;
    }

    private String emitScalarMatrixDot(Splc.MulExprContext product, Value dotLimit,
                                       Address kLocation, String jValue,
                                       String packedBPointer, String tileBase) {
        store(kLocation, Value.integer(0));
        String head = label("matrix.scalar.k");
        String exit = label("matrix.scalar.k.exit");
        String predecessor = function.currentBlock;
        String initialCondition = result("icmp slt i32 0, " + dotLimit.operand());
        conditionalBranch(initialCondition, head, exit);
        begin(head);
        String next = temp();
        String kValue = temp();
        String accumulator = temp();
        String accumulatorNext = temp();
        function.body.instruction(kValue + " = phi i32 [ 0, %" + predecessor
                + " ], [ " + next + ", %" + head + " ]");
        function.body.instruction(accumulator + " = phi i32"
                + " [ 0, %"
                + predecessor + " ], [ " + accumulatorNext + ", %" + head + " ]");
        store(kLocation, new Value(INT, kValue));
        Value left = readValue(product.expression(0));
        String rightPointer = matrixBPointer(product, kValue, jValue,
                packedBPointer, tileBase);
        Value right = new Value(INT, result("load i32, ptr "
                + rightPointer + ", align 4"));
        function.body.instruction(accumulatorNext + " = add i32 " + accumulator
                + ", " + multiply(left, right).operand());
        function.body.instruction(next + " = add i32 " + kValue + ", 1");
        String condition = result("icmp slt i32 " + next + ", " + dotLimit.operand());
        conditionalBranch(condition, head, exit);
        begin(exit);
        String exitK = result("phi i32 [ 0, %" + predecessor + " ], [ "
                + next + ", %" + head + " ]");
        String resultValue = result("phi i32 [ 0, %"
                + predecessor + " ], [ " + accumulatorNext + ", %" + head + " ]");
        store(kLocation, new Value(INT, exitK));
        return resultValue;
    }

    private String matrixBPointer(
            Splc.MulExprContext product, String kValue, String jValue,
            String packedBPointer, String tileBase) {
        if (packedBPointer == null) {
            return address(product.expression(1)).pointer();
        }
        String localJ = result("sub i32 " + jValue + ", " + tileBase);
        String row = result("getelementptr [32 x i32], ptr "
                + packedBPointer + ", i32 " + kValue);
        return result("getelementptr i32, ptr " + row + ", i32 " + localJ);
    }

    private String emitVectorSplat(Value scalar, int lanes) {
        String firstLane = result("insertelement " + vectorType(lanes)
                + " poison, i32 "
                + scalar.operand() + ", i32 0");
        return result("shufflevector " + vectorType(lanes) + " " + firstLane
                + ", " + vectorType(lanes) + " poison, "
                + vectorType(lanes) + " zeroinitializer");
    }

    private static String vectorType(int lanes) {
        return "<" + lanes + " x i32>";
    }

    private Value clampedEnd(Value base, Value limit, int step) {
        String candidate = result("add i32 " + base.operand() + ", " + step);
        String full = result("icmp slt i32 " + candidate + ", " + limit.operand());
        return new Value(INT, result("select i1 " + full + ", i32 " + candidate
                + ", i32 " + limit.operand()));
    }

    private void emitAffineLoop(String prefix, Value initial, Value limit, int step,
                                Address carriedSlot, LoopBody body) {
        String head = label(prefix);
        String exit = label(prefix + ".exit");
        String predecessor = function.currentBlock;
        if (carriedSlot != null) store(carriedSlot, initial);
        String initialCondition = result("icmp slt i32 " + initial.operand() + ", "
                + limit.operand());
        conditionalBranch(initialCondition, head, exit);
        begin(head);
        String next = temp();
        String index = temp();
        int phiIndex = function.body.instructionCount(head);
        function.body.instruction(index + " = phi i32 [ " + initial.operand()
                + ", %" + predecessor + " ], [ " + next + ", %" + head + " ]");
        if (carriedSlot != null) store(carriedSlot, new Value(INT, index));
        function.body.instruction(next + " = add i32 " + index + ", " + step);
        body.emit(index);
        if (!function.terminated) {
            String latch = function.currentBlock;
            function.body.replaceInstruction(head, phiIndex, index + " = phi i32 [ "
                    + initial.operand() + ", %" + predecessor + " ], [ " + next
                    + ", %" + latch + " ]");
            String condition = result("icmp slt i32 " + next + ", " + limit.operand());
            conditionalBranch(condition, head, exit);
            begin(exit);
            if (carriedSlot != null) {
                String exitIndex = result("phi i32 [ " + initial.operand() + ", %"
                        + predecessor + " ], [ " + next + ", %" + latch + " ]");
                store(carriedSlot, new Value(INT, exitIndex));
            }
            return;
        }
        begin(exit);
    }

    private static CountedLoop countedLoop(Splc.WhileStatementContext loop) {
        Splc.ExpressionContext condition = unwrap(loop.expression());
        if (!(condition instanceof Splc.RelationExprContext relation)
                || relation.op.getType() != Splc.LT
                || !(variableName(relation.expression(0)) != null)) return null;
        return new CountedLoop(variableName(relation.expression(0)),
                unwrap(relation.expression(1)));
    }

    private static Splc.LocalVarDefContext localDefinition(Splc.StatementContext statement) {
        return statement.localVarDef();
    }

    private static Splc.WhileStatementContext whileLoop(Splc.StatementContext statement) {
        return statement.whileStatement();
    }

    private static Splc.ExpressionStatementContext expressionStatement(
            Splc.StatementContext statement) {
        return statement.expressionStatement();
    }

    private static boolean simpleBound(Splc.ExpressionContext expression) {
        expression = unwrap(expression);
        return expression instanceof Splc.IntLiteralContext
                || expression instanceof Splc.NameExprContext;
    }

    private static boolean zeroInitializer(Splc.LocalVarDefContext definition) {
        if (definition.expression() == null) return false;
        Splc.ExpressionContext value = unwrap(definition.expression());
        return value instanceof Splc.IntLiteralContext literal
                && new BigInteger(literal.Number().getText()).signum() == 0;
    }

    private static boolean incrementByOne(Splc.ExpressionContext expression,
                                          String variable) {
        if (!(unwrap(expression) instanceof Splc.AssignExprContext assignment)
                || !variable.equals(variableName(assignment.expression(0)))
                || !(assignment.expression(1) instanceof Splc.AddExprContext addition)
                || addition.op.getType() != Splc.PLUS) return false;
        String left = variableName(addition.expression(0));
        String right = variableName(addition.expression(1));
        return (variable.equals(left) && integerConstant(addition.expression(1)) == 1)
                || (variable.equals(right) && integerConstant(addition.expression(0)) == 1);
    }

    private static Integer integerConstant(Splc.ExpressionContext expression) {
        expression = unwrap(expression);
        if (!(expression instanceof Splc.IntLiteralContext literal)) return null;
        return new BigInteger(literal.Number().getText()).intValue();
    }

    private static Value integerValue(String operand) {
        return new Value(INT, operand);
    }

    private static String variableName(Splc.ExpressionContext expression) {
        expression = unwrap(expression);
        return expression instanceof Splc.NameExprContext name
                ? name.Identifier().getText() : null;
    }

    private static Splc.ExpressionContext unwrap(Splc.ExpressionContext expression) {
        while (expression instanceof Splc.ParenExprContext paren) {
            expression = paren.expression();
        }
        return expression;
    }

    private MatrixAccess matrixAccess(Splc.ExpressionContext expression,
                                      String row, String column) {
        if (!(unwrap(expression) instanceof Splc.SubscriptExprContext outer)
                || !column.equals(variableName(outer.expression(1)))
                || !(unwrap(outer.expression(0)) instanceof Splc.SubscriptExprContext inner)
                || !row.equals(variableName(inner.expression(1)))
                || !(unwrap(inner.expression(0)) instanceof Splc.NameExprContext base)) {
            return null;
        }
        Address address = lookup(base.Identifier().getText());
        if (!(address.type() instanceof ArrayType rows) || !(rows.element() instanceof ArrayType columns)
                || columns.element() != INT) return null;
        try {
            return new MatrixAccess(base.Identifier().getText(), expression, address,
                    Integer.parseInt(rows.length()), Integer.parseInt(columns.length()));
        } catch (NumberFormatException ignored) {
            return null;
        }
    }

    private boolean purePointwiseExpression(Splc.ExpressionContext expression,
                                            String row, String column) {
        expression = unwrap(expression);
        if (expression instanceof Splc.IntLiteralContext
                || expression instanceof Splc.NameExprContext) return true;
        if (expression instanceof Splc.SubscriptExprContext) {
            return matrixAccess(expression, row, column) != null;
        }
        if (expression instanceof Splc.UnaryExprContext unary) {
            return unary.op.getType() != Splc.NOT
                    && purePointwiseExpression(unary.expression(), row, column);
        }
        if (expression instanceof Splc.MulExprContext binary) {
            return purePointwiseExpression(binary.expression(0), row, column)
                    && purePointwiseExpression(binary.expression(1), row, column);
        }
        if (expression instanceof Splc.AddExprContext binary) {
            return purePointwiseExpression(binary.expression(0), row, column)
                    && purePointwiseExpression(binary.expression(1), row, column);
        }
        if (expression instanceof Splc.PowerExprContext power) {
            return purePointwiseExpression(power.expression(0), row, column)
                    && simpleBound(power.expression(1));
        }
        return false;
    }

    private static boolean largeEnoughForTiling(MatrixAccess access) {
        return access.rows >= MATRIX_TILE && access.columns >= MATRIX_TILE;
    }

    private static boolean hasShape(MatrixAccess access, int rows, int columns) {
        return access.rows == rows && access.columns == columns;
    }

    private String matrixAliasSafeCondition(
            MatrixAccess a, MatrixAccess b, MatrixAccess c) {
        String cFromA = disjointRegionCondition(c, a);
        String cFromB = disjointRegionCondition(c, b);
        if ("true".equals(cFromA)) return "true".equals(cFromB) ? null : cFromB;
        if ("true".equals(cFromB)) return cFromA;
        if ("false".equals(cFromA) || "false".equals(cFromB)) {
            return "false";
        }
        return result("and i1 " + cFromA + ", " + cFromB);
    }

    private String disjointRegionCondition(MatrixAccess first,
                                           MatrixAccess second) {
        String firstPointer = first.address.pointer();
        String secondPointer = second.address.pointer();
        if (firstPointer.equals(secondPointer)) return "false";
        boolean firstRuntime = firstPointer.matches("%arg[0-9]+");
        boolean secondRuntime = secondPointer.matches("%arg[0-9]+");
        if (!firstRuntime && !secondRuntime) return "true";
        String firstInt = result("ptrtoint ptr " + firstPointer + " to i64");
        String secondInt = result("ptrtoint ptr " + secondPointer + " to i64");
        String below = result("icmp slt i64 " + firstInt + ", " + secondInt);
        String forward = result("sub i64 " + secondInt + ", " + firstInt);
        String backward = result("sub i64 " + firstInt + ", " + secondInt);
        String distance = result("select i1 " + below + ", i64 " + forward
                + ", i64 " + backward);
        long required = Math.max(matrixBytes(first), matrixBytes(second));
        return result("icmp sge i64 " + distance + ", " + required);
    }

    private static long matrixBytes(MatrixAccess access) {
        return Math.multiplyExact(Math.multiplyExact(
                (long) access.rows, access.columns), Integer.BYTES);
    }

    private record CountedLoop(String variable, Splc.ExpressionContext limit) {}
    private record MatrixAccess(String name, Splc.ExpressionContext expression,
                                Address address, int rows, int columns) {}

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
        if (power <= 1) return true;
        if (!OptimizationOptions.COST_CONSTANT_POWER) return power <= 16;
        // One square per remaining bit, plus a multiply for each remaining set bit.
        int multiplies = 31 - Integer.numberOfLeadingZeros(power) + Integer.bitCount(power) - 1;
        return multiplies <= 7;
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
