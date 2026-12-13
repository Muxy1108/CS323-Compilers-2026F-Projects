import generated.SplLexer;
import generated.Splc;
import impl.IRGenerator;
import java.nio.file.Files;
import java.nio.file.Path;
import org.antlr.v4.runtime.CharStreams;
import org.antlr.v4.runtime.CommonTokenStream;

public class Batch {
    public static void main(String[] args) throws Exception {
        for (String file : args) {
            System.err.println("#" + Path.of(file).getFileName());
            var lexer = new SplLexer(CharStreams.fromFileName(file));
            var parser = new Splc(new CommonTokenStream(lexer));
            var tree = parser.program();
            if (parser.getNumberOfSyntaxErrors() != 0) throw new IllegalArgumentException(file);
            Files.writeString(Path.of(Path.of(file).getFileName() + ".ll"),
                    new IRGenerator().generate(tree));
        }
    }
}
