"""Build instrumented copies outside the submission. Run from repository root."""
import os
import subprocess as sp
from pathlib import Path

work = Path(os.environ.get('B04_DIR', '/tmp/b04')).resolve()
antlr = os.environ.get('ANTLR_JAR', '/tmp/antlr.jar')
base = work/'E1/target/project.jar'
src = Path('src/main/java/impl')
configs = {
    'E0': '', 'E1': '', 'E2': 'full,block,fusion,store,reduce,pair',
    'E3': 'store,reduce', 'E4': 'pair', 'E5': 'fusion', 'E6': 'block',
    'E7': 'matrix', 'E8': 'reduce', 'E9': 'exit', 'E10': 'spec',
    'E11': 'inline', 'E12': 'legacy,matrix', 'W4': 'width4',
    'NP': 'pair,block', 'NS': 'store', 'Once': 'repeat', 'NB': 'block,pair,reduce', 'F': ''
}


def build(version='E1'):
    probe = work/('probe' if version == 'E1' else 'candidate-probe')
    probe.mkdir(exist_ok=True)
    def edit(name, edits):
        s = (work/version/src/(name+'.java')).read_text()
        for old, new in edits:
            assert s.count(old) == 1, old
            s = s.replace(old, new)
        (probe/(name+'.java')).write_text(s)

    (probe/'Probe.java').write_text('''package impl;
class Probe {
    static final java.util.List<String> off =
        java.util.Arrays.asList(System.getProperty("off", "").split(","));
    static boolean on(String name) { return !off.contains(name); }
    static void hit(String name) { System.err.println(name); }
}''')
    legacy = (work/'E0'/src/'ScalarOptimizer.java').read_text()
    (probe/'Legacy.java').write_text(legacy.replace('ScalarOptimizer', 'Legacy'))
    edits = [('VECTOR_LANES = 8;', 'VECTOR_LANES = Probe.on("width4") ? 8 : 4;')]
    for tag, statement in [('full','apply(blocks, plan, next);'),
                           ('block','applyBlock(blocks, plan, next);'),
                           ('fusion','applyFusion(blocks, first, second, next);'),
                           ('pair','applyPartial(blocks, plan, next);')]:
        edits.append((statement, f'if (!Probe.on("{tag}")) continue; Probe.hit("{tag}"); '+statement))
    for tag, method in [('reduce','applyVector'), ('store','applyStoreVector')]:
        call = method+'(blocks, plan, next);'
        edits.append(('if (plan != null) '+call,
                      f'if (plan != null && Probe.on("{tag}")) {{ Probe.hit("{tag}"); '+call+' }'))
    if version == 'F':
        edits.append(('if (test == null) {\n                // Zero-based',
                      'if (test == null) { Probe.hit("tailExit");\n                // Zero-based'))
    edit('LoopUnroller', edits)
    edit('ScalarOptimizer', [
        ('var pass = new ScalarOptimizer(effects);',
         'if (!Probe.on("legacy")) return Legacy.optimize(body); var pass = new ScalarOptimizer(effects);'),
        ('if (!pointerExit && candidate.pointerLimit != null) {',
         'if (Probe.on("exit") && !pointerExit && candidate.pointerLimit != null) { Probe.hit("exit");'),
        ('if (candidates.isEmpty()) return;', 'if (candidates.isEmpty()) return; Probe.hit("recurrence");')])
    edit('IRGenerator', [('if (MATRIX_OPTIMIZATIONS', 'if (Probe.on("matrix") && MATRIX_OPTIMIZATIONS'),
                         ('|| emitTiledMatrixMultiply(ctx))) {',
                          '|| emitTiledMatrixMultiply(ctx))) { Probe.hit("matrix");')])
    edit('FunctionInliner', [
        ('var callerRecursion =', 'boolean didInline = false; var callerRecursion ='),
        ('rewritten.addAll(expansion.instructions());','didInline = true; rewritten.addAll(expansion.instructions());'),
        ('if (!rewritten.isEmpty()) {', 'if (!rewritten.isEmpty() && (Probe.on("repeat") || didInline)) {'),
        ('specializeConstantArguments(functions);','if (Probe.on("spec")) specializeConstantArguments(functions);'),
        ('specialized.put(key, cloneName);','Probe.hit("spec"); specialized.put(key, cloneName);'),
        ('if (expansion == null ||','if ((multiblock && !Probe.on("inline")) || expansion == null ||'),
        ('budget -= expansion.instructions().size();','Probe.hit("inline"); budget -= expansion.instructions().size();')])
    sp.run(['javac','--release','17','-cp',f'{base}:{antlr}','-d',probe,
            *probe.glob('*.java'), 'benchmarks/b04/Batch.java'], check=True)


if __name__ == '__main__':
    build()
    build('F')
