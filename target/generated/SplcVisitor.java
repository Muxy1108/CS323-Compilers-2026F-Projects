// Generated from Splc.g4 by ANTLR 4.13.2
package generated;
import org.antlr.v4.runtime.tree.ParseTreeVisitor;

/**
 * This interface defines a complete generic visitor for a parse tree produced
 * by {@link Splc}.
 *
 * @param <T> The return type of the visit operation. Use {@link Void} for
 * operations with no return type.
 */
public interface SplcVisitor<T> extends ParseTreeVisitor<T> {
	/**
	 * Visit a parse tree produced by {@link Splc#program}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitProgram(Splc.ProgramContext ctx);
	/**
	 * Visit a parse tree produced by {@link Splc#globalDef}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitGlobalDef(Splc.GlobalDefContext ctx);
	/**
	 * Visit a parse tree produced by {@link Splc#structDef}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitStructDef(Splc.StructDefContext ctx);
	/**
	 * Visit a parse tree produced by {@link Splc#fieldDef}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitFieldDef(Splc.FieldDefContext ctx);
	/**
	 * Visit a parse tree produced by {@link Splc#globalVarDef}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitGlobalVarDef(Splc.GlobalVarDefContext ctx);
	/**
	 * Visit a parse tree produced by {@link Splc#functionDef}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitFunctionDef(Splc.FunctionDefContext ctx);
	/**
	 * Visit a parse tree produced by {@link Splc#parameterList}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitParameterList(Splc.ParameterListContext ctx);
	/**
	 * Visit a parse tree produced by {@link Splc#parameter}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitParameter(Splc.ParameterContext ctx);
	/**
	 * Visit a parse tree produced by {@link Splc#type}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitType(Splc.TypeContext ctx);
	/**
	 * Visit a parse tree produced by {@link Splc#variableDecl}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitVariableDecl(Splc.VariableDeclContext ctx);
	/**
	 * Visit a parse tree produced by {@link Splc#arrayDimension}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitArrayDimension(Splc.ArrayDimensionContext ctx);
	/**
	 * Visit a parse tree produced by {@link Splc#block}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitBlock(Splc.BlockContext ctx);
	/**
	 * Visit a parse tree produced by {@link Splc#statement}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitStatement(Splc.StatementContext ctx);
	/**
	 * Visit a parse tree produced by {@link Splc#localVarDef}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitLocalVarDef(Splc.LocalVarDefContext ctx);
	/**
	 * Visit a parse tree produced by {@link Splc#ifStatement}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitIfStatement(Splc.IfStatementContext ctx);
	/**
	 * Visit a parse tree produced by {@link Splc#whileStatement}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitWhileStatement(Splc.WhileStatementContext ctx);
	/**
	 * Visit a parse tree produced by {@link Splc#returnStatement}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitReturnStatement(Splc.ReturnStatementContext ctx);
	/**
	 * Visit a parse tree produced by {@link Splc#expressionStatement}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitExpressionStatement(Splc.ExpressionStatementContext ctx);
	/**
	 * Visit a parse tree produced by {@link Splc#argumentList}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitArgumentList(Splc.ArgumentListContext ctx);
	/**
	 * Visit a parse tree produced by the {@code MulExpr}
	 * labeled alternative in {@link Splc#expression}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitMulExpr(Splc.MulExprContext ctx);
	/**
	 * Visit a parse tree produced by the {@code AndExpr}
	 * labeled alternative in {@link Splc#expression}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitAndExpr(Splc.AndExprContext ctx);
	/**
	 * Visit a parse tree produced by the {@code SubscriptExpr}
	 * labeled alternative in {@link Splc#expression}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitSubscriptExpr(Splc.SubscriptExprContext ctx);
	/**
	 * Visit a parse tree produced by the {@code NameExpr}
	 * labeled alternative in {@link Splc#expression}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitNameExpr(Splc.NameExprContext ctx);
	/**
	 * Visit a parse tree produced by the {@code AddExpr}
	 * labeled alternative in {@link Splc#expression}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitAddExpr(Splc.AddExprContext ctx);
	/**
	 * Visit a parse tree produced by the {@code RelationExpr}
	 * labeled alternative in {@link Splc#expression}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitRelationExpr(Splc.RelationExprContext ctx);
	/**
	 * Visit a parse tree produced by the {@code UnaryExpr}
	 * labeled alternative in {@link Splc#expression}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitUnaryExpr(Splc.UnaryExprContext ctx);
	/**
	 * Visit a parse tree produced by the {@code OrExpr}
	 * labeled alternative in {@link Splc#expression}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitOrExpr(Splc.OrExprContext ctx);
	/**
	 * Visit a parse tree produced by the {@code AssignExpr}
	 * labeled alternative in {@link Splc#expression}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitAssignExpr(Splc.AssignExprContext ctx);
	/**
	 * Visit a parse tree produced by the {@code PowerExpr}
	 * labeled alternative in {@link Splc#expression}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitPowerExpr(Splc.PowerExprContext ctx);
	/**
	 * Visit a parse tree produced by the {@code EqualityExpr}
	 * labeled alternative in {@link Splc#expression}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitEqualityExpr(Splc.EqualityExprContext ctx);
	/**
	 * Visit a parse tree produced by the {@code IntLiteral}
	 * labeled alternative in {@link Splc#expression}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitIntLiteral(Splc.IntLiteralContext ctx);
	/**
	 * Visit a parse tree produced by the {@code CallExpr}
	 * labeled alternative in {@link Splc#expression}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitCallExpr(Splc.CallExprContext ctx);
	/**
	 * Visit a parse tree produced by the {@code FieldExpr}
	 * labeled alternative in {@link Splc#expression}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitFieldExpr(Splc.FieldExprContext ctx);
	/**
	 * Visit a parse tree produced by the {@code ParenExpr}
	 * labeled alternative in {@link Splc#expression}.
	 * @param ctx the parse tree
	 * @return the visitor result
	 */
	T visitParenExpr(Splc.ParenExprContext ctx);
}