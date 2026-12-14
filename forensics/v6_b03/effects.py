from pathlib import Path
p=Path('M4/src/main/java/impl/MemoryOptimizer.java')
s=p.read_text().replace('    private final class Function {','''    // A summary lists externally visible written roots. UNKNOWN also breaks
    // recursive cycles, with no optimistic assumption about a recursive SCC.
    private static final Set<String> UNKNOWN = Set.of("*");
    private final Map<String, Set<String>> summaries = new HashMap<>();

    private Set<String> effects(String name) {
        if (summaries.containsKey(name)) return summaries.get(name);
        Function fn = functions.get(name);
        if (fn == null) return UNKNOWN;
        summaries.put(name, UNKNOWN);
        var writes = new HashSet<String>();
        for (var block : fn.blocks.values()) for (var i : block) {
            if (i.opcode == OTHER) return UNKNOWN;
            if (i.opcode == STORE) {
                String root = fn.writeRoot(i.operands.get(1).value());
                if (root == null) return UNKNOWN;
                writes.add(root);
            } else if (i.opcode == CALL) {
                var nested = fn.callWrites(i);
                if (nested == UNKNOWN) return UNKNOWN;
                writes.addAll(nested);
            }
        }
        writes.removeIf(root -> root.startsWith("%") && !root.startsWith("%arg"));
        summaries.put(name, writes);
        return writes;
    }

    private final class Function {
        String writeRoot(String ptr) {
            while (true) {
                if (ptr.startsWith("@") || ptr.matches("%arg[0-9]+")) return ptr;
                var i = defs.get(ptr);
                if (i == null) return null;
                if (i.opcode == ALLOCA) return ptr;
                if (i.opcode != GEP) return null;
                ptr = i.operands.get(0).value();
            }
        }

        Set<String> callWrites(IrInstruction call) {
            String callee = call.rhs.substring(call.rhs.indexOf('@'), call.rhs.indexOf('('));
            var summary = effects(callee);
            if (summary == UNKNOWN) return UNKNOWN;
            var roots = new HashSet<String>();
            for (String root : summary) {
                if (root.startsWith("%arg")) {
                    int index = Integer.parseInt(root.substring(4));
                    if (index >= call.operands.size() || !call.operands.get(index).type().pointer())
                        return UNKNOWN;
                    root = writeRoot(call.operands.get(index).value());
                    if (root == null) return UNKNOWN;
                }
                roots.add(root);
            }
            return roots;
        }
''').replace('                        case CALL, OTHER -> live.clear();','''                        case CALL -> {
                            var writes = enabled("effects") ? callWrites(i) : UNKNOWN;
                            if (writes == UNKNOWN || writes.stream().anyMatch(r -> r.startsWith("%arg")))
                                live.clear();
                            else if (!writes.isEmpty())
                                live.keySet().removeIf(l -> l.address.root == null
                                        || writes.contains(l.address.root));
                        }
                        case OTHER -> live.clear();''')
p.write_text(s)
