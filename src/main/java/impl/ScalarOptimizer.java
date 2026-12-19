package impl;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * 对 SPL 生成的 LLVM IR 子集执行单函数优化。
 * 每次优化单独维护一份基本块、数据流事实和可达边，最终重新输出函数体。
 */
final class ScalarOptimizer {
    // 匹配生成器命名的普通 SSA 临时值和合流值。
    private static final Pattern NAME = Pattern.compile("%(?:v|merge)[0-9]+\\b");
    // 提取分支目标，用于重定向控制流边。
    private static final Pattern BRANCH_TARGET = Pattern.compile("label %([^, ]+)");

    // 基本块间的一条有向控制流边。
    private record Edge(String from, String to) {}
    // 常量传播事实。没有 Fact 表示尚未确定，Fact 内的空值表示无法归约为单个常量。
    private record Fact(Long constant) {}
    private static final Fact VARIABLE = new Fact(null);

    // 记录是否已完成基于可达性和常量事实的改写，供后续优化判断。
    private boolean rewriteSucceeded;
    // 按原始顺序保存基本块标签及其指令。
    private final Map<String, List<IrInstruction>> blocks = new LinkedHashMap<>();
    // SSA 值名对应的常量传播事实。
    private final Map<String, Fact> facts = new HashMap<>();
    // 分析过程中发现的可执行边，以及从 entry 出发可达的基本块。
    private final Set<Edge> edges = new HashSet<>();
    private final Set<String> reachable = new HashSet<>();

    /**
     * 解析函数体，依次执行结构体栈槽提升、条件常量传播、控制流与循环优化、公共子表达式消除。
     * 最后从仍有用途的指令出发追踪依赖，输出清理后的 IR。
     */
    static String optimize(String body) {
        var pass = new ScalarOptimizer();
        List<IrInstruction> block = null;
        for (String line : body.split("\n")) {
            String stripped = line.strip();
            if (stripped.isEmpty()) continue;
            if (stripped.endsWith(":")) {
                block = new ArrayList<>();
                pass.blocks.put(stripped.substring(0, stripped.length() - 1), block);
            } else {
                block.add(IrInstruction.parse(stripped));
            }
        }
        pass.promoteAggregateSlots();
        pass.propagate();
        pass.rewrite();
        if (pass.rewriteSucceeded) {
            pass.cleanControlFlow();
            pass.hoistLoopInvariantExpressions();
            pass.strengthReduceLoopAddresses();
            pass.eliminateCommonExpressions();
        }
        return pass.removeDeadDefinitions();
    }

    /**
     * 把 SSA 名称、布尔字面量或整数字面量转换为常量传播事实。
     */
    private Fact value(String token) {
        if (NAME.matcher(token).matches()) return facts.get(token);
        if (token.equals("true")) return new Fact(1L);
        if (token.equals("false")) return new Fact(0L);
        try {
            return new Fact(Long.parseLong(token));
        } catch (NumberFormatException ignored) {
            return VARIABLE;
        }
    }

    /**
     * 合并同一个 SSA 值的事实。未知信息不限制结果，冲突事实降级为非常量。
     */
    private static Fact join(Fact a, Fact b) {
        if (a == null) return b;
        if (b == null || a.equals(b)) return a;
        return VARIABLE;
    }

    /**
     * 从入口块反复分析可达指令，直到可执行边和常量事实都不再变化。
     */
    private void propagate() {
        reachable.add("entry");
        boolean changed;
        do {
            changed = false;
            for (var entry : blocks.entrySet()) {
                String label = entry.getKey();
                if (!reachable.contains(label)) continue;
                for (IrInstruction instruction : entry.getValue()) {
                    if (instruction.result != null) {
                        Fact old = facts.get(instruction.result);
                        Fact updated = join(old, evaluate(label, instruction));
                        if (!java.util.Objects.equals(old, updated)) {
                            facts.put(instruction.result, updated);
                            changed = true;
                        }
                    } else if (instruction.opcode == IrInstruction.Opcode.BR) {
                        for (String target : targets(instruction)) {
                            changed |= edges.add(new Edge(label, target));
                            reachable.add(target);
                        }
                    }
                }
            }
        } while (changed);
    }

    /**
     * 根据当前分支事实确定候选后继。条件待定时暂不选边，非常量条件保留两条边。
     */
    private List<String> targets(IrInstruction branch) {
        if (branch.successors.size() == 1) return branch.successors;
        String condition = branch.operands.get(0).value();
        Fact bit = value(condition);
        if (bit == null) return List.of();
        if (bit.constant == null) return branch.successors;
        return List.of(branch.successors.get(bit.constant != 0 ? 0 : 1));
    }

