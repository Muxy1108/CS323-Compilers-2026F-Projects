from pathlib import Path
f=Path('A2/src/main/java/impl/ScalarOptimizer.java')
s=f.read_text().replace('body.size() > 14','body.size() > 36')
a=s.index('            String arrayBase =',s.index('private void versionAffine'))
b=s.index('            applied++;',a)
s=s[:a]+'''            if (start > 1000000 || !availableAt(limit, loop.preheader, dominators, definitions)
                    || !canCloneLoopExit(loop, exit, body)) continue;
            var streams = new ArrayList<AddressInduction>();
            var checks = new LinkedHashSet<String>();
            boolean secondary = false;
            for (IrInstruction gep : body) {
                if (!offsetArrayIndex(gep) || !gep.operands.get(2).type().text().equals("i32")
                        || !"i32".equals(arrayElementType(gep.type.text()))
                        || !availableAt(gep.operands.get(0).value(), loop.preheader, dominators, definitions)) continue;
                String index = gep.operands.get(2).value();
                AffineIndex x = affineIndex(index, loop.header, definitions);
                if (x == null || x.offset < -1000000 || x.offset > 1000000) continue;
                IrInstruction phi = definitions.get(x.phi).instruction;
                String first = null, back = null;
                for (var input : phi.phiInputs) {
                    if (input.predecessor().equals(loop.preheader)) first = input.value().value();
                    if (input.predecessor().equals(loop.header)) back = input.value().value();
                }
                if (first == null || back == null || phi.phiInputs.size() != 2) continue;
                AffineIndex delta = affineIndex(back, loop.header, definitions);
                if (delta == null || !delta.phi.equals(x.phi) || delta.offset == 0
                        || delta.offset < -64 || delta.offset > 64) continue;
                long length = Long.parseLong(gep.type.text().split(" ")[0].substring(1));
                if (length > 1000000) continue;
                // Entered with start < limit. k = limit-start-1. Restrict k and
                // the unshifted first value before relying on endpoint arithmetic.
                // Failed guards may wrap in plain LLVM arithmetic, never poison.
                long low = -x.offset, high = length - 1 - x.offset;
                boolean primary = x.phi.equals(update.phi);
                if (primary) {
                    if (start < low || start > high) continue;
                    checks.add("icmp sle i32 " + limit + ", " + (high + 1));
                } else {
                    secondary = true;
                    checks.add("icmp sge i32 " + first + ", " + low);
                    checks.add("icmp sle i32 " + first + ", " + high);
                    checks.add("icmp " + (delta.offset < 0 ? "sge" : "sle") + " i32 @END@, "
                            + (delta.offset < 0 ? low : high) + ":" + first + ":" + delta.offset);
                }
                streams.add(new AddressInduction(gep, index, first, x.offset, delta.offset,
                        "i32", primary ? limit : null));
            }
            if (!secondary || streams.stream().noneMatch(x -> x.pointerLimit != null)) continue;
            cloneOffsetLoop(loop, exit, limit, start, checks, streams);
'''+s[b:]
s=s.replace('String limit, long safeLimit)', 'String limit, int start, Set<String> checks, List<AddressInduction> streams)')
a=s.index('        blocks.put(dispatch')
b=s.index('        blocks.put(fastEntry',a)
s=s[:a]+'''        var guards = new ArrayList<IrInstruction>();
        // A primary stream bounds limit <= 2 million, so even the last
        // latch update fits i32 for all accepted strides.
        String k = "%v" + next++;
        guards.add(IrInstruction.parse(k + " = sub i32 " + limit + ", " + (start + 1)));
        String all = null;
        for (String condition : checks) {
            String[] parts = condition.split(":");
            String expr = parts[0];
            if (parts.length > 1) {
                String distance = "%v" + next++;
                String end = "%v" + next++;
                guards.add(IrInstruction.parse(distance + " = mul i32 " + k + ", " + parts[2]));
                guards.add(IrInstruction.parse(end + " = add i32 " + parts[1] + ", " + distance));
                expr = expr.replace("@END@", end);
            }
            String flag = "%v" + next++;
            guards.add(IrInstruction.parse(flag + " = " + expr));
            if (all != null) {
                String both = "%v" + next++;
                guards.add(IrInstruction.parse(both + " = and i1 " + all + ", " + flag));
                flag = both;
            }
            all = flag;
        }
        guards.add(IrInstruction.parse("br i1 " + all + ", label %" + fastEntry + ", label %" + loop.header));
        blocks.put(dispatch, guards);
'''+s[b:]
s=s.replace('        blocks.put(fast, cloned);','''        blocks.put(fast, cloned);
        var candidates = new ArrayList<AddressInduction>();
        for (var stream : streams) {
            candidates.add(new AddressInduction(cloned.get(original.indexOf(stream.address)),
                    values.get(stream.indexValue), stream.initialIndex, stream.offset,
                    stream.step, "i32", stream.pointerLimit));
        }
        applyAddressInduction(new LoopInfo(fast, fast, Set.of(fast), fastEntry), candidates);''')
f.write_text(s)
