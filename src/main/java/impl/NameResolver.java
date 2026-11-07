package impl;
import framework.project3.ErrorReporter;
import generated.Splc;
import generated.SplcBaseVisitor;
import impl.symbol.*;
import impl.type.*;
import org.antlr.v4.runtime.Token;
import java.util.List;

// Student's main semantic-analysis implementation.
public final class NameResolver extends SplcBaseVisitor<Void> {
    private final GlobalScope globalScope = new GlobalScope();
    private Scope currentScope = globalScope;
    private final ErrorReporter reporter;
    public NameResolver(ErrorReporter reporter) { this.reporter = reporter; }
    public GlobalScope getGlobalScope() { return globalScope; }

    public void analyze(Splc.ProgramContext program) {
        visit(program);
    }
    // A null type marks an already-reported type error. Keep variable, parameter
    // and function names bound for later uses and duplicate checks.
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
            type = new ArrayType(type, Integer.parseInt(dimensions.get(i).Number().getText()));
        }
        return type;
    }
    private void enterScope() { currentScope = new Scope(currentScope); }
    private void exitScope() { currentScope = currentScope.getParent(); }

    @Override public Void visitStructDef(Splc.StructDefContext ctx) {
        Token name = ctx.Identifier().getSymbol();
        boolean valid = globalScope.resolveStruct(name.getText()) == null;
        if (!valid) {
            reporter.redefinedStruct(name);
        }
        StructType type = new StructType(name.getText());
        for (Splc.FieldDefContext field : ctx.fieldDef()) {
            Splc.VariableDeclContext declaration = field.variableDecl();
            Type memberType = resolveDeclaredType(declaration);
            if (memberType == null) valid = false;
            Token memberName = declaration.Identifier().getSymbol();
            if (!type.defineMember(
                    new VariableSymbol(memberName.getText(), memberType))) {
                reporter.duplicateMember(memberName);
                valid = false;
            }
        }
        // Invalid members stay in this temporary type for duplicate checks only.
        // Publish only a complete, internally valid definition.
        if (valid) globalScope.defineStruct(type);
        return null;
    }
    @Override public Void visitGlobalVarDef(Splc.GlobalVarDefContext ctx) {
        Splc.VariableDeclContext declaration = ctx.variableDecl();
        Type type = resolveDeclaredType(declaration);
        Token name = declaration.Identifier().getSymbol();
        if (!globalScope.define(new VariableSymbol(name.getText(), type))) {
            reporter.redefinedSymbol(name);
        }
        return null;
    }
    @Override public Void visitFunctionDef(Splc.FunctionDefContext ctx) {
        Type returnType = resolveType(ctx.type());
        Token name = ctx.Identifier().getSymbol();
        FunctionSymbol function = new FunctionSymbol(name.getText(), returnType, globalScope);
        if (!globalScope.define(function)) reporter.redefinedSymbol(name);
        Scope previous = currentScope;
        currentScope = function;
        try {
            if (ctx.parameterList() != null) {
                for (Splc.ParameterContext parameter : ctx.parameterList().parameter()) {
                    Splc.VariableDeclContext declaration = parameter.variableDecl();
                    Type type = resolveDeclaredType(declaration);
                    Token parameterName = declaration.Identifier().getSymbol();
                    if (!function.addParameter(
                            new VariableSymbol(parameterName.getText(), type))) {
                        reporter.redefinedSymbol(parameterName);
                    }
                }
            }
            // Parameters and the outermost body share the function scope.
            for (Splc.StatementContext statement : ctx.block().statement()) visit(statement);
        } finally {
            currentScope = previous;
        }
        return null;
    }
    @Override public Void visitBlock(Splc.BlockContext ctx) {
        enterScope();
        try {
            for (Splc.StatementContext statement : ctx.statement()) visit(statement);
        } finally {
            exitScope();
        }
        return null;
    }
    @Override public Void visitLocalVarDef(Splc.LocalVarDefContext ctx) {
        Splc.VariableDeclContext declaration = ctx.variableDecl();
        Type type = resolveDeclaredType(declaration);
        Token name = declaration.Identifier().getSymbol();
        if (!currentScope.define(new VariableSymbol(name.getText(), type))) {
            reporter.redefinedSymbol(name);
        }
        if (ctx.expression() != null) visit(ctx.expression());
        return null;
    }
    @Override public Void visitExpression(Splc.ExpressionContext ctx) {
        if (ctx.Identifier() != null && ctx.DOT() == null) {
            Token name = ctx.Identifier().getSymbol();
            if (currentScope.resolve(name.getText()) == null) reporter.undeclaredIdentifier(name);
        }
        // Default traversal covers operands, indices and call arguments in order.
        return visitChildren(ctx);
    }
}
