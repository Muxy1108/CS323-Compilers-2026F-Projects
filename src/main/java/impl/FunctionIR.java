package impl;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.StringJoiner;
import java.util.regex.Pattern;

// Function-local CFG. Only direct accesses to private i32 slots can be promoted.
final class FunctionIR {
    private static final Pattern TEMP = Pattern.compile("%v[0-9]+");

    private record Instruction(String text, Slot slot) {}

    private static final class Block {
        final String label;
        int index = -1;
        final Map<Slot, String> available = new LinkedHashMap<>();
        final Map<Slot, Integer> stores = new LinkedHashMap<>();
        final List<Block> predecessors = new ArrayList<>();
        final List<Instruction> instructions = new ArrayList<>();
        final List<Phi> phis = new ArrayList<>();

        Block(String label) {
            this.label = label;
        }
    }

    private record Phi(String name, Map<Block, String> inputs) {}

    private static final class Slot {
        final Map<Block, String> lastStore = new LinkedHashMap<>();
        final Map<Block, String> incoming = new LinkedHashMap<>();
        final Map<String, String> loads = new LinkedHashMap<>();
        boolean keepInMemory;
        boolean promoted;
    }

    private final Map<String, Block> labels = new LinkedHashMap<>();
    private final List<Block> blocks = new ArrayList<>();
    private final Map<String, Slot> slots = new LinkedHashMap<>();
    private final List<Instruction> allocations = new ArrayList<>();
    private final Map<String, String> aliases = new LinkedHashMap<>();
    private Block current;
    private int nextPhi;

    void begin(String label) {
        current = labels.computeIfAbsent(label, Block::new);
        current.index = blocks.size();
        blocks.add(current);
    }

    void edge(String target) {
        Block destination = labels.computeIfAbsent(target, Block::new);
        destination.predecessors.add(current);
        if (destination.index >= 0 && destination != current) {
            // Structured while back edges close a contiguous range of emitted blocks.
            // At -O0 a value used across several loop blocks can spill at each boundary.
            var uses = new LinkedHashMap<Slot, Integer>();
            var writes = new LinkedHashMap<Slot, Integer>();
            for (Block block : blocks.subList(destination.index, blocks.size())) {
                block.available.keySet().forEach(slot -> uses.merge(slot, 1, Integer::sum));
                block.stores.keySet().forEach(slot -> writes.merge(slot, 1, Integer::sum));
            }
            // Multiple definitions need branch merges. A single update is usually
            // cheap unless the value crosses many blocks, e.g. short-circuit tests.
            writes.forEach((slot, count) -> {
                // A fresh value defined at the header does not cross this back edge.
                if (!destination.stores.containsKey(slot) || slot.incoming.containsKey(destination)) {
                    slot.keepInMemory |= count > 1 || uses.get(slot) >= 4;
                }
            });
        }
    }

    void instruction(String text) {
        current.instructions.add(new Instruction(text, null));
    }

    int instructionCount(String label) {
        Block block = labels.get(label);
        return block == null ? -1 : block.instructions.size();
    }

    void replaceInstruction(String label, int index, String text) {
        Block block = labels.get(label);
        if (block == null || index < 0 || index >= block.instructions.size()) {
            throw new IllegalArgumentException("Invalid block instruction " + label + ":" + index);
        }
        block.instructions.set(index, new Instruction(text, null));
    }

    void allocate(String name, String type) {
        Slot slot = null;
        if (type.equals("i32")) {
            slot = new Slot();
            slots.put(name, slot);
        }
        allocations.add(new Instruction(name + " = alloca " + type, slot));
    }

    void store(String pointer, String value, String text) {
        Slot slot = slots.get(pointer);
        if (slot != null) {
            slot.lastStore.put(current, value);
            current.available.put(slot, value);
            // Every intervening read has already been forwarded from this private slot.
            Integer previous = current.stores.put(slot, current.instructions.size());
            if (previous != null) {
                current.instructions.set(previous, null);
            }
        }
        current.instructions.add(new Instruction(text, slot));
    }

    void load(String pointer, String name, String text) {
        Slot slot = slots.get(pointer);
        if (slot != null) {
            String value = current.available.putIfAbsent(slot, name);
            if (value != null) {
                aliases.put(name, value);
                return;
            }
            slot.loads.put(name, incoming(slot, current));
        }
        current.instructions.add(new Instruction(text, slot));
    }

    private String incoming(Slot slot, Block block) {
        return slot.incoming.computeIfAbsent(block, ignored -> "%merge" + nextPhi++);
    }

