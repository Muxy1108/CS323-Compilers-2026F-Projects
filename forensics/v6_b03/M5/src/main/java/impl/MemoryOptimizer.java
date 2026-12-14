package impl;

import java.util.*;
import java.util.regex.*;
import static impl.IrInstruction.Opcode.*;

/** Late memory passes over the SPL subset (no volatile or atomic operations). */
final class MemoryOptimizer {
    private static final Pattern FUNCTION = Pattern.compile("(?ms)^define [^\\n]*?(@[^ (]+)\\([^\\n]*\\) \\{\\n(.*?)^}");
    private static final Pattern STRUCT = Pattern.compile("(?m)^(%struct\\.\\w+) = type \\{ (.*?) }$");
    private static final Pattern ARRAY = Pattern.compile("\\[(\\d+) x (.*)]");
    private static final Pattern VALUE = Pattern.compile("%[a-zA-Z_][a-zA-Z0-9_.]*");
    private final Map<String, List<String>> fields = new HashMap<>();
    private final Map<String, Function> functions = new LinkedHashMap<>();

    private static boolean enabled(String name) {
        return Boolean.parseBoolean(System.getProperty("v6." + name, "true"));
    }

    static String optimize(String module) {
        if (!enabled("m1")) return module;
        return new MemoryOptimizer().run(module);
    }

    private String run(String module) {
        STRUCT.matcher(module).results().forEach(m ->
                fields.put(m.group(1), List.of(m.group(2).split(", "))));
        FUNCTION.matcher(module).results().forEach(m ->
                functions.put(m.group(1), new Function(m.group(2))));
        return FUNCTION.matcher(module).replaceAll(match -> {
            Function fn = functions.get(match.group(1));
            String body = fn.transform();
            if (body == null) return Matcher.quoteReplacement(match.group());
            return Matcher.quoteReplacement(match.group().substring(0, match.start(2) - match.start())
                    + body + "}");
        });
    }

    // All SPL aggregates consist exclusively of aligned i32 leaves.
    private long size(String type) {
        if (type.equals("i32")) return 4;
        Matcher array = ARRAY.matcher(type);
        if (array.matches()) {
            return Math.multiplyExact(Long.parseLong(array.group(1)), size(array.group(2)));
        }
        var members = fields.get(type);
        if (members == null) throw new IllegalArgumentException(type);
        long total = 0;
        for (String field : members) total = Math.addExact(total, size(field));
        return total;
    }

    private record Address(String root, String identity, long offset) {
        Address plus(long bytes) {
            return new Address(root, identity, Math.addExact(offset, bytes));
        }
    }

    private record Location(Address address, long bytes, String type) {
        boolean overlaps(Location other) {
            Address a = address, b = other.address;
            if (a.root == null || b.root == null) return true;
            if (!a.root.equals(b.root)) return false;
            if (!a.identity.equals(b.identity) || bytes <= 0 || other.bytes <= 0) return true;
            return a.offset < b.offset + other.bytes && b.offset < a.offset + bytes;
        }
    }

    // A summary lists externally visible written roots. UNKNOWN also breaks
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

        final Map<String, List<IrInstruction>> blocks = new LinkedHashMap<>();
        final Map<String, IrInstruction> defs = new HashMap<>();
        final Map<String, String> owner = new HashMap<>();
        final Map<IrInstruction, Location> locations = new IdentityHashMap<>();

        Function(String body) {
            String label = null;
            for (String line : body.split("\n")) {
                line = line.strip();
                if (line.isEmpty()) continue;
                if (line.endsWith(":")) {
                    label = line.substring(0, line.length() - 1);
                    blocks.put(label, new ArrayList<>());
                    continue;
                }
                var i = IrInstruction.parse(line);
                blocks.get(label).add(i);
                if (i.result != null) {
                    defs.put(i.result, i);
                    owner.put(i.result, label);
                }
            }
            for (var block : blocks.values()) for (var i : block) {
                if (i.opcode == LOAD || i.opcode == STORE) locations.put(i, locate(i));
            }
        }

        final Map<String, String> substitutions = new HashMap<>();
        final Set<IrInstruction> removed = Collections.newSetFromMap(new IdentityHashMap<>());