    /**
     * 对已支持的指令进行抽象求值，为算术、比较、类型转换、select 和 phi 推导常量。
     */
    private Fact evaluate(String label, IrInstruction instruction) {
        if (instruction.opcode == IrInstruction.Opcode.PHI) {
            Fact result = null;
            // 只有可执行的前驱边能为当前 phi 提供输入值。
            for (IrInstruction.PhiInput input : instruction.phiInputs) {
                if (edges.contains(new Edge(input.predecessor(), label))) {
                    result = join(result, value(input.value().value()));
                }
            }
            return result;
        }
        if (instruction.opcode == IrInstruction.Opcode.SEXT
                || instruction.opcode == IrInstruction.Opcode.TRUNC
                || instruction.opcode == IrInstruction.Opcode.ZEXT) {
            Fact operand = value(instruction.operands.get(0).value());
            if (operand == null || operand.constant == null) return operand;
            return new Fact((long) operand.constant.intValue());
        }
        if (instruction.opcode == IrInstruction.Opcode.SELECT) {
            Fact condition = value(instruction.operands.get(0).value());
            if (condition == null) return null;
            if (condition.constant == null) {
                Fact left = value(instruction.operands.get(1).value());
                Fact right = value(instruction.operands.get(2).value());
                return left == null || right == null ? null : join(left, right);
            }
            return value(instruction.operands.get(condition.constant != 0 ? 1 : 2).value());
        }
        if (!instruction.pure()
                || instruction.opcode == IrInstruction.Opcode.GEP
                || instruction.opcode == IrInstruction.Opcode.EXTRACT_VALUE
                || instruction.opcode == IrInstruction.Opcode.INSERT_VALUE) {
            return VARIABLE;
        }

        Fact a = value(instruction.operands.get(0).value());
        Fact b = value(instruction.operands.get(1).value());
        if (VARIABLE.equals(a) || VARIABLE.equals(b)) return VARIABLE;
        if (a == null || b == null) return null;
        long x = a.constant;
        long y = b.constant;
        // 区分 i64 中间计算和 i32 计算，后者的折叠结果保留 32 位整数位模式。
        boolean wide = instruction.type.text().equals("i64");
        if ((instruction.opcode == IrInstruction.Opcode.SDIV
                || instruction.opcode == IrInstruction.Opcode.SREM)
                && (y == 0 || (x == Integer.MIN_VALUE && y == -1))) {
            return VARIABLE;
        }
        if ((instruction.opcode == IrInstruction.Opcode.ASHR
                || instruction.opcode == IrInstruction.Opcode.LSHR)
                && (y < 0 || y >= (wide ? 64 : 32))) {
            return VARIABLE;
        }
        long result = switch (instruction.opcode) {
            case ADD -> x + y;
            case SUB -> x - y;
            case MUL -> x * y;
            case AND -> x & y;
            case ASHR -> x >> y;
            case LSHR -> wide ? x >>> y : (int) x >>> y;
            case SDIV -> x / y;
            case SREM -> x % y;
            case ICMP -> switch (instruction.predicate) {
                case "eq" -> x == y ? 1 : 0;
                case "ne" -> x != y ? 1 : 0;
                case "slt" -> x < y ? 1 : 0;
                case "sle" -> x <= y ? 1 : 0;
                case "sgt" -> x > y ? 1 : 0;
                case "sge" -> x >= y ? 1 : 0;
                default -> throw new IllegalStateException(instruction.rhs);
            };
            default -> throw new IllegalStateException(instruction.rhs);
        };
        return new Fact(wide ? result : (int) result);
    }

    /**
     * 应用常量与可达性分析结果，删除不可达块、简化分支，并更新 phi 的输入边。
     */
    private void rewrite() {
        // 如果可达分支的条件仍待定，可能涉及未定义的输入。保留现有控制流，避免猜测跳转方向。
        for (String label : reachable) {
            List<IrInstruction> instructions = blocks.get(label);
            IrInstruction last = instructions.get(instructions.size() - 1);
            if (last.opcode == IrInstruction.Opcode.BR && targets(last).isEmpty()) {
                return;
            }
        }
        rewriteSucceeded = true;
        blocks.keySet().retainAll(reachable);
        for (var entry : blocks.entrySet()) {
            List<IrInstruction> rewritten = new ArrayList<>();
            for (IrInstruction instruction : entry.getValue()) {
                if (instruction.result == null) {
                    if (instruction.opcode == IrInstruction.Opcode.BR) {
                        List<String> next = targets(instruction);
                        rewritten.add(next.size() == 1
                                ? IrInstruction.parse("br label %" + next.get(0))
                                : instruction.withRhs(substitute(instruction.rhs)));
                    } else {
                        rewritten.add(instruction.withRhs(substitute(instruction.rhs)));
                    }
                    continue;
                }
                if (instruction.opcode == IrInstruction.Opcode.PHI) {
                    var live = new ArrayList<IrInstruction.PhiInput>();
                    for (IrInstruction.PhiInput input : instruction.phiInputs) {
                        if (edges.contains(new Edge(input.predecessor(), entry.getKey()))) {
                            live.add(new IrInstruction.PhiInput(
                                    new IrInstruction.Operand(input.value().type(),
                                            substitute(input.value().value())),
                                    input.predecessor()));
                        }
                    }
                    rewritten.add(instruction.withPhiInputs(live));
                } else {
                    rewritten.add(instruction.withRhs(substitute(instruction.rhs)));
                }
            }
            entry.setValue(rewritten);
        }
    }

    /**
     * 从基本块的最后一条指令读取后继标签。
     */
    private static List<String> successors(List<IrInstruction> instructions) {
        if (instructions.isEmpty()) return List.of();
        IrInstruction last = instructions.get(instructions.size() - 1);
        return last.opcode == IrInstruction.Opcode.BR ? last.successors : List.of();
    }

    /**
     * 遍历各块的后继关系，建立从目标块到前驱块集合的映射。
     */
    private Map<String, Set<String>> predecessors() {
        var result = new LinkedHashMap<String, Set<String>>();
        blocks.keySet().forEach(label -> result.put(label, new HashSet<>()));
        blocks.forEach((label, instructions) ->
                successors(instructions).forEach(target -> result.get(target).add(label)));
        return result;
    }

    /**
     * 交替简化 phi、合并或绕过基本块，直到控制流结构稳定。
     */
    private void cleanControlFlow() {
        boolean changed;
        do {
            changed = simplifyPhi() || removeBlock(predecessors());
        } while (changed);
    }

    /**
     * 把输入一致的 phi 替换为公共输入。遇到自引用输入时跳过该输入。
     */
    private boolean simplifyPhi() {
        for (List<IrInstruction> instructions : blocks.values()) {
            for (int i = 0; i < instructions.size(); i++) {
                IrInstruction instruction = instructions.get(i);
                if (instruction.opcode != IrInstruction.Opcode.PHI) break;
                String common = null;
                boolean same = true;
                for (IrInstruction.PhiInput input : instruction.phiInputs) {
                    String operand = input.value().value();
                    if (operand.equals(instruction.result)) continue;
                    if (common != null && !common.equals(operand)) {
                        same = false;
                        break;
                    }
                    common = operand;
                }
                if (same && common != null) {
                    instructions.remove(i);
                    replaceUses(instruction.result, common);
                    return true;
                }
            }
        }
        return false;
    }

