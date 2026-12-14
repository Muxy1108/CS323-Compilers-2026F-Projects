from pathlib import Path
p=Path('M3L/src/main/java/impl/MemoryOptimizer.java')
s=p.read_text().replace('            if (removed.isEmpty())','''            if (enabled("local")) localDse();
            if (removed.isEmpty())''')
a=s.index('        Location locate(')
s=s[:a]+'''        // Backward must-overwrites. A call can observe even a private-looking
        // value, so read-only summaries never authorize deletion across calls.
        void localDse() {
            for (var body : blocks.values()) {
                var killed = new HashSet<Location>();
                for (int n = body.size() - 1; n >= 0; n--) {
                    var i = body.get(n);
                    if (removed.contains(i)) continue;
                    var loc = locations.get(i);
                    switch (i.opcode) {
                        case STORE -> {
                            if (loc.bytes == 4 && loc.type.equals("i32") && !killed.add(loc))
                                removed.add(i);
                        }
                        case LOAD -> killed.removeIf(loc::overlaps);
                        case CALL, OTHER -> killed.clear();
                        default -> { }
                    }
                }
            }
        }

'''+s[a:]
p.write_text(s)