    private void promote(Slot slot) {
        if (slot.keepInMemory) {
            return;
        }
        // Work backwards only from reads that need a value from a predecessor.
        // Reserve each name before following back edges, including cyclic swaps.
        var pending = new ArrayDeque<>(slot.incoming.keySet());
        var candidates = new LinkedHashMap<Block, Phi>();
        while (!pending.isEmpty()) {
            Block block = pending.removeFirst();
            if (block.predecessors.isEmpty()) {
                return; // A read can precede initialization. Keep the original memory operations.
            }
            var inputs = new LinkedHashMap<Block, String>();
            for (Block predecessor : block.predecessors) {
                String value = slot.lastStore.get(predecessor);
                if (value == null) {
                    if (!slot.incoming.containsKey(predecessor)) {
                        pending.addLast(predecessor);
                    }
                    value = incoming(slot, predecessor);
                }
                inputs.put(predecessor, value);
            }
            candidates.put(block, new Phi(slot.incoming.get(block), inputs));
        }
        slot.promoted = true;
        aliases.putAll(slot.loads);
        candidates.forEach((block, phi) -> block.phis.add(phi));
    }

    private String resolve(String value) {
        String result = value;
        while (aliases.containsKey(result)) {
            result = aliases.get(result);
        }
        if (!value.equals(result)) {
            aliases.put(value, result);
        }
        return result;
    }

    private boolean simplify(Phi phi) {
        String unique = null;
        for (String input : phi.inputs.values()) {
            String value = resolve(input);
            if (value.equals(phi.name)) {
                continue;
            }
            if (unique != null && !unique.equals(value)) {
                return false;
            }
            unique = value;
        }
        if (unique == null) {
            return false;
        }
        aliases.put(phi.name, unique);
        return true;
    }

    private void removeDeadPhis() {
        var definitions = new LinkedHashMap<String, Phi>();
        var pending = new ArrayDeque<String>();
        for (Block block : blocks) {
            for (Phi phi : block.phis) {
                definitions.put(phi.name, phi);
            }
            for (Instruction instruction : block.instructions) {
                if (instruction == null || (instruction.slot != null && instruction.slot.promoted)) {
                    continue;
                }
                var matcher = TEMP.matcher(instruction.text);
                while (matcher.find()) {
                    String value = resolve(matcher.group());
                    if (value.startsWith("%merge")) {
                        pending.add(value);
                    }
                }
            }
        }
        var live = new HashSet<String>();
        while (!pending.isEmpty()) {
            String name = pending.removeFirst();
            Phi phi = definitions.get(name);
            if (phi != null && live.add(name)) {
                phi.inputs.values().forEach(input -> pending.add(resolve(input)));
            }
        }
        for (Block block : blocks) {
            block.phis.removeIf(phi -> !live.contains(phi.name));
        }
    }

    private void writeInstructions(StringBuilder out, List<Instruction> instructions) {
        for (Instruction instruction : instructions) {
            if (instruction != null && (instruction.slot == null || !instruction.slot.promoted)) {
                String text = TEMP.matcher(instruction.text).replaceAll(match -> resolve(match.group()));
                out.append("  ").append(text).append('\n');
            }
        }
    }

    void writeTo(StringBuilder out) {
        slots.values().forEach(this::promote);
        boolean changed;
        do {
            changed = false;
            for (Block block : blocks) {
                var equivalent = new LinkedHashMap<Map<Block, String>, String>();
                changed |= block.phis.removeIf(phi -> {
                    if (simplify(phi)) {
                        return true;
                    }
                    phi.inputs.replaceAll((pred, input) -> resolve(input));
                    String existing = equivalent.putIfAbsent(phi.inputs, phi.name);
                    if (existing == null) {
                        return false;
                    }
                    aliases.put(phi.name, existing);
                    return true;
                });
            }
        } while (changed);
        removeDeadPhis();

        for (Block block : blocks) {
            out.append(block.label).append(":\n");
            if (block.label.equals("entry")) {
                writeInstructions(out, allocations);
            }
            for (Phi phi : block.phis) {
                var inputs = new StringJoiner(", ");
                phi.inputs.forEach((pred, value) ->
                        inputs.add("[ " + resolve(value) + ", %" + pred.label + " ]"));
                out.append("  ").append(phi.name).append(" = phi i32 ").append(inputs).append('\n');
            }
            writeInstructions(out, block.instructions);
        }
    }
}
