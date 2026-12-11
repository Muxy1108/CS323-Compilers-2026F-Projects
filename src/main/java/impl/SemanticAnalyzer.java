package impl;

import framework.project4.ErrorReporter;
import generated.Splc;
import generated.SplcBaseVisitor;
import impl.symbol.*;
import impl.type.*;
import java.util.ArrayList;
import java.util.List;
import org.antlr.v4.runtime.Token;

// Project 3 name-resolution implementation, extended with Project 4 type checking.
public final class SemanticAnalyzer extends SplcBaseVisitor<Void> {
    private record ExpressionResult(Type type, boolean addressable) {
        private static final ExpressionResult UNKNOWN = new ExpressionResult(null, false);

        private boolean isUnknown() { return type == null; }
    }

    private final GlobalScope globalScope = new GlobalScope();
    private Scope currentScope = globalScope;
    private FunctionSymbol currentFunction;
    private final ErrorReporter reporter;

    public SemanticAnalyzer(ErrorReporter reporter) { this.reporter = reporter; }
    public GlobalScope getGlobalScope() { return globalScope; }

    public void analyze(Splc.ProgramContext program) {
        visit(program);
    }

    private Type resolveType(Splc.TypeContext ctx) {
        if (ctx.INT() != null) return PrimitiveType.INT;
        Token name = ctx.Identifier().getSymbol();
        StructType type = globalScope.resolveStruct(name.getText());
        if (type == null) reporter.undefinedStruct(name);
        return type;
    }

    private Type resolveDeclaredType(Splc.VariableDeclContext ctx) {
        Type type = resolveType(ctx.type());
        if (type == null) return null;
        List<Splc.ArrayDimensionContext> dimensions = ctx.arrayDimension();
        for (int i = dimensions.size() - 1; i >= 0; i--) {
            int length = Integer.parseInt(dimensions.get(i).Number().getText());
            type = new ArrayType(type, length);
        }
        return type;
    }

    private static boolean sameType(Type left, Type right) {
        if (left == right) return true;
        if (left instanceof ArrayType leftArray && right instanceof ArrayType rightArray) {
            return leftArray.getLength() == rightArray.getLength()
                    && sameType(leftArray.getElementType(), rightArray.getElementType());
        }
        return false;
    }

    private static Token unaryOperator(Splc.ExpressionContext ctx) {
        if (ctx.PLUS() != null) return ctx.PLUS().getSymbol();
        if (ctx.MINUS() != null) return ctx.MINUS().getSymbol();
        return ctx.NOT().getSymbol();
    }

    private static Token binaryOperator(Splc.ExpressionContext ctx) {
        if (ctx.POW() != null) return ctx.POW().getSymbol();
        if (ctx.MUL() != null) return ctx.MUL().getSymbol();
        if (ctx.DIV() != null) return ctx.DIV().getSymbol();
        if (ctx.MOD() != null) return ctx.MOD().getSymbol();
        if (ctx.PLUS() != null) return ctx.PLUS().getSymbol();
        if (ctx.MINUS() != null) return ctx.MINUS().getSymbol();
        if (ctx.LT() != null) return ctx.LT().getSymbol();
        if (ctx.LE() != null) return ctx.LE().getSymbol();
        if (ctx.GT() != null) return ctx.GT().getSymbol();
        if (ctx.GE() != null) return ctx.GE().getSymbol();
        if (ctx.EQ() != null) return ctx.EQ().getSymbol();
        if (ctx.NEQ() != null) return ctx.NEQ().getSymbol();
        if (ctx.AND() != null) return ctx.AND().getSymbol();
        return ctx.OR().getSymbol();
    }

    private ExpressionResult analyzeCall(Splc.ExpressionContext ctx) {
        Token name = ctx.Identifier().getSymbol();
        Symbol symbol = currentScope.resolve(name.getText());
        FunctionSymbol function = null;
        if (symbol == null) {
            reporter.undeclaredIdentifier(name);
        } else if (symbol instanceof FunctionSymbol resolvedFunction) {
            function = resolvedFunction;
        } else {
            reporter.notFunction(name);
        }

        List<Splc.ExpressionContext> arguments = ctx.argumentList() == null
                ? List.of()
                : ctx.argumentList().expression();
        List<ExpressionResult> argumentResults = new ArrayList<>(arguments.size());
        for (Splc.ExpressionContext argument : arguments) {
            argumentResults.add(analyzeExpression(argument));
        }

        if (function == null) return ExpressionResult.UNKNOWN;

        List<VariableSymbol> parameters = function.getParameters();
        if (arguments.size() != parameters.size()) {
            reporter.badArgumentCount(name);
        } else {
            for (int i = 0; i < arguments.size(); i++) {
                Type argumentType = argumentResults.get(i).type();
                Type parameterType = parameters.get(i).getType();
                if (argumentType != null && parameterType != null
                        && !sameType(argumentType, parameterType)) {
                    reporter.badArgumentType(arguments.get(i).getStart());
                }
            }
        }
        Type returnType = function.getType();
        return returnType == null
                ? ExpressionResult.UNKNOWN
                : new ExpressionResult(returnType, false);
    }

