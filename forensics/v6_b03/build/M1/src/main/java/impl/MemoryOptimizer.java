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
        return module;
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

    private final class Function {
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
