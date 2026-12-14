from pathlib import Path
d=Path('B/src/main/java/impl')
p=d/'ScalarOptimizer.java'
s=p.read_text().replace('        var pass = new ScalarOptimizer();','''        return optimize(body, true);
    }

    static String cleanAfterInlining(String body) {
        return optimize(body, false);
    }

    private static String optimize(String body, boolean full) {
        var pass = new ScalarOptimizer();''',1).replace('        pass.promoteAggregateSlots();','        if (full) pass.promoteAggregateSlots();').replace('''            pass.hoistLoopInvariantExpressions();
            pass.versionAffineOffsetLoop();
            pass.strengthReduceLoopAddresses();''','''            if (full) {
                pass.hoistLoopInvariantExpressions();
                pass.versionAffineOffsetLoop();
                pass.strengthReduceLoopAddresses();
            }''')
p.write_text(s)
p=d/'FunctionInliner.java'
s=p.read_text().replace('import java.util.Map;', 'import java.util.Map;\nimport java.util.Set;\nimport java.util.HashSet;')
s=s.replace('        var output = new StringBuilder(prefix);','''        if (enabled("leaf")) inlineLeaves(functions);
        var output = new StringBuilder(prefix);''')
a=s.index('    private static Map<String, ModuleFunction> eligibleFunctions')
s=s[:a]+Path('leaf.java.txt').read_text()+s[a:]
p.write_text(s)
