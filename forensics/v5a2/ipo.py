from pathlib import Path
import shutil,sys
for v in sys.argv[1:]:
 p=Path(v)
 p.mkdir()
 shutil.copytree('E/src',p/'src')
 shutil.copy('E/Splc.g4',p)
 d=p/'src/main/java/impl'
 f=d/'FunctionInliner.java'
 s=f.read_text()
 if v=='Off':
  s=s.replace('return eligible;', 'return Map.of();')
 else:
  shutil.copy('B/src/main/java/impl/TailRecursionConverter.java',d)
  s=s.replace('        boolean changed;', '''        if (Boolean.parseBoolean(System.getProperty("spl.a2.tail", "TAIL"))) {
            functions.replaceAll((name, fn) -> fn.header().startsWith("define i32 ")
                    ? new ModuleFunction(fn.header(), TailRecursionConverter.convert(fn.header(), fn.body()))
                    : fn);
        }
        boolean changed;'''.replace('TAIL',str(v in ('T','IPO')).lower()))
  s=s.replace('            if (name.equals("@main0") || instructions.size() > MAX_INLINE_INSTRUCTIONS + 2','''            // Extra budget only for a call-free leaf with one direct use.
            int budget = MAX_INLINE_INSTRUCTIONS;
            if (instructions.size() > budget + 2 && instructions.size() <= 34
                    && Boolean.parseBoolean(System.getProperty("spl.a2.leaf", "LEAF"))
                    && !function.body().contains("call ")
                    && functions.values().stream().flatMap(fn -> fn.body().lines())
                            .filter(line -> line.contains(" " + name + "(")).limit(2).count() == 1) {
                budget = 32;
            }
            if (name.equals("@main0") || instructions.size() > budget + 2'''.replace('LEAF',str(v in ('S','IPO')).lower()))
 f.write_text(s)