    /**
     * 在所有基本块中替换 SSA 值的引用。
     */
    private void replaceUses(String name, String replacement) {
        blocks.values().forEach(instructions -> instructions.replaceAll(instruction ->
                instruction.withRhs(replaceNames(instruction.rhs, Map.of(name, replacement)))));
    }

    /**
     * 尝试合并只有一个前驱的目标块，或绕过仅含无条件跳转的中间块。
     * 改写边时同步更新后继块的 phi 前驱标签。
     */
    private boolean removeBlock(Map<String, Set<String>> predecessors) {
        for (var entry : blocks.entrySet()) {
            String label = entry.getKey();
            List<IrInstruction> instructions = entry.getValue();
            List<String> next = successors(instructions);
            if (next.size() != 1 || next.get(0).equals(label) || next.get(0).equals("entry")) continue;
            String target = next.get(0);
            List<IrInstruction> destination = blocks.get(target);
            if (predecessors.get(target).equals(Set.of(label))
                    && destination.get(0).opcode != IrInstruction.Opcode.PHI) {
                instructions.remove(instructions.size() - 1);
                instructions.addAll(destination);
                blocks.remove(target);
                successors(instructions).forEach(successor ->
                        rewritePhiPredecessor(successor, target, Set.of(label)));
                return true;
            }
            Set<String> incoming = predecessors.get(label);
            if (instructions.size() != 1 || label.equals("entry")
                    || incoming.contains(label)
                    || !java.util.Collections.disjoint(incoming, predecessors.get(target))) {
                continue;
            }
            for (String pred : incoming) {
                List<IrInstruction> source = blocks.get(pred);
                int last = source.size() - 1;
                IrInstruction terminator = source.get(last);
                source.set(last, terminator.withRhs(BRANCH_TARGET.matcher(terminator.rhs)
                        .replaceAll(match -> match.group(1).equals(label)
                                ? "label %" + target : match.group())));
            }
            rewritePhiPredecessor(target, label, incoming);
            blocks.remove(label);
            return true;
        }
        return false;
    }

    /**
     * 将 phi 的旧前驱替换为重定向后的前驱，并为每条新边保留原有输入值。
     */
    private void rewritePhiPredecessor(String block, String old, Set<String> replacements) {
        List<IrInstruction> instructions = blocks.get(block);
        for (int i = 0; i < instructions.size(); i++) {
            IrInstruction instruction = instructions.get(i);
            if (instruction.opcode != IrInstruction.Opcode.PHI) break;
            var rewritten = new ArrayList<IrInstruction.PhiInput>();
            for (IrInstruction.PhiInput input : instruction.phiInputs) {
                if (input.predecessor().equals(old)) {
                    for (String predecessor : replacements) {
                        rewritten.add(new IrInstruction.PhiInput(input.value(), predecessor));
                    }
                } else {
                    rewritten.add(input);
                }
            }
            instructions.set(i, instruction.withPhiInputs(rewritten));
        }
    }

    /**
     * 用支配当前位置的等价定义替换后续重复的纯表达式。
     * 按支配关系从外到内遍历基本块，避免引用只在其他分支中计算的结果。
     */
    private void eliminateCommonExpressions() {
        var predecessors = predecessors();
        var dominators = dominators(predecessors);

        record Definition(String block, String name) {}
        // 同一个表达式可在不同分支定义，因此保存多个候选并检查支配关系。
        var known = new HashMap<String, List<Definition>>();
        var replacements = new LinkedHashMap<String, String>();
        var order = new ArrayList<>(blocks.keySet());
        order.sort(java.util.Comparator.comparingInt(label -> dominators.get(label).size()));
        for (String label : order) {
            var instructions = blocks.get(label).listIterator();
            while (instructions.hasNext()) {
                IrInstruction original = instructions.next();
                IrInstruction instruction = original.withRhs(
                        replaceNames(original.rhs, replacements));
                instructions.set(instruction);
                String key = instruction.cseKey();
                if (key == null) continue;
                var candidates = known.computeIfAbsent(key, ignored -> new ArrayList<>());
                var previous = candidates.stream()
                        .filter(candidate -> dominators.get(label).contains(candidate.block()))
                        .findFirst();
                if (previous.isPresent()) {
                    replacements.put(instruction.result, previous.get().name());
                    instructions.remove();
                } else {
                    candidates.add(new Definition(label, instruction.result));
                }
            }
        }
        if (!replacements.isEmpty()) {
            blocks.values().forEach(instructions -> instructions.replaceAll(instruction ->
                    instruction.withRhs(replaceNames(instruction.rhs, replacements))));
        }
    }

    /**
     * 通过求前驱支配集合的交集，迭代计算各块的支配集合。
     * 若从入口到某块的每条路径都经过另一个块，则后者支配该块。
     */
    private Map<String, Set<String>> dominators(Map<String, Set<String>> predecessors) {
        var dominators = new HashMap<String, Set<String>>();
        for (String label : blocks.keySet()) {
            dominators.put(label, label.equals("entry")
                    ? Set.of(label) : new HashSet<>(blocks.keySet()));
        }
        boolean changed;
        do {
            changed = false;
            for (String label : blocks.keySet()) {
                if (label.equals("entry")) continue;
                var incoming = predecessors.get(label).iterator();
                var common = incoming.hasNext() ? new HashSet<>(dominators.get(incoming.next()))
                        : new HashSet<String>();
                incoming.forEachRemaining(pred -> common.retainAll(dominators.get(pred)));
                common.add(label);
                changed |= !common.equals(dominators.put(label, common));
            }
        } while (changed);
        return dominators;
    }

