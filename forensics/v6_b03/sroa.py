from pathlib import Path
p=Path('M5/src/main/java/impl/MemoryOptimizer.java')
s=p.read_text().replace('            if (removed.isEmpty())','''            if (enabled("sroa")) {
                for (var i : defs.values()) {
                    if (i.opcode == ALLOCA && fields.containsKey(i.type.text())) promoteFields(i);
                }
            }
            if (removed.isEmpty())''')
a=s.index('        Location locate(')
s=s[:a]+'''        // Promote direct i32 fields independently. Never speculate an
        // incoming field value or construct a PHI at a join.
        void promoteFields(IrInstruction allocation) {
            String root = allocation.result;
            var types = fields.get(allocation.type.text());
            var pointers = new HashMap<String, Integer>();
            for (var i : defs.values()) {
                if (i.opcode != GEP || !i.operands.get(0).value().equals(root)) continue;
                if (!i.type.equals(allocation.type) || i.operands.size() != 3
                        || !i.operands.get(1).value().equals("0")) return;
                String index = i.operands.get(2).value();
                if (!index.matches("[0-9]{1,9}")) return;
                int field = Integer.parseInt(index);
                if (field >= types.size() || !types.get(field).equals("i32")) return;
                pointers.put(i.result, field);
            }
            var blocked = new HashSet<Integer>();
            var access = new IdentityHashMap<IrInstruction, Integer>();
            var values = new HashMap<String, String>();
            for (var body : blocks.values()) {
                var current = new HashMap<Integer, String>();
                for (var i : body) {
                    if (removed.contains(i)) continue;
                    var names = VALUE.matcher(i.rhs);
                    while (names.find()) {
                        String ptr = names.group();
                        if (ptr.equals(root) && (i.opcode != GEP || !pointers.containsKey(i.result)))
                            return;
                        Integer field = pointers.get(ptr);
                        if (field == null) continue;
                        if ((i.opcode != LOAD && i.opcode != STORE)
                                || !i.type.text().equals("i32")
                                || !i.operands.get(i.opcode == LOAD ? 0 : 1).value().equals(ptr))
                            return;
                        access.put(i, field);
                        if (i.opcode == STORE) current.put(field, i.operands.get(0).value());
                        else if (current.containsKey(field)) values.put(i.result, current.get(field));
                        else blocked.add(field);
                    }
                }
            }
            access.forEach((i, field) -> {
                if (blocked.contains(field)) return;
                if (i.opcode == LOAD) substitutions.put(i.result, values.get(i.result));
                removed.add(i);
            });
            if (blocked.isEmpty()) removed.add(allocation);
        }

'''+s[a:]
p.write_text(s)
