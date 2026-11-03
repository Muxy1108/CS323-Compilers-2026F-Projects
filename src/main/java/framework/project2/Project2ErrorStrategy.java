package framework.project2;

import org.antlr.v4.runtime.DefaultErrorStrategy;
import org.antlr.v4.runtime.Parser;
import org.antlr.v4.runtime.Token;

/**
 * Adapt ANTLR's recovery reports to the Project 2 diagnostic format.
 *
 * ANTLR's DefaultErrorStrategy is still responsible for the actual recovery
 * algorithm. Do NOT reimplement recoverInline(), single-token insertion, or
 * single-token deletion.
 *
 * Missing symbols use the current lookahead line; extraneous symbols use
 * the offending token's line. Both are converted to 0-indexed lines.
 */
public final class Project2ErrorStrategy extends DefaultErrorStrategy {

    private final ErrorReporter reporter;

    public Project2ErrorStrategy(ErrorReporter reporter) {
        this.reporter = reporter;
    }

    @Override
    protected void reportMissingToken(Parser recognizer) {
        if (inErrorRecoveryMode(recognizer)) {
            return;
        }

        beginErrorCondition(recognizer);

        // Use the same expected-token selection as ANTLR's token insertion.
        int tokenType = getExpectedTokens(recognizer).getMinElement();
        int line = recognizer.getCurrentToken().getLine() - 1;
        reporter.reportMissing(tokenType, line);
    }

    @Override
    protected void reportUnwantedToken(Parser recognizer) {
        if (inErrorRecoveryMode(recognizer)) {
            return;
        }

        beginErrorCondition(recognizer);

        Token token = recognizer.getCurrentToken();
        reporter.reportExtraneous(token.getType(), token.getLine() - 1);
    }
}
