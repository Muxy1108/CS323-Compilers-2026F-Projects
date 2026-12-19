package impl;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.StringJoiner;
import java.util.regex.Pattern;

/**
 * 维护单个函数的控制流图（CFG），并在输出 LLVM IR 前将符合条件的局部变量提升为 SSA 值。
 * 提升范围限于通过原始指针直接读写的私有 i32 栈槽。
 */
final class FunctionIR {
    // 匹配生成器分配的临时值，用于输出前替换读取结果。
    private static final Pattern TEMP = Pattern.compile("%v[0-9]+");

    // slot 记录指令所属的可跟踪栈槽，普通指令的 slot 为 null。
    private record Instruction(String text, Slot slot) {}

    /** 保存一个基本块的指令、前驱和局部数据流状态。 */
    private static final class Block {
        final String label;
        // 发射顺序。前向跳转可以先创建块，此时 index 仍为 -1。
        int index = -1;
        // 当前块中每个栈槽最近一次写入或读取所得的值。
        final Map<Slot, String> available = new LinkedHashMap<>();
        // 每个栈槽最后一次写入在指令列表中的位置。
        final Map<Slot, Integer> stores = new LinkedHashMap<>();
        final List<Block> predecessors = new ArrayList<>();
        final List<Instruction> instructions = new ArrayList<>();
        final List<Phi> phis = new ArrayList<>();

        Block(String label) {
            this.label = label;
        }
    }

    // phi 节点按实际进入当前块的前驱选择对应的 SSA 值。
    private record Phi(String name, Map<Block, String> inputs) {}

    /** 收集某个栈槽的跨块读写信息，供 SSA 提升阶段使用。 */
    private static final class Slot {
        // 各块退出时最后一次写入的值，以及各块入口处需要的合流值。
        final Map<Block, String> lastStore = new LinkedHashMap<>();
        final Map<Block, String> incoming = new LinkedHashMap<>();
        // 尚未在块内转发的 load 结果及其候选 SSA 替代值。
        final Map<String, String> loads = new LinkedHashMap<>();
        boolean keepInMemory;
        boolean promoted;
    }

    // labels 用于查找前向目标，blocks 保留已发射基本块的输出顺序。
    private final Map<String, Block> labels = new LinkedHashMap<>();
    private final List<Block> blocks = new ArrayList<>();
    private final Map<String, Slot> slots = new LinkedHashMap<>();
    private final List<Instruction> allocations = new ArrayList<>(); // 统一放在入口块的分配指令。
    private final Map<String, String> aliases = new LinkedHashMap<>(); // 临时值或 phi 到等价值的替换关系。
    private Block current;
    private int nextPhi;

    /** 开始发射基本块，复用跳转目标创建的占位块。 */
    void begin(String label) {
        current = labels.computeIfAbsent(label, Block::new);
        current.index = blocks.size();
        blocks.add(current);
    }

    /** 记录从当前块到目标块的边，并在遇到跨块循环回边时评估提升成本。 */
    void edge(String target) {
        Block destination = labels.computeIfAbsent(target, Block::new);
        destination.predecessors.add(current);
        if (destination.index >= 0 && destination != current) {
            // 结构化 while 的回边围成一段连续发射的基本块。
            // 在 -O0 下，跨多个循环块的值可能在块边界反复溢出到栈上。
            var uses = new LinkedHashMap<Slot, Integer>();
            var writes = new LinkedHashMap<Slot, Integer>();
            for (Block block : blocks.subList(destination.index, blocks.size())) {
                block.available.keySet().forEach(slot -> uses.merge(slot, 1, Integer::sum));
                block.stores.keySet().forEach(slot -> writes.merge(slot, 1, Integer::sum));
            }
            // 循环变量在多个块中写入时可能需要多路值合并。即使只有一个写入块，
            // 若至少四个块记录了该槽的可用值，也按启发式保留栈槽，例如短路条件中的变量。
            writes.forEach((slot, count) -> {
                // 若循环头先定义变量且无需读取入口值，则该值无需跨这条回边传递。
                if (!destination.stores.containsKey(slot) || slot.incoming.containsKey(destination)) {
                    slot.keepInMemory |= count > 1 || uses.get(slot) >= 4;
                }
            });
        }
    }

    /** 将普通 LLVM IR 指令追加到当前块。 */
    void instruction(String text) {
        current.instructions.add(new Instruction(text, null));
    }

    /** 登记入口块中的栈分配，并为 i32 分配建立读写跟踪。 */
    void allocate(String name, String type) {
        Slot slot = null;
        if (type.equals("i32")) {
            slot = new Slot();
            slots.put(name, slot);
        }
        allocations.add(new Instruction(name + " = alloca " + type, slot));
    }

    /** 记录写入及其值，移除同一块内已被覆盖的旧写入。 */
    void store(String pointer, String value, String text) {
        Slot slot = slots.get(pointer);
        if (slot != null) {
            slot.lastStore.put(current, value);
            current.available.put(slot, value);
            // 两次写入之间的读取已转发为 SSA 值，旧写入可以从指令列表中移除。
            Integer previous = current.stores.put(slot, current.instructions.size());
            if (previous != null) {
                current.instructions.set(previous, null);
            }
        }
        current.instructions.add(new Instruction(text, slot));
    }

    /** 优先复用块内已有的值，否则保留读取并登记跨块取值需求。 */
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

    /** 为某个块需要的栈槽入口值分配或复用候选 phi 名称。 */
    private String incoming(Slot slot, Block block) {
        return slot.incoming.computeIfAbsent(block, ignored -> "%merge" + nextPhi++);
    }

    /** 反向追踪栈槽的到达定义，成功时用 SSA 值和 phi 替代栈访问。 */
    private void promote(Slot slot) {
        if (slot.keepInMemory) {
            return;
        }
        // 只从需要前驱值的读取开始回溯。经过循环回边前先占用合流值的名称，
        // 这样可以引用尚未处理的 phi 并处理变量循环依赖。
        var pending = new ArrayDeque<>(slot.incoming.keySet());
        var candidates = new LinkedHashMap<Block, Phi>();
        while (!pending.isEmpty()) {
            Block block = pending.removeFirst();
            if (block.predecessors.isEmpty()) {
                return; // 有路径可能在初始化前读取，保留该栈槽的内存访问。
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

    /** 沿别名链找到最终值，并缓存解析结果。 */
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

    /** 忽略自引用后，若所有输入均为同一个值，则直接使用该值。 */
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

    /** 从仍保留的指令沿 phi 输入追踪使用关系，删除无用的合流节点。 */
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

    /** 输出仍需保留的指令，并把操作数替换为最终 SSA 值。 */
    private void writeInstructions(StringBuilder out, List<Instruction> instructions) {
        for (Instruction instruction : instructions) {
            if (instruction != null && (instruction.slot == null || !instruction.slot.promoted)) {
                String text = TEMP.matcher(instruction.text).replaceAll(match -> resolve(match.group()));
                out.append("  ").append(text).append('\n');
            }
        }
    }

    /** 提升局部变量，简化 phi，再按基本块顺序输出函数体。 */
    void writeTo(StringBuilder out) {
        slots.values().forEach(this::promote);
        boolean changed;
        // 重复消除平凡 phi 和同块中前驱、输入完全相同的 phi，直到没有变化。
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
