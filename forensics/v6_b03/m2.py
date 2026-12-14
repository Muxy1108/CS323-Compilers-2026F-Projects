from pathlib import Path
d=Path('M2/src/main/java/impl')
p=d/'ScalarOptimizer.java'
s=p.read_text().replace('    private String removeDeadDefinitions()', '''    static String cleanMemoryResult(Map<String, List<IrInstruction>> blocks) {
        var pass = new ScalarOptimizer();
        pass.blocks.putAll(blocks);
        return pass.removeDeadDefinitions();
    }

    private String removeDeadDefinitions()''')
p.write_text(s)
p=d/'MemoryOptimizer.java'
s=p.read_text().replace('        return module;','''        return FUNCTION.matcher(module).replaceAll(match -> {
            Function fn = functions.get(match.group(1));
            String body = fn.transform();
            if (body == null) return Matcher.quoteReplacement(match.group());
            return Matcher.quoteReplacement(match.group().substring(0, match.start(2) - match.start())
                    + body + "}");
        });''')
a=s.index('        Location locate(')
s=s[:a]+'''        final Map<String, String> substitutions = new HashMap<>();
        final Set<IrInstruction> removed = Collections.newSetFromMap(new IdentityHashMap<>());

        String transform() {
            if (enabled("m2")) forward();
            if (removed.isEmpty()) return null;
            for (var block : blocks.values()) {
                block.removeIf(removed::contains);
                block.replaceAll(i -> i.withRhs(VALUE.matcher(i.rhs).replaceAll(m ->
                        Matcher.quoteReplacement(substitutions.getOrDefault(m.group(), m.group())))));
            }
            return ScalarOptimizer.cleanMemoryResult(blocks);
        }

        // Intersect by store identity, not by value. If any predecessor is
        // unvisited (including a backedge), start with no available stores.
        void forward() {
            var incoming = new HashMap<String, List<String>>();
            blocks.forEach((label, body) -> {
                for (String target : body.get(body.size() - 1).successors)
                    incoming.computeIfAbsent(target, k -> new ArrayList<>()).add(label);
            });
            var out = new HashMap<String, Map<Location, IrInstruction>>();
            blocks.forEach((label, body) -> {
                var live = new HashMap<Location, IrInstruction>();
                boolean first = true;
                for (String pred : incoming.getOrDefault(label, List.of())) {
                    var previous = out.getOrDefault(pred, Map.of());
                    if (first) live.putAll(previous);
                    else live.entrySet().removeIf(e -> previous.get(e.getKey()) != e.getValue());
                    first = false;
                }
                for (var i : body) {
                    Location loc = locations.get(i);
                    switch (i.opcode) {
                        case STORE -> {
                            live.keySet().removeIf(loc::overlaps);
                            if (loc.bytes == 4 && loc.type.equals("i32")) live.put(loc, i);
                        }
                        case LOAD -> {
                            var store = live.get(loc);
                            if (store != null) {
                                String value = store.operands.get(0).value();
                                substitutions.put(i.result, substitutions.getOrDefault(value, value));
                                removed.add(i);
                            }
                        }
                        case CALL, OTHER -> live.clear();
                        default -> { }
                    }
                }
                out.put(label, live);
            });
        }

'''+s[a:]
p.write_text(s)