    private ExpressionResult analyzeExpression(Splc.ExpressionContext ctx) {
        if (ctx.ASSIGN() != null) {
            ExpressionResult left = analyzeExpression(ctx.expression(0));
            ExpressionResult right = analyzeExpression(ctx.expression(1));
            if (left.isUnknown()) return ExpressionResult.UNKNOWN;
            if (!left.addressable() || left.type() instanceof ArrayType) {
                reporter.invalidAssignmentTarget(ctx.ASSIGN().getSymbol());
                return ExpressionResult.UNKNOWN;
            }
            if (right.isUnknown()) return ExpressionResult.UNKNOWN;
            if (!sameType(left.type(), right.type())) {
                reporter.typeMismatch(ctx.ASSIGN().getSymbol());
                return ExpressionResult.UNKNOWN;
            }
            return new ExpressionResult(left.type(), false);
        }

        if (ctx.LBRACK() != null) {
            ExpressionResult base = analyzeExpression(ctx.expression(0));
            ExpressionResult index = analyzeExpression(ctx.expression(1));
            ArrayType array = base.type() instanceof ArrayType type ? type : null;
            if (!base.isUnknown() && array == null) {
                reporter.expectedArray(ctx.LBRACK().getSymbol());
            }
            if (!index.isUnknown() && index.type() != PrimitiveType.INT) {
                reporter.badIndexType(ctx.LBRACK().getSymbol());
            }
            if (array == null || index.type() != PrimitiveType.INT) {
                return ExpressionResult.UNKNOWN;
            }
            return new ExpressionResult(array.getElementType(), base.addressable());
        }

        if (ctx.DOT() != null) {
            ExpressionResult base = analyzeExpression(ctx.expression(0));
            if (base.isUnknown()) return ExpressionResult.UNKNOWN;
            if (!(base.type() instanceof StructType struct)) {
                reporter.expectedStruct(ctx.DOT().getSymbol());
                return ExpressionResult.UNKNOWN;
            }
            Token memberName = ctx.Identifier().getSymbol();
            VariableSymbol member = struct.resolveMember(memberName.getText());
            if (member == null) {
                reporter.unknownMember(memberName);
                return ExpressionResult.UNKNOWN;
            }
            Type memberType = member.getType();
            return memberType == null
                    ? ExpressionResult.UNKNOWN
                    : new ExpressionResult(memberType, base.addressable());
        }

        if (ctx.Number() != null) return new ExpressionResult(PrimitiveType.INT, false);
        if (ctx.Identifier() != null && ctx.LPAREN() != null) return analyzeCall(ctx);

        if (ctx.Identifier() != null) {
            Token name = ctx.Identifier().getSymbol();
            Symbol symbol = currentScope.resolve(name.getText());
            if (symbol == null) {
                reporter.undeclaredIdentifier(name);
                return ExpressionResult.UNKNOWN;
            }
            if (!(symbol instanceof VariableSymbol variable)) {
                reporter.notVariable(name);
                return ExpressionResult.UNKNOWN;
            }
            Type type = variable.getType();
            return new ExpressionResult(type, true);
        }

        if (ctx.LPAREN() != null) return analyzeExpression(ctx.expression(0));

        if (ctx.expression().size() == 1) {
            ExpressionResult operand = analyzeExpression(ctx.expression(0));
            if (operand.isUnknown()) return ExpressionResult.UNKNOWN;
            if (operand.type() != PrimitiveType.INT) {
                reporter.badUnaryOperand(unaryOperator(ctx));
                return ExpressionResult.UNKNOWN;
            }
            return new ExpressionResult(PrimitiveType.INT, false);
        }

        ExpressionResult left = analyzeExpression(ctx.expression(0));
        ExpressionResult right = analyzeExpression(ctx.expression(1));
        if (left.isUnknown() || right.isUnknown()) return ExpressionResult.UNKNOWN;
        if (left.type() != PrimitiveType.INT || right.type() != PrimitiveType.INT) {
            reporter.badBinaryOperand(binaryOperator(ctx));
            return ExpressionResult.UNKNOWN;
        }
        return new ExpressionResult(PrimitiveType.INT, false);
    }

    private void enterScope() { currentScope = new Scope(currentScope); }
    private void exitScope() { currentScope = currentScope.getParent(); }