    /**
     * 循环尝试提升入口块中的结构体栈槽，直到找不到新的候选。
     */
    private void promoteAggregateSlots() {
        while (promoteOneAggregateSlot()) {
            // 每轮改写一个栈槽，下一轮在更新后的 IR 上分析。
        }
    }

    /**
     * 尝试将一个入口块结构体栈槽替换为 SSA 聚合值。
     * 跟踪常量字段路径，将字段写入和读取分别改写为 insertvalue 和 extractvalue。
     */
    private boolean promoteOneAggregateSlot() {
        List<IrInstruction> entry = blocks.get("entry");
        if (entry == null) return false;
        for (int allocationIndex = 0; allocationIndex < entry.size(); allocationIndex++) {
            IrInstruction allocation = entry.get(allocationIndex);
            if (allocation.opcode != IrInstruction.Opcode.ALLOCA
                    || !allocation.type.text().startsWith("%struct.")) {
                continue;
            }

            // 将跟踪到的字段地址映射到从根结构体出发的索引路径，空路径表示整个结构体。
            var paths = new HashMap<String, List<Integer>>();
            paths.put(allocation.result, List.of());
            boolean changed;
            do {
                changed = false;
                for (IrInstruction instruction : entry) {
                    if (instruction.opcode != IrInstruction.Opcode.GEP
                            || paths.containsKey(instruction.result)
                            || !paths.containsKey(instruction.operands.get(0).value())) {
                        continue;
                    }
                    var path = new ArrayList<>(paths.get(instruction.operands.get(0).value()));
                    boolean constant = true;
                    for (int i = 1; i < instruction.operands.size(); i++) {
                        String index = instruction.operands.get(i).value();
                        try {
                            int value = Integer.parseInt(index);
                            if (i > 1) path.add(value);
                        } catch (NumberFormatException ignored) {
                            constant = false;
                        }
                    }
                    if (constant) {
                        paths.put(instruction.result, List.copyOf(path));
                        changed = true;
                    }
                }
            } while (changed);

            if (escapesAggregateSlot(allocation.result, paths)) continue;

            int nextValue = nextValueNumber();
            var aliases = new LinkedHashMap<String, String>();
            // 记录迄今写入的聚合值。字段写入生成新的 SSA 值，已生成的旧值可继续使用。
            String aggregate = "undef";
            int lastStore = -1;
            int firstAggregateLoad = Integer.MAX_VALUE;
            for (int i = 0; i < entry.size(); i++) {
                IrInstruction instruction = entry.get(i);
                if (instruction.opcode == IrInstruction.Opcode.STORE
                        && paths.containsKey(instruction.operands.get(1).value())) {
                    lastStore = Math.max(lastStore, i);
                } else if (instruction.opcode == IrInstruction.Opcode.LOAD
                        && paths.containsKey(instruction.operands.get(0).value())
                        && instruction.type.text().startsWith("%struct.")) {
                    firstAggregateLoad = Math.min(firstAggregateLoad, i);
                }
            }
            // 如果读取结构体值（整个结构体或嵌套结构体字段）后还有写入，则跳过该栈槽。
            if (firstAggregateLoad < lastStore) continue;

            for (int i = 0; i < entry.size(); ) {
                IrInstruction instruction = entry.get(i);
                if (instruction == allocation
                        || (instruction.opcode == IrInstruction.Opcode.GEP
                        && paths.containsKey(instruction.result))) {
                    entry.remove(i);
                    continue;
                }
                if (instruction.opcode == IrInstruction.Opcode.STORE
                        && paths.containsKey(instruction.operands.get(1).value())) {
                    String path = instruction.operands.get(1).value();
                    List<Integer> indices = paths.get(path);
                    String value = instruction.operands.get(0).value();
                    if (indices.isEmpty()) {
                        aggregate = value;
                        entry.remove(i);
                        continue;
                    }
                    String name = "%v" + nextValue++;
                    String rhs = "insertvalue " + allocation.type.text() + " " + aggregate
                            + ", " + instruction.operands.get(0).type().text() + " " + value
                            + ", " + indices.stream().map(String::valueOf)
                            .collect(java.util.stream.Collectors.joining(", "));
                    entry.set(i, IrInstruction.parse(name + " = " + rhs));
                    aggregate = name;
                    i++;
                    continue;
                }
                if (instruction.opcode == IrInstruction.Opcode.LOAD
                        && paths.containsKey(instruction.operands.get(0).value())) {
                    List<Integer> indices = paths.get(instruction.operands.get(0).value());
                    if (indices.isEmpty()) {
                        aliases.put(instruction.result, aggregate);
                        entry.remove(i);
                        continue;
                    }
                    String name = "%v" + nextValue++;
                    String rhs = "extractvalue " + allocation.type.text() + " "
                            + aggregate + ", " + indices.stream().map(String::valueOf)
                            .collect(java.util.stream.Collectors.joining(", "));
                    entry.set(i, IrInstruction.parse(name + " = " + rhs));
                    aliases.put(instruction.result, name);
                    i++;
                    continue;
                }
                i++;
            }
            if (!aliases.isEmpty()) {
                blocks.values().forEach(instructions -> instructions.replaceAll(instruction ->
                        instruction.withRhs(replaceNames(instruction.rhs, aliases))));
            }
            return true;
        }
        return false;
    }

    /**
     * 检查结构体根地址和已跟踪的字段地址是否被入口块之外或未支持的操作使用。
     */
    private boolean escapesAggregateSlot(String allocation, Map<String, List<Integer>> paths) {
        for (var entry : blocks.entrySet()) {
            for (IrInstruction instruction : entry.getValue()) {
                if (!entry.getKey().equals("entry") && containsTrackedValue(
                        instruction.rhs, paths.keySet())) {
                    return true;
                }
                if (instruction.opcode == IrInstruction.Opcode.ALLOCA
                        || instruction.opcode == IrInstruction.Opcode.GEP
                        || instruction.opcode == IrInstruction.Opcode.STORE
                        || instruction.opcode == IrInstruction.Opcode.LOAD) {
                    if (instruction.opcode == IrInstruction.Opcode.GEP
                            && paths.containsKey(instruction.operands.get(0).value())) {
                        continue;
                    }
                    if (instruction.opcode == IrInstruction.Opcode.STORE
                            && paths.containsKey(instruction.operands.get(1).value())) {
                        continue;
                    }
                    if (instruction.opcode == IrInstruction.Opcode.LOAD
                            && paths.containsKey(instruction.operands.get(0).value())) {
                        continue;
                    }
                }
                if (containsTrackedValue(instruction.rhs, paths.keySet())) {
                    return true;
                }
            }
        }
        return !paths.containsKey(allocation);
    }

