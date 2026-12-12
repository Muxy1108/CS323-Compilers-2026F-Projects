# Repository Guidelines

## Project Structure

Project 6 translates SPL programs to LLVM IR and optimizes the generated executables. `Splc.g4` defines the ANTLR parser. `src/main/java/impl/IRGenerator.java` contains the code generator and accepts a parsed program through `generate(Splc.ProgramContext)`. Put Java helpers in `src/main/java/impl/`. The fixed framework includes `SplLexer.g4`, `Main.java`, `runtime/`, the Makefile, and judge scripts. Public fixtures are in `examples/` and `testcases/project6/`. Read `project6_Chinese.pdf` for course and submission rules.

## Build and Development

Use Linux, JDK 17 or later, the ANTLR4 complete JAR, LLVM 19, Python 3.10 or later, and GNU Make. Set `ANTLR_JAR` if the JAR is outside `/usr/local/share/antlr/antlr.jar`.

- `make build` regenerates the parser and builds `target/project.jar`.
- `make ir SOURCE=examples/sample.spl` prints generated LLVM IR.
- `make run SOURCE=examples/sample.spl STDIN=examples/sample.stdin` builds and runs one SPL program.
- `make test` checks the fixture protocol, verifies IR, compiles with Clang `-O0`, and checks output and local timings.
- `make handin` creates `submission.zip` from the parser grammar and implementation Java sources.

## Coding Style

Use four-space indentation, PascalCase Java types, and camelCase methods and fields. Follow the existing ANTLR visitor naming and preserve `Splc`, `program`, and `tokenVocab=SplLexer`. Keep generated files out of commits. Implement optimization passes in Java and use LLVM to verify and compile the resulting IR.

## Testing

Run `make test` before submitting. For changed behavior, add a focused SPL case with matching `<name>.spl`, `<name>.stdin`, and `<name>.stdout` files and compare the output exactly. For performance changes, compare native CPU time on the same inputs and machine. Public tests cover one program, so include targeted cases for the behavior you change.

## Commits and Pull Requests

Recent commits use short subjects such as `init p6` and `fix`. Keep subjects concise and describe the intent. In pull requests, explain the behavior affected, list the checks you ran, and link the relevant issue when one exists. Include before-and-after CPU timings for performance claims.
