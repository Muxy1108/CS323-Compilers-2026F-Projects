# Safe-v1

Safe-v1 在独立目录中重建。框架取自 `ad5b25f`，提交文件使用同目录的 `submission_v1.zip` 覆盖，随后应用 [A.patch](patches/A.patch)。ZIP 中的 `IrInstruction.java` 和 `ScalarOptimizer.java` 与 Git 提交不同。这个选择使历史对照 R1 和 A 使用同一个实际提交包作为起点。

| 修复 | 启用路径和限制 |
| --- | --- |
| 保留作用域栈分配 | v1 已经按内层词法块发出 stacksave、非 entry alloca 和 stackrestore。CFG 简化改为保留 entry 与后续 alloca 块之间的边，避免 LLVM 将动态作用域分配吸收到固定帧。普通函数 return 由函数退出回收栈。 |
| 入口 SROA 的类型路径 | 只沿零基、常量且具有可识别类型的子对象路径建模。动态地址派生视为逃逸，保留原始 allocation 和访存。根聚合替换直接使用已知的 SSA 别名，避免恢复被删除的 load。 |
| LICM 的 load 安全性 | 只有静态可解引用的 load 或进入循环即执行的 header load 可被移到预头，仍须证明循环写入独立。调用和未知内存指令视为屏障，未知对象根继续保守处理。 |
| affine address recurrence 的合法性 | 预头必须支配地址基址。使用实际回边的有符号比较和支配条件证明 i32 更新及仿射位移不会发生回绕。无法证明时保留原始地址计算。 |
| pointer termination 的合法性 | 只替换实际回边条件。要求步长为 1、初始值非负、严格上界和可证明的进入条件，再使用原 v1 的指针递增和终止地址。标量和小型行元素仍可采用指针比较。 |
| 地址替换的一致性 | 同一循环所有确认合法的地址在完成更新后按 SSA 名称删除及替换。不会漏掉被其他替换重新解析的地址指令或仍在循环外使用的地址值。 |

实际 v1 R1 没有后来版本的局部 load forwarding、跨块 DSE、符号地址键或新增向量访问。Safe-v1 保留 R1 的根对象保守别名规则。这些后来路径中关于 opaque pointer、必须别名和部分重叠的修复随对应模块加入。聚合物化仍沿用 R1 的每处表达式独立临时槽。

## 验证

- OpenJDK 17.0.21.1 使用 `-Xlint:all -Werror` 构建并通过 `make test`。Python 包装器只将测试临时目录导向可写位置。[构建日志](evidence/safe-make-test.log)
- 46 个现有 examples 与 6 个专项 fixture 共 52 个输入。A 的 52 个输入均通过 LLVM 19 verifier、Clang 19 `-O0` 编译和逐字节输出比对。R1 通过 46 个，出现 5 个验证失败和 1 个本机退出失败。两者都使用 128 MiB 栈上限。百万层尾递归用例在系统默认 8 MiB 栈上限会耗尽栈，其输入完整保留。 [逐项结果](evidence/safe-validation.csv)
- `licm_zero_trip` 的下标只在循环体中出现，输入令迭代次数为零。原始 R1 提前解引用而崩溃。 `sroa_nested_dynamic` 检查有动态派生地址时根 allocation 是否存活。`recurrence_nested_base` 检查地址基址支配性。`termination_compare_value` 检查作为程序值使用的比较不会被重新解释。`recurrence_index_wrap` 同时验证归纳变量和用作地址的差值服从 i32 回绕。`scoped_entry_alloca` 检查首块分配位置与正常、提前退出的控制流。 [专项测试](safe-cases)
- `dot_product`、`loop_vector`、`inlining` 和 `aggregate_return` 的 Clang 19 `-O0 -S` 机器汇编完全一致。前两项的 Pointer PHI 和终止比较数量一致。 `loop_address` 中动态上界且步长为 2 的循环缺少不回绕证明，保留整数索引。 `scoped_entry_alloca` 的 entry alloca 从 1 降为 0，仍有两组 stacksave 和 stackrestore。 [IR 与汇编统计](evidence/safe-ir-asm.csv)

作用域栈分配另用 8 MiB 栈上限复核。将 `scoped_entry_alloca.spl` 的两个 `4096` 替换为 `1250000` 后，两版均通过 LLVM verifier。Clang 19 `-O0` 生成的 R1 可执行文件在输入 `7` 时以 SIGSEGV 退出，A 输出 `17` 和 `23`。复现时用 `prlimit --stack=8388608:8388608 <executable>` 启动程序。

通用性能结果由统一实验运行器测量。指令数和栈访问数只用于解释 IR 对后端的影响。
