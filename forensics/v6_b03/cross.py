from pathlib import Path
p=Path('M3/src/main/java/impl/MemoryOptimizer.java')
s=p.read_text().replace('if (enabled("local")) localDse();','if (enabled("local") || enabled("cross")) eliminateStores();')
a=s.index('        void localDse()')
b=s.index('        Location locate(',a)
s=s[:a]+'''        void eliminateStores() {
            var must = new HashMap<String, Set<Location>>();
            var labels = new ArrayList<>(blocks.keySet());
            Collections.reverse(labels);
            for (String label : labels) {
                var body = blocks.get(label);
                var local = new HashSet<Location>();
                var across = new HashSet<Location>();
                // No optimistic fixed point. Unprocessed successors carry no
                // proof and a cycle alone cannot justify an overwrite.
                if (enabled("cross")) {
                    boolean first = true;
                    for (String next : body.get(body.size() - 1).successors) {
                        var nextKills = must.getOrDefault(next, Set.of());
                        if (first) across.addAll(nextKills);
                        else across.retainAll(nextKills);
                        first = false;
                    }
                }
                for (int n = body.size() - 1; n >= 0; n--) {
                    var i = body.get(n);
                    if (removed.contains(i)) continue;
                    var loc = locations.get(i);
                    switch (i.opcode) {
                        case STORE -> {
                            if (loc.bytes == 4 && loc.type.equals("i32")) {
                                if (across.contains(loc) || enabled("local") && local.contains(loc))
                                    removed.add(i);
                                local.add(loc);
                            }
                        }
                        case LOAD -> {
                            local.removeIf(loc::overlaps);
                            across.removeIf(loc::overlaps);
                        }
                        case CALL, OTHER -> {
                            local.clear();
                            across.clear();
                        }
                        default -> { }
                    }
                }
                // Only fixed offsets on globals or entry allocations survive
                // an edge. Never carry pointer-PHI equality across iterations.
                local.removeIf(loc -> {
                    Address a = loc.address;
                    return !a.identity.equals(a.root)
                            || !(a.root.startsWith("@") || "entry".equals(owner.get(a.root)));
                });
                across.addAll(local);
                must.put(label, across);
            }
        }

'''+s[b:]
p.write_text(s)
