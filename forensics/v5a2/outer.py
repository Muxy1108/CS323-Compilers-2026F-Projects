from pathlib import Path
p=Path('A2/src/main/java/impl/ScalarOptimizer.java')
s=p.read_text()
a=s.index('            cloneOffsetLoop(')
b=s.index('            applied++;',a)
s=s[:a]+'''            if (!availableAt(limit, "entry", dominators, definitions)
                    || streams.stream().anyMatch(x -> !availableAt(x.initialIndex, "entry", dominators, definitions))
                    || blocks.size() > 12 || blocks.values().stream().mapToInt(List::size).sum() > 140
                    || blocks.keySet().stream().anyMatch(label -> label.startsWith("slow."))) continue;
            cloneOffsetLoop(loop, limit, start, checks, streams);
'''+s[b:]
a=s.index('    private void cloneOffsetLoop(')
b=s.index('        var guards =',a)
s=s[:a]+'''    // Split once after the common entry. Keep the original entry test on
    // both paths and distinct reduction exits to avoid spills at -O0.
    private void cloneOffsetLoop(LoopInfo loop, String limit, int start,
                                 Set<String> checks, List<AddressInduction> streams) {
        int next = nextValueNumber();
'''+s[b:]
a=s.index('        // Only pure wrapping')
b=s.index('    private String removeDeadDefinitions()',a)
s=s[:a]+'''        var entry = blocks.get("entry");
        var branch = entry.remove(entry.size() - 1);
        var originals = new LinkedHashMap<>(blocks);
        originals.remove("entry");
        var names = new HashMap<String, String>();
        for (var body : originals.values()) {
            for (var i : body) if (i.result != null) names.put(i.result, "%v" + next++);
        }
        var labels = Pattern.compile("%([a-zA-Z_][a-zA-Z0-9_.]*)");
        java.util.function.UnaryOperator<String> slow = rhs -> labels.matcher(rhs).replaceAll(m ->
                originals.containsKey(m.group(1)) || m.group(1).equals("entry")
                        ? "%slow." + m.group(1) : m.group());
        entry.addAll(guards);
        entry.add(IrInstruction.parse("br i1 " + all + ", label %fast.entry, label %slow.entry"));
        blocks.clear();
        blocks.put("entry", entry);
        blocks.put("fast.entry", new ArrayList<>(List.of(branch)));
        blocks.putAll(originals);
        blocks.put("slow.entry", new ArrayList<>(List.of(IrInstruction.parse(slow.apply(branch.rhs)))));
        originals.forEach((label, body) -> {
            var copy = new ArrayList<IrInstruction>();
            for (var i : body) {
                String lhs = i.result == null ? "" : names.get(i.result) + " = ";
                copy.add(IrInstruction.parse(lhs + slow.apply(replaceNames(i.rhs, names))));
            }
            blocks.put("slow." + label, copy);
        });
        for (String target : branch.successors) rewritePhiPredecessor(target, "entry", Set.of("fast.entry"));
        applyAddressInduction(loop.preheader.equals("entry")
                ? new LoopInfo(loop.header, loop.latch, loop.blocks, "fast.entry") : loop, streams);
        hoistLoopInvariantExpressions();
    }

'''+s[b:]
p.write_text(s)