        String transform() {
            if (enabled("m2")) forward();
            if (enabled("local") || enabled("cross")) eliminateStores();
            if (enabled("sroa")) {
                for (var i : defs.values()) {
                    if (i.opcode == ALLOCA && fields.containsKey(i.type.text())) promoteFields(i);
                }
            }
            if (removed.isEmpty()) return null;
            // LLVM block order need not be dominance order.
            substitutions.replaceAll((key, value) -> {
                while (substitutions.containsKey(value)) value = substitutions.get(value);
                return value;
            });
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
            // Avoid rewriting already hoisted values in loop bodies. At -O0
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
                            if (store != null && !hoisted.contains(i.result)) {
                                String value = store.operands.get(0).value();
                                substitutions.put(i.result, substitutions.getOrDefault(value, value));
                                removed.add(i);
                            }
                        }
                        case CALL -> {
                            var writes = enabled("effects") ? callWrites(i) : UNKNOWN;
                            if (writes == UNKNOWN || writes.stream().anyMatch(r -> r.startsWith("%arg")))
                                live.clear();
                            else if (!writes.isEmpty())
                                live.keySet().removeIf(l -> l.address.root == null
                                        || writes.contains(l.address.root));
                        }
                        case OTHER -> live.clear();
                        default -> { }
                    }
                }
                out.put(label, live);
            });
        }

        // Backward must-overwrites. A call can observe even a private-looking
        // value, so read-only summaries never authorize deletion across calls.
        void eliminateStores() {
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

        // Promote direct i32 fields independently. Never speculate an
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

        Location locate(IrInstruction i) {
            String type = i.type.text();
            String ptr = i.operands.get(i.opcode == LOAD ? 0 : 1).value();
            try {
                Address a = address(ptr, new HashSet<>());
                long bytes = size(type);
                Math.addExact(a.offset, bytes);
                return new Location(a, bytes, type);
            } catch (ArithmeticException | IllegalArgumentException ex) {
                return new Location(new Address(null, ptr, 0), 0, type);
            }
        }

        Address address(String ptr, Set<String> path) {
            var i = defs.get(ptr);
            if (ptr.startsWith("@") || i != null && i.opcode == ALLOCA)
                return new Address(ptr, ptr, 0);
            if (i == null || !path.add(ptr)) return new Address(null, ptr, 0);
            if (i.opcode == PHI && i.type.pointer()) return stream(i, path);
            if (i.opcode != GEP) return new Address(null, ptr, 0);
            Address base = address(i.operands.get(0).value(), path);
            if (base.root == null) return new Address(null, ptr, 0);
            String type = i.type.text();
            long offset = 0;
            for (int n = 1; n < i.operands.size(); n++) {
                var operand = i.operands.get(n);
                if (!operand.type().text().equals("i32") || !operand.value().matches("-?[0-9]+"))
                    return new Address(base.root, ptr, 0);
                int index = Integer.parseInt(operand.value());
                if (n > 1) {
                    Matcher array = ARRAY.matcher(type);
                    if (array.matches()) {
                        type = array.group(2);
                    } else {
                        var members = fields.get(type);
                        if (members == null || index < 0 || index >= members.size())
                            return new Address(base.root, ptr, 0);
                        for (int j = 0; j < index; j++)
                            offset = Math.addExact(offset, size(members.get(j)));
                        type = members.get(index);
                        continue;
                    }
                }
                offset = Math.addExact(offset, Math.multiplyExact(size(type), index));
            }
            return base.plus(offset);
        }

        // Two self-loop pointer PHIs are equal at the same program point only
        // when their entry SSA value and constant GEP update are identical.
        Address stream(IrInstruction phi, Set<String> path) {
            String block = owner.get(phi.result);
            var unknown = new Address(null, phi.result, 0);
            if (phi.phiInputs.size() != 2) return unknown;
            var back = phi.phiInputs.get(0);
            var seed = phi.phiInputs.get(1);
            if (seed.predecessor().equals(block)) {
                var temp = seed;
                seed = back;
                back = temp;
            }
            if (!back.predecessor().equals(block) || seed.predecessor().equals(block)) return unknown;
            var step = defs.get(back.value().value());
            if (step == null || step.opcode != GEP || step.operands.size() != 2
                    || !step.operands.get(0).value().equals(phi.result)
                    || !step.operands.get(1).value().matches("-?[0-9]+")) return unknown;
            String initial = seed.value().value();
            Address start = address(initial, path);
            if (start.root == null) return unknown;
            return new Address(start.root, block + ":" + initial + ":" + step.type.text()
                    + ":" + step.operands.get(1), 0);
        }
    }
}
