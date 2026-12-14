from pathlib import Path
p=Path('M2/src/main/java/impl/MemoryOptimizer.java')
s=p.read_text().replace('            for (var block : blocks.values()) {','''            // LLVM block order need not be dominance order.
            substitutions.replaceAll((key, value) -> {
                while (substitutions.containsKey(value)) value = substitutions.get(value);
                return value;
            });
            for (var block : blocks.values()) {''',1)
s=s.replace('            var incoming =', '''            // Avoid rewriting already hoisted values in loop bodies. At -O0
            // the change to the hot recurrence can outweigh a single cold load.
            var hoisted = new HashSet<String>();
            blocks.forEach((label, body) -> {
                if (body.get(0).opcode != PHI) return;
                for (var i : body) {
                    var uses = VALUE.matcher(i.rhs);
                    while (uses.find()) {
                        String value = uses.group();
                        if (!label.equals(owner.get(value))) hoisted.add(value);
                    }
                }
            });
            var incoming =''').replace('if (store != null) {','if (store != null && !hoisted.contains(i.result)) {')
p.write_text(s)