    /**
     * 检查指令文本是否引用任意一个已跟踪的 SSA 名称。
     */
    private static boolean containsTrackedValue(String text, Set<String> names) {
        Matcher matcher = NAME.matcher(text);
        while (matcher.find()) {
            if (names.contains(matcher.group())) return true;
        }
        return false;
    }

    /**
     * 利用支配关系识别自然循环，把符合条件且不依赖循环内定义的计算移到循环的唯一外部前驱。
     * 每次移动后重建定义位置，让依赖刚移出指令的其他计算有机会继续外提。
     */
    private void hoistLoopInvariantExpressions() {
        var predecessors = predecessors();
        var dominators = dominators(predecessors);
        boolean moved;
        do {
            moved = false;
            var definitions = new HashMap<String, String>();
            var instructionsByName = new HashMap<String, IrInstruction>();
            blocks.forEach((label, instructions) -> instructions.stream()
                    .filter(instruction -> instruction.result != null)
                    .forEach(instruction -> {
                        definitions.put(instruction.result, label);
                        instructionsByName.put(instruction.result, instruction);
                    }));

            for (var entry : blocks.entrySet()) {
                String latch = entry.getKey();
                for (String header : successors(entry.getValue())) {
                    if (!dominators.get(latch).contains(header)) continue;
                    Set<String> loop = naturalLoop(header, latch, predecessors);
                    var outside = new HashSet<>(predecessors.get(header));
                    outside.removeAll(loop);
                    if (outside.size() != 1) continue;
                    String preheaderLabel = outside.iterator().next();
                    List<IrInstruction> preheader = blocks.get(preheaderLabel);
                    List<IrInstruction> candidates = new ArrayList<>();
                    for (String label : blocks.keySet()) {
                        // 只考虑支配回边源块的块，避免外提只在较少执行的分支中出现的计算。
                        if (!loop.contains(label) || !dominators.get(latch).contains(label)) continue;
                        List<IrInstruction> instructions = blocks.get(label);
                        for (int i = 0; i < instructions.size(); i++) {
                            IrInstruction instruction = instructions.get(i);
                            if (!safeToHoist(instruction, loop, instructionsByName)
                                    || referencesLoopDefinition(instruction, loop, definitions)) {
                                continue;
                            }
                            instructions.remove(i--);
                            candidates.add(instruction);
                        }
                    }
                    if (!candidates.isEmpty()) {
                        preheader.addAll(preheader.size() - 1, candidates);
                        moved = true;
                        break;
                    }
                }
                if (moved) break;
            }
        } while (moved);
    }

    /**
     * 从回边源块逆向遍历前驱，在循环头停止，收集该自然循环的基本块。
     */
    private static Set<String> naturalLoop(String header, String latch,
                                           Map<String, Set<String>> predecessors) {
        var loop = new HashSet<String>();
        var pending = new ArrayDeque<String>();
        pending.add(latch);
        while (!pending.isEmpty()) {
            String block = pending.removeFirst();
            if (!loop.add(block)) continue;
            if (!block.equals(header)) predecessors.get(block).forEach(pending::addLast);
        }
        loop.add(header);
        return loop;
    }

    /**
     * 筛选允许外提的指令。读取内存时还需检查循环内的写入和调用。
     */
    private boolean safeToHoist(IrInstruction instruction, Set<String> loop,
                                Map<String, IrInstruction> instructionsByName) {
        if (instruction.result == null) return false;
        if (instruction.opcode == IrInstruction.Opcode.LOAD) {
            return loadIsIndependentOfLoopWrites(instruction, loop, instructionsByName);
        }
        return switch (instruction.opcode) {
            case GEP, EXTRACT_VALUE, INSERT_VALUE, ADD, SUB, MUL, AND, ASHR, LSHR,
                    ICMP, SEXT, ZEXT, TRUNC, SELECT -> true;
            default -> false;
        };
    }

    /**
     * 尝试证明内存读取与循环内的写入无关。
     * 遇到调用、无法解析的地址根或相同的地址根时，保留原有读取位置。
     */
    private boolean loadIsIndependentOfLoopWrites(
            IrInstruction load, Set<String> loop,
            Map<String, IrInstruction> instructionsByName) {
        String loadRoot = pointerRoot(load.operands.get(0).value(), instructionsByName, new HashSet<>());
        if (loadRoot == null) return false;
        for (String label : loop) {
            for (IrInstruction instruction : blocks.get(label)) {
                if (instruction.opcode == IrInstruction.Opcode.CALL) {
                    return false;
                }
                if (instruction.opcode != IrInstruction.Opcode.STORE) continue;
                String storeRoot = pointerRoot(instruction.operands.get(1).value(),
                        instructionsByName, new HashSet<>());
                if (storeRoot == null || storeRoot.equals(loadRoot)) {
                    return false;
                }
            }
        }
        return true;
    }