    @Override
    public Void visitStructDef(Splc.StructDefContext ctx) {
        Token name = ctx.Identifier().getSymbol();
        boolean valid = globalScope.resolveStruct(name.getText()) == null;
        if (!valid) reporter.redefinedStruct(name);

        StructType type = new StructType(name.getText());
        for (Splc.FieldDefContext field : ctx.fieldDef()) {
            Splc.VariableDeclContext declaration = field.variableDecl();
            Type memberType = resolveDeclaredType(declaration);
            if (memberType == null) valid = false;

            Token memberName = declaration.Identifier().getSymbol();
            VariableSymbol member = new VariableSymbol(memberName.getText(), memberType);
            if (!type.defineMember(member)) {
                reporter.duplicateMember(memberName);
                valid = false;
            }
        }
        if (valid) globalScope.defineStruct(type);
        return null;
    }

    @Override
    public Void visitGlobalVarDef(Splc.GlobalVarDefContext ctx) {
        Splc.VariableDeclContext declaration = ctx.variableDecl();
        Type type = resolveDeclaredType(declaration);
        Token name = declaration.Identifier().getSymbol();
        if (!globalScope.define(new VariableSymbol(name.getText(), type))) {
            reporter.redefinedSymbol(name);
        }
        return null;
    }

    @Override
    public Void visitFunctionDef(Splc.FunctionDefContext ctx) {
        Type returnType = resolveType(ctx.type());
        Token name = ctx.Identifier().getSymbol();
        FunctionSymbol function = new FunctionSymbol(name.getText(), returnType, globalScope);
        if (!globalScope.define(function)) reporter.redefinedSymbol(name);

        Scope previousScope = currentScope;
        FunctionSymbol previousFunction = currentFunction;
        currentScope = function;
        currentFunction = function;
        try {
            if (ctx.parameterList() != null) {
                for (Splc.ParameterContext parameter : ctx.parameterList().parameter()) {
                    Splc.VariableDeclContext declaration = parameter.variableDecl();
                    Type type = resolveDeclaredType(declaration);
                    Token parameterName = declaration.Identifier().getSymbol();
                    VariableSymbol symbol = new VariableSymbol(parameterName.getText(), type);
                    if (!function.addParameter(symbol)) {
                        reporter.redefinedSymbol(parameterName);
                    }
                }
            }
            for (Splc.StatementContext statement : ctx.block().statement()) visit(statement);
        } finally {
            currentFunction = previousFunction;
            currentScope = previousScope;
        }
        return null;
    }

    @Override
    public Void visitBlock(Splc.BlockContext ctx) {
        enterScope();
        try {
            for (Splc.StatementContext statement : ctx.statement()) visit(statement);
            return null;
        } finally {
            exitScope();
        }
    }

    @Override
    public Void visitLocalVarDef(Splc.LocalVarDefContext ctx) {
        Splc.VariableDeclContext declaration = ctx.variableDecl();
        Type type = resolveDeclaredType(declaration);
        Token name = declaration.Identifier().getSymbol();
        if (!currentScope.define(new VariableSymbol(name.getText(), type))) {
            reporter.redefinedSymbol(name);
        }
        if (ctx.expression() != null) {
            ExpressionResult initializer = analyzeExpression(ctx.expression());
            if (type instanceof ArrayType) {
                reporter.arrayInitializerNotSupported(name);
            } else if (type != null && !initializer.isUnknown()
                    && !sameType(type, initializer.type())) {
                reporter.typeMismatch(ctx.ASSIGN().getSymbol());
            }
        }
        return null;
    }

    @Override
    public Void visitReturnStatement(Splc.ReturnStatementContext ctx) {
        ExpressionResult expression = analyzeExpression(ctx.expression());
        Type returnType = currentFunction.getType();
        if (returnType != null && !expression.isUnknown()
                && !sameType(returnType, expression.type())) {
            reporter.typeMismatch(ctx.RETURN().getSymbol());
        }
        return null;
    }

    @Override
    public Void visitIfStatement(Splc.IfStatementContext ctx) {
        ExpressionResult condition = analyzeExpression(ctx.expression());
        if (!condition.isUnknown() && condition.type() != PrimitiveType.INT) {
            reporter.badConditionType(ctx.IF().getSymbol());
        }
        for (Splc.BlockContext block : ctx.block()) visit(block);
        return null;
    }

    @Override
    public Void visitWhileStatement(Splc.WhileStatementContext ctx) {
        ExpressionResult condition = analyzeExpression(ctx.expression());
        if (!condition.isUnknown() && condition.type() != PrimitiveType.INT) {
            reporter.badConditionType(ctx.WHILE().getSymbol());
        }
        visit(ctx.block());
        return null;
    }

    @Override
    public Void visitExpression(Splc.ExpressionContext ctx) {
        analyzeExpression(ctx);
        return null;
    }
}