    /**
     * 递归追溯地址对应的全局变量或局部栈槽。
     * phi 的所有输入必须拥有同一个可解析的根，visiting 用于检测追溯环。
     */
    private static String pointerRoot(String pointer, Map<String, IrInstruction> instructionsByName,
                                      Set<String> visiting) {
        if (pointer.startsWith("@")) return pointer;
        if (!visiting.add(pointer)) return null;
        IrInstruction definition = instructionsByName.get(pointer);
        if (definition == null) return null;
        String root = switch (definition.opcode) {
            case ALLOCA -> definition.result;
            case GEP -> pointerRoot(definition.operands.get(0).value(),
                    instructionsByName, visiting);
            case PHI -> {
                String common = null;
                for (IrInstruction.PhiInput input : definition.phiInputs) {
                    String inputRoot = pointerRoot(input.value().value(), instructionsByName, visiting);
                    if (inputRoot == null || (common != null && !common.equals(inputRoot))) {
                        yield null;
                    }
                    common = inputRoot;
                }
                yield common;
            }
            default -> null;
        };
        visiting.remove(pointer);
        return root;
    }

    /**
     * 检查指令是否引用循环内定义的值。phi 可能携带迭代状态，因此直接排除。
     */
    private static boolean referencesLoopDefinition(IrInstruction instruction,
                                                    Set<String> loop,
                                                    Map<String, String> definitions) {
        if (instruction.opcode == IrInstruction.Opcode.PHI) return true;
        for (IrInstruction.Operand operand : instruction.operands) {
            Matcher names = NAME.matcher(operand.value());
            while (names.find()) {
                if (loop.contains(definitions.get(names.group()))) return true;
            }
        }
        return false;
    }

    // 保存循环头、回边源块、循环成员和循环的唯一外部前驱。
    private record LoopInfo(String header, String latch, Set<String> blocks,
                            String preheader) {}

    // 记录待改写的数组寻址、索引归纳变量、初值、偏移、更新位置和步长。
    private record AddressInduction(String block, IrInstruction address,
                                    String indexValue, String indexPhi,
                                    String initialIndex, int offset,
                                    String recurrenceBlock, String step,
                                    String pointeeType) {}
    // 记录可以写成循环头 phi 加常量偏移的数组下标。
    private record AffineIndex(String phi, int offset) {}

    /**
     * 识别形如 a[i + 常量] 的数组访问，其中 i 由循环头的 phi 维护并按固定步长更新。
     * 将每轮按下标计算的地址改为从初始地址出发递推的指针。
     */
    private void strengthReduceLoopAddresses() {
        var predecessors = predecessors();
        var dominators = dominators(predecessors);
        for (LoopInfo loop : findNaturalLoops(predecessors, dominators)) {
            var definitions = new HashMap<String, Definition>();
            blocks.forEach((label, instructions) -> instructions.stream()
                    .filter(instruction -> instruction.result != null)
                    .forEach(instruction -> definitions.put(instruction.result,
                            new Definition(label, instruction))));

            var candidates = new ArrayList<AddressInduction>();
            for (String label : loop.blocks) {
                if (!dominators.get(loop.latch).contains(label)) continue;
                for (IrInstruction instruction : blocks.get(label)) {
                    if (instruction.opcode != IrInstruction.Opcode.GEP
                            || instruction.operands.size() != 3) {
                        continue;
                    }
                    String indexValue = instruction.operands.get(2).value();
                    AffineIndex affine = affineIndex(indexValue, loop.header, definitions);
                    if (affine == null) continue;
                    String indexPhi = affine.phi();
                    Definition indexDefinition = definitions.get(indexPhi);
                    if (indexDefinition == null
                            || indexDefinition.instruction.opcode != IrInstruction.Opcode.PHI) {
                        continue;
                    }
                    var phiInputs = indexDefinition.instruction.phiInputs;
                    if (phiInputs.size() != 2) continue;
                    String initial = null;
                    String next = null;
                    for (IrInstruction.PhiInput input : phiInputs) {
                        if (input.predecessor().equals(loop.preheader)) {
                            initial = input.value().value();
                        } else if (input.predecessor().equals(loop.latch)) {
                            next = input.value().value();
                        }
                    }
                    if (initial == null || next == null) continue;
                    Definition recurrence = definitions.get(next);
                    if (recurrence == null
                            || !loop.blocks.contains(recurrence.block)
                            || (recurrence.instruction.opcode != IrInstruction.Opcode.ADD
                            && recurrence.instruction.opcode != IrInstruction.Opcode.SUB)) {
                        continue;
                    }
                    var operands = recurrence.instruction.operands;
                    String step = null;
                    if (operands.get(0).value().equals(indexPhi)) {
                        step = operands.get(1).value();
                    } else if (recurrence.instruction.opcode == IrInstruction.Opcode.ADD
                            && operands.get(1).value().equals(indexPhi)) {
                        step = operands.get(0).value();
                    }
                    if (!isIntegerConstant(step)) continue;
                    String pointeeType = arrayElementType(instruction.type.text());
                    if (pointeeType == null
                            || !instruction.operands.get(1).value().equals("0")) {
                        continue;
                    }
                    if (recurrence.instruction.opcode == IrInstruction.Opcode.SUB) {
                        step = negateInteger(step);
                    }
                    candidates.add(new AddressInduction(label, instruction, indexValue, indexPhi,
                            initial, affine.offset(), recurrence.block, step, pointeeType));
                }
            }
            if (!candidates.isEmpty()) {
                applyAddressInduction(loop, candidates);
            }
        }
    }

    // 记录一条 SSA 定义所属的基本块及其指令。
    private record Definition(String block, IrInstruction instruction) {}

    /**
     * 识别直接来自循环头的 phi，或者由该 phi 加减一个整数字面量得到的下标。
     */
    private static AffineIndex affineIndex(String value, String header,
                                           Map<String, Definition> definitions) {
        Definition definition = definitions.get(value);
        if (definition == null) return null;
        if (definition.block.equals(header)
                && definition.instruction.opcode == IrInstruction.Opcode.PHI) {
            return new AffineIndex(value, 0);
        }
        if (definition.instruction.opcode != IrInstruction.Opcode.ADD
                && definition.instruction.opcode != IrInstruction.Opcode.SUB) {
            return null;
        }
        var operands = definition.instruction.operands;
        Definition left = definitions.get(operands.get(0).value());
        Definition right = definitions.get(operands.get(1).value());
        boolean leftPhi = left != null && left.block.equals(header)
                && left.instruction.opcode == IrInstruction.Opcode.PHI;
        boolean rightPhi = right != null && right.block.equals(header)
                && right.instruction.opcode == IrInstruction.Opcode.PHI;
        if (leftPhi && isIntegerConstant(operands.get(1).value())) {
            int offset = Integer.parseInt(operands.get(1).value());
            return new AffineIndex(operands.get(0).value(),
                    definition.instruction.opcode == IrInstruction.Opcode.SUB ? -offset : offset);
        }
        if (definition.instruction.opcode == IrInstruction.Opcode.ADD
                && rightPhi && isIntegerConstant(operands.get(0).value())) {
            return new AffineIndex(operands.get(1).value(),
                    Integer.parseInt(operands.get(0).value()));
        }
        return null;
    }

    /**
     * 将目标块支配源块的边识别为回边，仅保留拥有唯一外部前驱的自然循环。
     */
    private List<LoopInfo> findNaturalLoops(Map<String, Set<String>> predecessors,
                                            Map<String, Set<String>> dominators) {
        var loops = new ArrayList<LoopInfo>();
        for (var entry : blocks.entrySet()) {
            String latch = entry.getKey();
            for (String header : successors(entry.getValue())) {
                if (!dominators.get(latch).contains(header)) continue;
                Set<String> loop = naturalLoop(header, latch, predecessors);
                var outside = new HashSet<>(predecessors.get(header));
                outside.removeAll(loop);
                if (outside.size() == 1) {
                    loops.add(new LoopInfo(header, latch, loop, outside.iterator().next()));
                }
            }
        }
        return loops;
    }

    /**
     * 在循环外计算初始地址，在循环头创建指针 phi，在回边源块按固定步长更新指针。
     * 用指针 phi 替换循环内部对原数组地址的引用。
     */
    private void applyAddressInduction(LoopInfo loop, List<AddressInduction> candidates) {
        int next = nextValueNumber();
        List<IrInstruction> preheader = blocks.get(loop.preheader);
        List<IrInstruction> header = blocks.get(loop.header);
        List<IrInstruction> latch = blocks.get(loop.latch);
        var initials = new ArrayList<IrInstruction>();
        var phis = new ArrayList<IrInstruction>();
        var increments = new ArrayList<IrInstruction>();
        // 按索引 phi 保存初始指针和下一轮指针，供尝试改写退出条件时使用。
        var initialPointers = new HashMap<String, String>();
        var nextPointers = new HashMap<String, String>();
        for (AddressInduction candidate : candidates) {
            String initialAddressIndex = candidate.initialIndex();
            if (candidate.offset() != 0) {
                initialAddressIndex = "%v" + next++;
                initials.add(IrInstruction.parse(initialAddressIndex + " = "
                        + (candidate.offset() < 0 ? "sub" : "add") + " i32 "
                        + candidate.initialIndex() + ", " + Math.abs(candidate.offset())));
            }
            String initial = "%v" + next++;
            String pointerPhi = "%v" + next++;
            String pointerNext = "%v" + next++;
            initialPointers.putIfAbsent(candidate.indexPhi(), initial);
            nextPointers.putIfAbsent(candidate.indexPhi(), pointerNext);
            String initialRhs = replaceNames(candidate.address().rhs,
                    Map.of(candidate.indexValue(), initialAddressIndex));
            initials.add(IrInstruction.parse(initial + " = " + initialRhs));
            phis.add(IrInstruction.parse(pointerPhi + " = phi ptr [ " + initial
                    + ", %" + loop.preheader() + " ], [ " + pointerNext + ", %"
                    + loop.latch() + " ]"));
            increments.add(IrInstruction.parse(pointerNext + " = getelementptr "
                    + candidate.pointeeType() + ", ptr " + pointerPhi + ", i32 "
                    + candidate.step()));
            blocks.get(candidate.block()).remove(candidate.address());
            replaceUsesInLoop(loop.blocks, candidate.address().result, pointerPhi);
        }
        preheader.addAll(preheader.size() - 1, initials);
        int phiEnd = 0;
        while (phiEnd < header.size()
                && header.get(phiEnd).opcode == IrInstruction.Opcode.PHI) {
            phiEnd++;
        }
        header.addAll(phiEnd, phis);
        latch.addAll(latch.size() - 1, increments);
        replacePointerTermination(loop, candidates, initialPointers, nextPointers, next);
    }

    /**
     * 尝试将循环中的整数结束条件改为指针比较。
     * 当前实现要求步长为 1、索引初值为常量，并匹配回边源块中下一索引与循环外上界的 slt 比较。
     */
    private void replacePointerTermination(LoopInfo loop,
                                           List<AddressInduction> candidates,
                                           Map<String, String> initialPointers,
                                           Map<String, String> nextPointers,
                                           int nextValue) {
        AddressInduction candidate = candidates.stream()
                .filter(item -> item.step().equals("1") && isIntegerConstant(item.initialIndex()))
                .findFirst().orElse(null);
        if (candidate == null) return;

        var definitions = new HashMap<String, Definition>();
        blocks.forEach((label, instructions) -> instructions.stream()
                .filter(instruction -> instruction.result != null)
                .forEach(instruction -> definitions.put(instruction.result,
                        new Definition(label, instruction))));
        Definition index = definitions.get(candidate.indexPhi());
        String nextIndex = index == null ? null : index.instruction.phiInputs.stream()
                .filter(input -> input.predecessor().equals(loop.latch()))
                .map(input -> input.value().value()).findFirst().orElse(null);
        String predicate = "slt";
        Definition condition = null;
        for (String label : loop.blocks) {
            for (IrInstruction instruction : blocks.get(label)) {
                if (instruction.opcode == IrInstruction.Opcode.ICMP
                        && instruction.predicate.equals(predicate)
                        && instruction.operands.get(0).value().equals(nextIndex)) {
                    condition = new Definition(label, instruction);
                }
            }
        }
        if (condition == null) return;
        if (!condition.block.equals(loop.latch)) return;
        String limit = condition.instruction.operands.get(1).value();
        Definition limitDefinition = definitions.get(limit);
        if (limitDefinition != null && loop.blocks.contains(limitDefinition.block)) return;

        String endPointer = "%v" + nextValue++;
        String pointerCondition = "%v" + nextValue++;
        String endOffset = limit;
        List<IrInstruction> preheader = blocks.get(loop.preheader());
        List<IrInstruction> latch = blocks.get(loop.latch());
        int initial = Integer.parseInt(candidate.initialIndex());
        if (initial != 0) {
            String difference = "%v" + nextValue++;
            preheader.add(preheader.size() - 1, IrInstruction.parse(difference
                    + " = sub i32 " + limit + ", " + initial));
            endOffset = difference;
        }
        preheader.add(preheader.size() - 1, IrInstruction.parse(endPointer
                + " = getelementptr " + candidate.pointeeType() + ", ptr "
                + initialPointers.get(candidate.indexPhi()) + ", i32 " + endOffset));
        latch.add(latch.size() - 1, IrInstruction.parse(pointerCondition
                + " = icmp ne ptr " + nextPointers.get(candidate.indexPhi())
                + ", " + endPointer));
        replaceUsesInLoop(loop.blocks, condition.instruction.result, pointerCondition);
    }

    /**
     * 只在循环成员块内替换 SSA 值引用，保留循环之外的引用。
     */
    private void replaceUsesInLoop(Set<String> loop, String oldName, String newName) {
        for (String label : loop) {
            List<IrInstruction> instructions = blocks.get(label);
            instructions.replaceAll(instruction ->
                    instruction.withRhs(replaceNames(instruction.rhs, Map.of(oldName, newName))));
        }
    }

    /**
     * 扫描已有临时值编号，从最大编号之后分配新名称。
     */
    private int nextValueNumber() {
        int highest = 0;
        Pattern valueName = Pattern.compile("%v([0-9]+)");
        for (List<IrInstruction> instructions : blocks.values()) {
            for (IrInstruction instruction : instructions) {
                Matcher matcher = valueName.matcher(instruction.rhs);
                while (matcher.find()) {
                    highest = Math.max(highest, Integer.parseInt(matcher.group(1)));
                }
                if (instruction.result != null) {
                    matcher = valueName.matcher(instruction.result);
                    if (matcher.matches()) {
                        highest = Math.max(highest, Integer.parseInt(matcher.group(1)));
                    }
                }
            }
        }
        return highest + 1;
    }

    /**
     * 判断文本能否解析为有符号长整数字面量。
     */
    private static boolean isIntegerConstant(String value) {
        if (value == null) return false;
        try {
            Long.parseLong(value);
            return true;
        } catch (NumberFormatException ignored) {
            return false;
        }
    }

    /**
     * 将索引减法的常量转成负步长，沿用 long 的补码语义。
     */
    private static String negateInteger(String value) {
        long number = Long.parseLong(value);
        return Long.toString(number == Long.MIN_VALUE ? number : -number);
    }

    /**
     * 从 LLVM IR 数组类型文本提取元素类型，嵌套数组也保留完整元素类型。
     */
    private static String arrayElementType(String type) {
        if (!type.startsWith("[") || !type.endsWith("]")) return null;
        int separator = type.indexOf(" x ");
        return separator < 0 ? null : type.substring(separator + 3, type.length() - 1).strip();
    }

    /**
     * 用当前分析已确定的常量替换指令文本中的 SSA 值名。
     */
    private String substitute(String text) {
        return NAME.matcher(text).replaceAll(match -> {
            Fact fact = facts.get(match.group());
            return fact == null || fact.constant == null
                    ? Matcher.quoteReplacement(match.group())
                    : fact.constant.toString();
        });
    }

    /**
     * 按完整 SSA 名称匹配和替换，避免误改名称前缀相同的其他值。
     */
    private static String replaceNames(String text, Map<String, String> replacements) {
        if (replacements.isEmpty()) return text;
        return NAME.matcher(text).replaceAll(match ->
                Matcher.quoteReplacement(replacements.getOrDefault(match.group(), match.group())));
    }

    /**
     * 从必须保留的指令出发，沿 SSA 引用追踪需要保留的纯指令。
     * 重新输出函数体时省去未被追踪到的纯指令定义。
     */
    private String removeDeadDefinitions() {
        var definitions = new HashMap<String, IrInstruction>();
        var pending = new ArrayDeque<String>();
        for (List<IrInstruction> block : blocks.values()) {
            for (IrInstruction instruction : block) {
                if (instruction.result != null && instruction.pure()) {
                    definitions.put(instruction.result, instruction);
                } else {
                    pending.add(instruction.rhs);
                }
            }
        }
        // 工作队列递归加入每个活跃定义所依赖的 SSA 值。
        var live = new HashSet<String>();
        while (!pending.isEmpty()) {
            var tokens = NAME.matcher(pending.removeFirst());
            while (tokens.find()) {
                String name = tokens.group();
                IrInstruction definition = definitions.get(name);
                if (definition != null && live.add(name)) {
                    pending.add(definition.rhs);
                }
            }
        }
        var output = new StringBuilder();
        blocks.forEach((label, instructions) -> {
            output.append(label).append(":\n");
            for (IrInstruction instruction : instructions) {
                if (instruction.result == null
                        || !definitions.containsKey(instruction.result)
                        || live.contains(instruction.result)) {
                    output.append("  ");
                    if (instruction.result != null) {
                        output.append(instruction.result).append(" = ");
                    }
                    output.append(instruction.rhs).append('\n');
                }
            }
        });
        return output.toString();
    }
}
