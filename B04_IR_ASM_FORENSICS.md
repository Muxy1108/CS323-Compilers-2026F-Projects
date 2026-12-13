# B04 Performance Forensics：v1 / v2 / v3 LLVM IR 与 Assembly 对比

## 0. 结论摘要

本轮不能直接取得隐藏的 OJ B04 源码，因此不能证明本地代理测试就是 OJ B04。能够确认的是：v2 引入的若干变换改变了 v1 的有效标量循环形态，v3 修复了一部分，但仍有两个明确的结构性问题：

1. **动态二路展开发生在地址递推之前，破坏了部分 v1 指针递推。** `sum` 是直接证据：v1 的内层循环使用指针 PHI、`addq $4` 和指针比较；v2/v3 改为整数索引 GEP 的成对循环。CPU 2、101 轮复核中，v1/v2/v3 为 `2.184/2.503/2.460 ms`，v3 仍比 v1 慢 12.6%。
2. **短点积的 SIMD 版本化没有完全回退到 v1 的高效标量循环。** 对 `dot_product` 输入 `700000 7`，CPU 2、101 轮中 v1/v2/v3 为 `3.655/17.121/4.173 ms`。v3 比 v2 快约 4.1 倍，但仍比 v1 慢 14.2%，与 OJ 中 v3 相对 v1 的 13.39% 分数差距接近。v3 的 `simd.short.*` 路径是 7 段常量地址加分支链，而 v1 是单回边指针循环。
3. **重复短调用仍承担 store-vector 版本化函数结构。** `overlap(500000,7)` 的 v3 默认值为 `4.258 ms`；仅关闭 store vectorization 后降至 `2.848 ms`，恢复 v1 的 `2.872 ms`。同一消融不影响该程序的短点积选项，说明剩余成本来自 store-vector 控制流/函数结构，而不是 `short-dot`。

另外已确认 v3 的真实修复：

- `raw` 的 v2 分块循环回归被 v3 默认关闭线性分块后消除。
- 长数组别名变换中，v3 将长度检查放在地址重叠检查之前，并在标量回退恢复指针尾循环；`overlap(1500,4096)` 从 v2 的 `13.146 ms` 降到 v3 的 `6.041 ms`，v1 为 `6.006 ms`。
- v3 的双偏移访存运行时版本化生成了受 `i32` 回绕保护的指针快路径，没有把原整数索引路径删除。

完整本地代理套件包含 32 个程序、54 组输入。其总体几何平均为 v1/v3 `1.404×`，不能映射成 OJ B04 分数；本地短循环子集则显示 v3 几何平均比 v1 慢约 10%，方向与 OJ 差距一致。

## 1. 环境保护与版本确认

三个提交均存在：

| 版本 | Commit | 检查结果 |
|---|---|---|
| v1 | `ad5b25f06be1735521e97cd5299b0f99de46f351` | 存在 |
| v2 | `1f1b747b2b460b2d9a8f6efa46010c54f624a682` | 存在 |
| v3 | `ad6feed1267165378d6e6ee6f61aa60c182b8048` | 存在 |

本轮开始时当前工作区 `git status --short --untracked-files=all` 为空。三个版本分别放在 detached worktree：

```text
/tmp/b04-forensics-20261213/worktrees/v1
/tmp/b04-forensics-20261213/worktrees/v2
/tmp/b04-forensics-20261213/worktrees/v3
```

没有 checkout、reset 或 clean 当前工作区，没有修改正式优化逻辑，没有创建提交，没有推送 GitHub，也没有提交 OJ。

持久化取证目录：

```text
/home/muxy/code/CS323-Compilers-2026F-Projects/forensics/b04_20261213
```

## 2. 工具链与复现边界

| 项目 | 值 |
|---|---|
| CPU | Intel Core i7-14700HX |
| 计时 CPU | CPU 0，21 轮；关键复核为 CPU 2，101 轮 |
| Java | OpenJDK 21.0.13.1，目标 `--release 17` |
| ANTLR | `/tmp/antlr.jar` |
| LLVM verifier / Clang | 19.1.1 |
| IR 编译 | `clang-19 -Wno-override-module -O0` |
| Assembly | `clang-19 -Wno-override-module -O0 -S` |
| 目标 | 默认 `x86_64-pc-linux-gnu` |
| Runtime | 三版 SHA-256 相同：`39ee87fa...877002fd` |

没有添加 `-O3`、`-march=native` 或额外后端优化。LLVM verifier 检查覆盖所有最终 IR。

计时方法：

- 每版本独立重新构建。
- 固定单个逻辑 CPU。
- 每个二进制/输入先预热一轮。
- 按固定种子打乱执行顺序。
- 读取子进程 user + system CPU 时间，包含进程启动。
- 记录 21 个样本的中位数；关键回归另做 101 个样本。
- 每次输出与独立 C `-O1 -fwrapv` 参考程序比对。

## 3. 三版本源码差异摘要

### 3.1 v1 → v2

`src/main/java/impl` 共 `+3866/-300`，涉及 9 个文件：

| 模块 | 主要变化 |
|---|---|
| `IRGenerator` | 矩阵识别、分块、4×8 内核、别名版本化 |
| `LoopUnroller` | 静态展开、融合、归约 SIMD、存储 SIMD、线性分块、动态二路展开 |
| `ScalarOptimizer` | 索引范围、符号地址、跨块转发、DSE、计数归约、矩阵保护 |
| `FunctionInliner` | 多块内联、常量参数特化 |
| `FunctionEffects` | 过程间写入摘要 |
| `TailRecursionConverter` | 尾递归转循环 |

### 3.2 v2 → v3

`src/main/java/impl` 共 `+830/-208`，涉及 5 个文件：

| 模块 | 主要变化 |
|---|---|
| `LoopUnroller` | 默认关闭通用线性分块；向量尾部、长度 guard、标量指针尾循环、短点积分段路径、`align 4` |
| `ScalarOptimizer` | 提前计数归约、仿射偏移版本化、guard 外提、改进别名和静态范围 |
| `OptimizationOptions` | 新增五组独立 JVM 开关 |
| `IRGenerator` | 常量幂按实际乘法预算展开 |
| `FunctionInliner` | changed-caller 重优化实验，默认关闭 |

v3 不是重新排序所有 pass，而是在 v2 的“展开/向量化优先”管线上增加局部修复。当前普通循环 pass 顺序为：

```text
early counted reduction
→ infer ranges
→ LoopUnroller.unroll
→ LICM
→ DSE
→ affine offset versioning
→ strength reduction
→ CSE
→ load forwarding
→ counted reduction
→ guard hoisting
```

对应实现见 [ScalarOptimizer.java](src/main/java/impl/ScalarOptimizer.java:93)。**地址递推仍在展开之后。**

## 4. B04 相关本地测试清单

项目只有一个公开 testcase：`testcases/project6/in/001.in`。以下均为仓库已有 examples 或 `benchmarks/b04/cases.py` 生成的本地代理测试，不能称为隐藏 OJ B04。

| 模式 | 本地测试 |
|---|---|
| 一维连续访问 | `sum`、`loop_vector`、`dot_product`、`array_transform_vector` |
| 二维行优先/矩阵 | `matrix_multiply_blocked`、`matrix_update_blocked`、`transpose`、`mixed` |
| 双偏移读取 | `offset`：`a[i+2] + a[i-1]` |
| 动态/跨步索引 | `stride`、`cube`、`loop_address` |
| 嵌套循环 | `nested_loop`、矩阵测试、`transpose` |
| 循环归约 | `dot_product`、`loop_vector`、`sum` |
| RAW / WAR / WAW | `raw`、`war`、`waw`、`update` |
| 无别名/同址/部分重叠 | `same`、`distinct`、`overlap` |
| 短/长动态边界 | 计数 `7/9/17` 与 `4093/4096` 等输入 |
| 融合/分块/展开 | `loop_fusion_perf`、`loop_fusion`、`loop_blocking`、`fixed_unroll` |
| 作用域/子对象/跨块内存 | `allocation`、`examples/loop_subobjects.spl`、`examples/block_memory.spl`、`examples/cross_block_load.spl` |

测试生成器见 [cases.py](benchmarks/b04/cases.py)。

## 5. IR/Assembly 取证方法

优先使用项目已有 `Main --emit-ir`。项目没有正式分阶段 dump，因此在三个 detached worktree 中增加仅由 `-Dp6.forensic.dir=...` 触发的诊断调用，记录：

1. frontend function body；
2. scalar parse/promote 后；
3. propagate/rewrite、CFG clean；
4. unroll/SIMD；
5. LICM；
6. DSE；
7. offset versioning；
8. strength reduction；
9. CSE；
10. load forwarding；
11. reduction/guard hoisting；
12. DCE 前后；
13. FunctionInliner 后和最终 module。

最终 IR 与未插桩构建逐字节比较一致，32 个程序 × 3 个版本的 `cmp` 均通过。因此临时 dump 没有改变优化决策或语义。诊断钩子只存在于隔离 worktree，未进入当前正式源码。

识别到的四个目标程序的 stage 文件数量：

| 目标 | v1 | v2 | v3 |
|---|---:|---:|---:|
| `dot_product` | 22 | 30 | 36 |
| `sum` | 22 | 30 | 36 |
| `offset` | 22 | 30 | 36 |
| `same` | 22 | 30 | 36 |

全部 32 个程序的阶段 IR 在：

```text
forensics/b04_20261213/stages/{v1,v2,v3}/{program}/
```

全部最终 IR、Assembly、可执行文件在：

```text
forensics/b04_20261213/artifacts/{v1,v2,v3}/{program}.{ll,s,exe}
```

## 6. CFG、SSA、循环和内存统计

表中三元组均为 `v1/v2/v3`。`loop L/S` 是位于 CFG 环上的静态 load/store 数。`Spill/Reload` 是 Clang `-O0` Assembly 注释计数，是静态代码量，不是动态执行次数。

| Test | IR ins | BB | PHI | GEP | pointer PHI | loop L/S | vector IR | Spill/Reload |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `dot_product` | 41/79/136 | 7/11/20 | 10/11/15 | 8/9/21 | 4/2/2 | 2/4/16；2/2/2 | 0/13/13 | 24/33/56；20/29/47 |
| `sum` | 55/65/65 | 7/10/10 | 11/11/11 | 13/13/13 | 5/4/4 | 1/3/3；4/4/4 | 0/0/0 | 26/29/29；21/28/28 |
| `cube` | 66/76/76 | 7/10/10 | 11/11/11 | 15/15/15 | 5/4/4 | 1/3/3；4/4/4 | 0/0/0 | 25/30/30；21/30/30 |
| `same` | 36/71/68 | 6/12/13 | 3/3/4 | 8/7/10 | 2/0/2 | 1/2/2；1/2/2 | 0/4/4 | 11/17/22；11/25/28 |
| `offset` | 59/80/75 | 7/10/10 | 12/11/14 | 14/16/16 | 6/4/6 | 2/6/4；4/4/4 | 0/0/0 | 29/29/35；23/28/29 |
| `raw` | 64/66/60 | 7/9/7 | 14/13/13 | 15/12/13 | 7/4/6 | 2/1/1；5/5/5 | 0/0/0 | 33/32/29；25/25/24 |
| `loop_address` | 100/292/271 | 18/23/17 | 17/18/17 | 24/73/73 | 8/6/8 | 4/23/21；2/12/12 | 0/0/0 | 44/76/65；34/60/44 |
| `matrix_multiply_blocked` | 94/284/284 | 15/33/33 | 12/32/32 | 25/55/55 | 7/0/0 | 5/31/31；7/37/37 | 0/29/29 | 44/77/77；46/108/108 |

所有 32 个程序的完整统计：

- `forensics/b04_20261213/metrics.csv`

## 7. SIMD 和寄存器压力分析

### 7.1 长数组：v3 的 SIMD 修复有效

`loop_vector(1500,4093)`：

- v1：`2.938 ms`，无向量 IR。
- v2：`2.510 ms`，向量主循环已有，但尾部/检查较重。
- v3：`1.682 ms`，向量慢路径被移到入口与回边，尾部使用指针终止。

`array_transform_vector(1500,4096)`：

- v1 `3.151 ms`，v2 `1.491 ms`，v3 `1.032 ms`。

v3 的 `fullChunk` 只在入口和向量回边检查，避免 v2 每轮都做完整 guard；标量尾循环在长度和别名证明满足时使用指针 PHI。

### 7.2 短输入：SIMD guard 已改善，但仍未完全回到 v1

`array_transform_vector(800000,5)`：

- v1 `2.730 ms`。
- v2 `4.288 ms`：每次函数调用都先做对齐和重叠指针计算。
- v3 `2.901 ms`：先判断 `n >= 8`，短输入跳过对齐/别名计算，但仍保留调用级 guard。

v3 修掉了 v2 的大部分损失，但长函数中的额外 guard 和更大的 CFG 仍有约 6% 本地成本。

### 7.3 短点积：v3 的专用短路径是有利改进，但目标选错

`dot_product(700000,7)`：

| 配置 | Median | 说明 |
|---|---:|---|
| v1 | 3.655 ms | 单标量指针回边 |
| v2 | 17.121 ms | 每个外层迭代进入向量检查和标量尾 |
| v3 | 4.173 ms | 长度 guard 外提；1–7 分段短路径 |
| v3，`short-dot=false` | 4.790 ms | 通用标量尾更慢 |
| v3，`hoist-version-guard=false` | 4.248 ms | 差别很小 |

结论：v3 的短点积路径确实修复了 v2 的灾难性退化，但 7 段分支链在 Clang `-O0` 下仍比 v1 的单回边循环多出重复 GOT 地址装载、Spill/Reload 和多个条件边。

静态 `dot_product` 从 v2 的 11 个块、79 条 IR 指令增加到 v3 的 20 个块、136 条 IR 指令。最终 Assembly 对应 56 次 Spill 注释、47 次 Reload 注释；其中许多属于未执行的长向量路径，但这仍说明函数级代码和栈槽明显增长。

进一步消融把 v3 的 reduction/partial-unroll 都关闭，得到 41 条 IR 指令、7 个块、无向量 IR 的 v1 式标量循环：

| `dot_short` 配置 | Median | IR ins/BB | vector lines |
|---|---:|---:|---:|
| v1 | 3.718 ms | 41/7 | 0 |
| v3 default | 4.142 ms | 136/20 | 13 |
| v3 no reduction vector | 4.685 ms | 57/10 | 0 |
| v3 no reduction vector + no partial unroll | **3.558 ms** | **41/7** | **0** |

`v3-scalar-loop` 恢复 v1 的 IR 形态和运行水平，直接确认：最佳修复不是继续修剪短 SIMD 分支，而是让短 trip count 使用普通 pointer scalar loop。

### 7.4 短 store 循环：store vectorization 结构是回归必要条件

`overlap(500000,7)` 的 v3 消融：

| 配置 | Median | 结果 |
|---|---:|---|
| v1 | 2.872 ms | pointer scalar |
| v3 default | 4.258 ms | short guard + store-vector 版本结构 |
| v3 `hoist-version-guard=false` | 4.223 ms | 基本不变 |
| v3 `short-dot=false` | 4.170 ms | 基本不变 |
| v3 `vector.store=false` | **2.848 ms** | 恢复 v1 |

因此该退化与 `short-dot` 无关，而与 store-vector 版本化留在热函数中的控制流、栈帧和标量尾结构有关。全局关闭 store vectorization 不可接受：`vector_long` 会从 `1.036 ms` 退化到 `5.510 ms`。修复必须以“保留长向量路径、移除重复短调用上的冷路径成本”为目标。

## 8. 优化机会变化表

| 优化机会 | v1 | v2 | v3 | 具体原因 |
|---|---|---|---|---|
| LICM | 有 | 有，别名/过程间信息更强 | 有 | v2/v3 在 unroll 后执行；`loop_subobjects` 中不变量 `pair.scale`、`data[0]` 未重新进入循环 |
| Alias-aware Load Hoisting | 有，但地址模型较弱 | 有 | 有 | `cross_block_load` 的 in-loop load 从 v1 的 6 降到 v2/v3 的 2；未发现 Case B |
| Affine Address Recurrence | 有 | 部分失效 | 部分修复 | `sum`/`cube` 在 pair unroll 后未恢复；`raw`、`update` 和别名标量尾已恢复 |
| Pointer PHI | `dot`、`sum`、`transform` 使用 | 多处丢失 | 一部分恢复 | v3 `same/overlap` 标量尾有 `phi ptr`；`sum/cube` 仍无 |
| Pointer Termination | 有 | 修复后普遍可用 | 有 | v3 `advanceTailPointers` 建立 end pointer 和 `icmp ne ptr` |
| Strength Reduction | v1 直接作用于原始单块循环 | unroll 后更难识别 | 基础 pass 保留，但顺序仍不利 | 展开先改变 CFG、body 和 induction 使用者 |
| Load Forwarding | 基本跨块版本 | 更强的别名/调用摘要 | 更强 | `cross_block_load`、`block_memory` 未回归 |
| SIMD Vectorization | 无 | 有 | 有，长循环更快 | v3 修复回边检查和尾循环；短输入仍有过门开销 |
| Loop Unrolling | 无动态 pair | 二路展开 | 二路展开 | 对指数/部分依赖循环有益，但会破坏标量指针递推 |
| Loop Fusion | 无 | 有 | 有 | `loop_fusion_perf`：v1 5.116 ms，v2 3.223 ms，v3 3.282 ms |
| Cache Blocking | 无 | 通用线性分块默认开启 | 默认关闭通用线性分块 | v2 `raw` 出现 9.454 ms；v3 恢复 7 块、4.107 ms |
| 双偏移访存版本化 | 无 | 无 | 有 | v3 检查 `limit <= INT_MAX+1-maxOffset`，失败走原整数索引 |
| Runtime Alias Check | 无 | 每轮/每次调用成本高 | 长度检查先于别名计算，标量指针尾 | 长重叠输入恢复到 v1 附近 |

## 9. 已确认的退化与修复证据

### 9.1 已确认问题 A/D：pair unroll 破坏 v1 指针递推

代表性测试：`sum(1200,4093)`。

Frontend 在三个版本完全相同。v1 在 `strengthReduceLoopAddresses` 后得到：

```llvm
while.body.4:
  %merge5 = phi i32 [ %merge23, %while.body.2 ], [ %v43, %while.body.4 ]
  %v82 = phi ptr [ %v81, %while.body.2 ], [ %v83, %while.body.4 ]
  %v42 = load i32, ptr %v82
  %v43 = add i32 %merge5, %v42
  %v83 = getelementptr i32, ptr %v82, i32 1
  %v85 = icmp ne ptr %v83, %v84
  br i1 %v85, label %while.body.4, label %while.end.5
```

v2/v3 在 strength reduction 前执行 `partialUnroll`，得到：

```llvm
partial.67:
  %v70 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge6
  %v71 = load i32, ptr %v70
  %v72 = add i32 %merge5, %v71
  %v74 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v78
  %v75 = load i32, ptr %v74
  %v76 = add i32 %v72, %v75
```

v3 最终 IR 仍与 v2 相同，说明后续地址递推 pass 没有重新识别这个 pair body。

Assembly 结果：

- v1 内层循环：一条 `addl (%rax), %ecx`、`addq $4, %rax`、`cmpq`、`jne`。
- v3 pair 循环：每次处理两项时重复 `movslq`、GOT 地址重载、两次 `addl (base,index,4)`，没有指针递增。

性能：

| Test | v1 | v2 | v3 | v3/v1 |
|---|---:|---:|---:|---:|
| `sum(1200,4093)` | 2.184 ms | 2.503 ms | 2.460 ms | 1.126 |
| `cube(1200,4093)` | 2.147 ms | 2.483 ms | 2.469 ms | 1.150 |

这与任务中的情况 A 和 D 完全对应：先展开，再地址递推，导致原有指针 PHI 机会消失。

### 9.2 已确认问题 C：短点积仍非最廉价形态

Frontend 为 36 条 IR 指令、7 个块，三版哈希完全相同。首次结构性分叉发生在 `LoopUnroller.unroll`：

| 阶段 | v1 | v2 | v3 |
|---|---|---|---|
| frontend | 36 ins / 7 BB | 36 / 7 | 36 / 7 |
| unroll 后 | 仍为标量，随后生成 pointer PHI | 75 / 11，含 8 路向量 | 131 / 18，含向量 + 7 段短路径 |
| final | 41 / 7 | 79 / 11 | 136 / 20 |

v3 `emitShortDot` 为索引 0–6 复制 body。索引 1–6 的每一步都调用 `branchIfRemaining`，形成多次比较和跳转。`canSeparateShortDot` 只验证动态长度和形态，没有判断“直接进入 v1 式标量指针尾”是否更便宜。

这不是“v3 没有修复 v2”；v3 已把 v2 的 17.121 ms 修复到 4.173 ms。问题是修复后的 4.173 ms 仍高于 v1 的 3.655 ms。

### 9.3 v3 已修复：长重叠数组的标量回退

`overlap(1500,4096)` 的输入目标为源地址加一个 i32：

| 版本 | Median | 结果 |
|---|---:|---|
| v1 | 6.006 ms | 标量指针循环 |
| v2 | 13.146 ms | 每轮长函数做对齐/重叠判断；失败回退为整数索引尾 |
| v3 | 6.041 ms | 先长度判断，别名失败直接进入 pointer-PHI 标量尾 |

v3 `same.ll` 的关键结构：

```llvm
while.body.0:
  %v22 = icmp sge i32 %arg2, 8
  br i1 %v22, label %partial.23, label %partial.19

partial.19:
  %v44 = phi ptr [ ... ]
  %v43 = phi ptr [ ... ]
  %v45 = load i32, ptr %v44
  %v47 = add i32 %v46, 1
  store i32 %v47, ptr %v43
  %v50 = getelementptr i32, ptr %v43, i32 1
  %v52 = icmp ne ptr %v50, %v51
  br i1 %v52, label %partial.19, label %while.end.1
```

v2 对应尾循环使用整数索引 GEP，且对齐和重叠计算在长度 guard 之前。v3 的 pass/CFG 顺序修复是有效的。

### 9.4 已确认：重复短调用的 store-vector 结构仍有成本

`overlap(500000,7)`：

| 版本 | Median |
|---|---:|
| v1 | 2.544 ms |
| v2 | 4.025 ms |
| v3 | 4.207 ms |

v3 transform 每次调用仍执行：

```llvm
entry:
  %v4 = icmp slt i32 0, %arg2
  %v51 = getelementptr i32, ptr %arg1, %arg2
  br i1 %v4, label %while.body.0, label %while.end.1
while.body.0:
  %v22 = icmp sge i32 %arg2, 8
  br i1 %v22, label %partial.23, label %partial.19
```

v3 相比 v1 增加了函数级 SIMD guard、较大的短循环前驱 phi 集合和更多参数 Spill。关键消融是 `-Dp6.vector.store=false`：该配置将 `overlap_short` 从 4.150 ms 降到 2.848 ms，而关闭 short-dot 或 guard-hoist 都没有效果。因此可确认 store-vector 版本化是回归的必要条件。

`same(500000,7)`、`distinct(500000,7)` 对默认配置已接近 v1，只有部分重叠输入显著退化。store-vector 代码存在时，重叠写转发加上较大热函数的精确微架构占比仍未单独测量。

### 9.5 v3 已修复：通用线性分块回归

`raw(1200,4093)`：

- v1：4.924 ms。
- v2：9.454 ms。
- v3：4.107 ms。

v2 在原始循环外插入 `block.inner.*` 分块循环，最终为 9 个块、66 条 IR 指令；v3 默认关闭 `BLOCK_LINEAR_LOOPS`，由地址递推生成 7 个块、60 条 IR 指令和 pointer PHI。这是明确的 v3 修复。

### 9.6 v3 已修复：双偏移动态上界

`offset` 的原始语义是同一数组读取 `a[i+2]` 与 `a[i-1]`。v3 在 `scalar-08-after-affine-versioning` 增加：

```llvm
offset.dispatch.73:
  %v73 = icmp sle i32 %v3, 2147483646
  br i1 %v73, label %offset.entry.73, label %while.body.4
```

快路径使用 pointer PHI 和常量位移读取，慢路径保留原整数索引循环。它没有删除 `i32` 回绕语义。

本地 21 轮中：

| Input | v1 | v2 | v3 |
|---|---:|---:|---:|
| `1200 4093` | 2.954 ms | 3.784 ms | 2.787 ms |
| `60000 63` | 2.474 ms | 3.273 ms | 2.323 ms |

### 9.7 未确认 Case B：没有发现 v1 外提而 v2/v3 丢失加载的本地证据

针对 `loop_subobjects`、`block_memory`、`cross_block_load`：

- `loop_subobjects`：三版都没有把会随循环更新的 `pair.count`/`data[1]` 错误外提；不变量 `pair.scale`、`data[0]` 在最终循环中都没有重新 load。
- `cross_block_load`：loop load 从 v1 的 6 降到 v2/v3 的 2。
- `block_memory`：循环内重复未知存储仍保守失效，没有发现 v1 可证明唯一而 v2/v3 无故失败的情况。

因此本轮**不把 Case B 认定为 B04 的实际原因**。v2/v3 的别名模型整体比 v1 更强；没有本地证据支持“v2/v3 丢失了 v1 的 load hoisting”。

## 10. 性能复现

### 10.1 全代理套件：CPU 0，21 轮

单位 ms。完整每轮样本见 `timings.csv`。

| Test | Input | v1 | v2 | v3 | v2/v1 | v3/v1 |
|---|---:|---:|---:|---:|---:|---:|
| sample | `1000000 7` | 3.570 | 3.586 | 3.583 | 1.004 | 1.004 |
| loop_fusion_perf | `5000000` | 5.116 | 3.223 | 3.282 | 0.630 | 0.642 |
| loop_blocking | `950000` | 3.324 | 2.786 | 2.810 | 0.838 | 0.845 |
| loop_fusion | `950000` | 3.243 | 2.943 | 2.864 | 0.907 | 0.883 |
| loop_alias_perf | `6000000` | 3.117 | 2.432 | 0.335 | 0.780 | 0.107 |
| specialization_loop | `4000000` | 4.440 | 1.795 | 1.710 | 0.404 | 0.385 |
| multiblock_inline | `4000000` | 4.466 | 3.754 | 3.943 | 0.841 | 0.883 |
| loop_address | `600000 11` | 3.345 | 1.331 | 1.359 | 0.398 | 0.406 |
| nested_loop | `220000 31 7` | 5.425 | 5.033 | 5.103 | 0.928 | 0.941 |
| nested_loop | `800000 5 -2` | 4.419 | 4.629 | 4.582 | 1.048 | 1.037 |
| dot_product | `1300 4096` | 3.441 | 2.199 | 1.456 | 0.639 | 0.423 |
| dot_product | `700000 7` | 3.636 | 17.197 | 4.171 | 4.730 | 1.147 |
| dot_product | `300000 17` | 3.512 | 2.896 | 2.033 | 0.825 | 0.579 |
| loop_vector | `1500 4093` | 2.999 | 2.520 | 1.661 | 0.840 | 0.554 |
| loop_vector | `500000 9` | 2.479 | 2.968 | 2.429 | 1.197 | 0.980 |
| array_transform_vector | `1500 4096` | 3.181 | 1.539 | 1.061 | 0.484 | 0.334 |
| array_transform_vector | `800000 5` | 2.753 | 4.305 | 2.884 | 1.564 | 1.048 |
| fixed_unroll | `800000 9` | 4.145 | 1.813 | 1.458 | 0.437 | 0.352 |
| matrix_multiply_blocked | `192` | 9.517 | 1.798 | 1.694 | 0.189 | 0.178 |
| matrix_multiply_blocked | `187` | 6.406 | 1.763 | 1.755 | 0.275 | 0.274 |
| mixed | `127` | 4.858 | 2.060 | 2.078 | 0.424 | 0.428 |
| matrix_update_blocked | `1024` | 5.700 | 4.654 | 4.681 | 0.816 | 0.821 |
| matrix_update_blocked | `1019` | 5.628 | 4.558 | 4.510 | 0.810 | 0.801 |
| offset | `1200 4093` | 2.954 | 3.784 | 2.787 | 1.281 | 0.943 |
| offset | `60000 63` | 2.474 | 3.273 | 2.323 | 1.323 | 0.939 |
| stride | `1200 4093` | 2.993 | 2.900 | 2.955 | 0.969 | 0.987 |
| stride | `60000 63` | 2.515 | 2.447 | 2.515 | 0.973 | 1.000 |
| raw | `1200 4093` | 4.924 | 9.454 | 4.107 | 1.920 | 0.834 |
| raw | `60000 63` | 5.594 | 6.946 | 5.454 | 1.242 | 0.975 |
| war | `1200 4093` | 4.941 | 6.149 | 4.031 | 1.244 | 0.816 |
| war | `60000 63` | 3.898 | 5.237 | 3.282 | 1.344 | 0.842 |
| waw | `1200 4093` | 8.472 | 7.531 | 4.288 | 0.889 | 0.506 |
| waw | `60000 63` | 6.485 | 5.862 | 3.521 | 0.904 | 0.543 |
| streams | `1200 4093` | 9.258 | 9.066 | 7.724 | 0.979 | 0.834 |
| streams | `60000 63` | 7.426 | 6.943 | 6.459 | 0.935 | 0.870 |
| cube | `1200 4093` | 2.147 | 2.483 | 2.469 | 1.156 | 1.150 |
| cube | `60000 63` | 2.516 | 2.151 | 2.132 | 0.855 | 0.847 |
| reverse | `1200 4093` | 2.812 | 2.947 | 2.848 | 1.048 | 1.013 |
| reverse | `60000 63` | 2.469 | 2.534 | 2.424 | 1.026 | 0.982 |
| producer | `1200 4093` | 4.966 | 4.241 | 3.531 | 0.854 | 0.711 |
| producer | `60000 63` | 4.751 | 3.939 | 3.267 | 0.829 | 0.688 |
| update | `1200 4093` | 3.732 | 5.904 | 3.766 | 1.582 | 1.009 |
| update | `60000 63` | 3.113 | 4.653 | 3.118 | 1.495 | 1.002 |
| sum | `1200 4093` | 2.179 | 2.518 | 2.545 | 1.156 | 1.168 |
| sum | `60000 63` | 2.436 | 2.347 | 2.322 | 0.963 | 0.953 |
| transpose | `1024` | 10.875 | 10.080 | 9.459 | 0.927 | 0.870 |
| transpose | `775` | 6.388 | 6.403 | 5.328 | 1.002 | 0.834 |
| allocation | `2000000` | 2.386 | 2.274 | 2.280 | 0.953 | 0.956 |
| same | `1500 4096` | 3.302 | 1.792 | 1.088 | 0.543 | 0.329 |
| same | `500000 7` | 2.868 | 3.725 | 2.678 | 1.299 | 0.934 |
| distinct | `1500 4096` | 3.314 | 1.767 | 1.068 | 0.533 | 0.322 |
| distinct | `500000 7` | 2.609 | 3.715 | 2.703 | 1.424 | 1.036 |
| overlap | `1500 4096` | 6.092 | 13.191 | 6.213 | 2.165 | 1.020 |
| overlap | `500000 7` | 2.607 | 4.017 | 4.197 | 1.541 | 1.610 |

总体几何平均：

| 对比 | 全部 54 输入 | `n<=8` 的 7 个输入 |
|---|---:|---:|
| v1/v2 | 1.092× | 0.642× |
| v1/v3 | 1.404× | 0.909× |
| v2/v3 | 1.286× | 1.416× |

“全部”有利于 v2/v3 的长循环和向量场景；“短输入”更接近当前 OJ 的剩余差距，但样本并不独立，不能作为隐藏 B04 估计。

### 10.2 关键回归：CPU 2，101 轮

| Test | Input | v1 | v2 | v3 | v3/v1 |
|---|---:|---:|---:|---:|---:|
| dot_product | `700000 7` | 3.655 | 17.121 | 4.173 | 1.142 |
| dot_product | `1300 4096` | 3.422 | 2.163 | 1.444 | 0.422 |
| sum | `1200 4093` | 2.184 | 2.503 | 2.460 | 1.126 |
| array_transform_vector | `800000 5` | 2.730 | 4.288 | 2.901 | 1.063 |
| same | `500000 7` | 2.741 | 3.751 | 2.783 | 1.015 |
| distinct | `500000 7` | 2.627 | 3.716 | 2.647 | 1.008 |
| overlap | `500000 7` | 2.544 | 4.025 | 4.207 | 1.654 |

原始每轮样本：

- `ablation_cpu2_101.csv`
- `alias_cpu2_101.csv`

### 10.3 独立交叉取证：CPU 0，21 轮

第二组 harness 选取 26 个代表 case，独立重新构建和计时。关键中位数：

| Case | v1 | v2 | v3 | v3/v1 |
|---|---:|---:|---:|---:|
| `dot_short(700000,7)` | 3.718 | 17.075 | 4.195 | 1.128 |
| `dot_long(1300,4096)` | 3.519 | 2.195 | 1.448 | 0.411 |
| `overlap_short(500000,7)` | 2.872 | 4.139 | 4.258 | 1.483 |
| `overlap_long(1500,4096)` | 6.029 | 13.118 | 6.031 | 1.000 |
| `raw_long(1200,4093)` | 5.106 | 9.600 | 4.102 | 0.803 |
| `offset_long(1200,4093)` | 3.156 | 3.804 | 2.981 | 0.945 |
| `vector_long(1500,4096)` | 3.248 | 1.547 | 1.082 | 0.333 |
| `vector_short(800000,5)` | 2.860 | 4.515 | 2.993 | 1.047 |

详细每轮样本和极小/极大值见：

- `forensics/b04_20261213/crosscheck/timing.csv`

## 11. 已确认原因与未确认假设

### 已确认

1. v1、v2、v3 的 `dot_product` frontend IR 完全相同；退化发生在优化管线。
2. v2/v3 的 `dot_product` 首次大分叉在 unroll/SIMD；v3 的短路径明显改善 v2，但不等价于 v1 的单回边标量循环。
3. v2/v3 对 `sum`、`cube` 先做二路展开，再尝试地址递推；地址递推无法把成对整数索引 body 恢复为 v1 指针 PHI。
4. v2 的通用线性分块造成 `raw` 额外循环嵌套，v3 默认关闭后修复。
5. v2 的长重叠 transform 每次迭代承担向量 guard 和整数索引回退；v3 的长度优先检查和指针尾循环修复了大部分。
6. v3 的双偏移版本化快路径确实使用 pointer PHI 和常量 displacement，而非仅增加向量 IR。
7. 没有本地证据支持“v2/v3 丢失了 v1 的别名感知加载外提”。
8. v3 `dot_short` 完全走 v1 式 reduction-free/partial-unroll-free 标量管线时为 3.558 ms，恢复了 v1 的 3.718 ms。
9. v3 `overlap_short` 仅关闭 store vectorization 即从 4.150 ms 恢复到 2.848 ms，而关闭 short-dot 或 guard-hoist 无效。

### 未确认

1. 隐藏 OJ B04 的测试组成未知。当前不能证明 `dot_product(7)`、`sum(4093)` 或 `overlap(7)` 就是 B04 的关键组成。
2. 没有 `perf` 工具和硬件计数器权限；Spill/Reload 是 Clang 静态注释，不是动态次数。
3. `overlap(500000,7)` 的 1.66 ms 差异中，函数级 guard、CFG/PHI 复杂度和重叠写转发的各自占比未单独测量。
4. 当前机器只有逻辑 CPU 0–7，CPU 0 是热/负载不稳定核之一；已用 CPU 2 的 101 轮复核关键结论，但不能保证 OJ 微架构相同。
5. 本地代理套件总体显示 v3 明显快于 v1，和单一 OJ B04 分数不能直接对齐。

## 12. v4 修复建议

本轮不实施修复。以下按风险与证据优先级排列。

### P0：让 pair unroll 保留或重新暴露 v1 指针递推

涉及：

- `src/main/java/impl/LoopUnroller.java`
  - `partialUnroll`
  - `applyPartial`
- `src/main/java/impl/ScalarOptimizer.java`
  - 普通 loop pass 顺序
  - `strengthReduceLoopAddresses`

当前行为：

```text
unroll(pair, integer index)
→ strength reduction
→ remainder still indexed
```

期望行为，二选一：

1. 在 pair unroll 前把可证明的地址 induction 降成 pointer PHI；pair clone 同时复制 pointer PHI 与 pointer increment。
2. 对“只有 index PHI + load + reduction”的简单标量循环禁止 pair unroll，或先运行地址递推再决定是否展开。

期望 IR：

```llvm
loop:
  %acc = phi i32 ...
  %ptr = phi ptr ...
  %v = load i32, ptr %ptr
  %acc.next = add i32 %acc, %v
  %ptr.next = getelementptr i32, ptr %ptr, i32 2
  %more = icmp ne ptr %ptr.next, %end2
  br i1 %more, label %loop, label %exit
```

期望 Assembly：

- 不重复计算整数 index；
- 不重复 `movslq`；
- 每两项使用一次 `addq $8` 指针推进；
- 保留一个回边比较。

正确性风险：

- 必须证明正单位步长、起点和终点不回绕。
- 成对尾路径必须保留一次剩余迭代。
- 对 RAW/WAR/WAW 不能因 pointer PHI 丢失迭代间别名判断。

预计收益：

- `sum(1200,4093)`、`cube(1200,4093)` 恢复 10%–15%；
- 也可能覆盖隐藏 B04 中“只有索引地址 + reduction”的标量循环。

验证：

1. `sum`/`cube` 的 frontend、after-unroll、final IR 金文件。
2. 奇数/偶数 trip count、trip 0/1、i32 边界。
3. 21 + 101 轮交替计时。
4. RAW/WAR/WAW 输出与 C `-fwrapv` 参考一致。

### P1：短点积回退改成真正的单回边 pointer loop

涉及：

- `LoopUnroller.applyVector`
- `LoopUnroller.emitShortDot`
- `LoopUnroller.canSeparateShortDot`
- `ScalarOptimizer.hoistLoopVersionGuard`

当前行为：

`count < 8` 进入 7 段 `simd.short.*`，每段含常量 GEP 和下一个长度的条件分支。

期望行为：

`count < 8` 进入一个由 pointer PHI 驱动的普通标量循环，不再复制 7 段 body。可以保留一次 `icmp sge count,8` 作为向量/标量选择。

期望 IR：

```llvm
dispatch:
  %can.vector = icmp sge i32 %count, 8
  br i1 %can.vector, label %simd, label %scalar
scalar:
  %ptr = phi ptr ...
  %acc = phi i32 ...
  ... load/mul/add
  %ptr.next = getelementptr i32, ptr %ptr, i32 1
  %more = icmp ne ptr %ptr.next, %end
  br i1 %more, label %scalar, label %exit
```

正确性风险：

- 必须保留原正 trip guard 和两数组边界关系。
- `count=0` 必须直接退出。
- 源/目标别名不影响只读点积，但每次 load 的地址必须与原循环一致。

预计收益：

- `dot_product(700000,7)` 有希望恢复 v3 当前剩余 14.2% 的大部分。
- 不牺牲 `count=4096` 的长向量路径。

验证：

- `count = 0..17, 63, 4093, 4096`；
- 每次外层迭代进入内层，确保 vector dispatch 外提正确；
- 与 v1、v3 当前版本在 101 轮 CPU 时间上比较。

### P1：避免重复短调用的函数级 vector guard

涉及：

- `LoopUnroller.applyStoreVector`
- `ScalarOptimizer.hoistLoopVersionGuard`
- `FunctionInliner`/函数特化（仅在选择实现方案时）

当前行为：

`transform` 每次调用都执行 `n>=8` 和可能的对齐/别名门控。

期望行为：

- 对循环体只包含同一调用、参数不变量且调用次数明显的场景，在调用方外层版本化；
- 或对完全相同的 `(callee, invariant n)` 创建函数级专用版本，避免每次重算 guard。

正确性风险：

- 必须有可靠副作用摘要；
- 参数地址、长度、写集合必须参与特化键；
- 函数体增长要受预算限制。

预计收益：

- `overlap(500000,7)` 的调用级控制流成本；
- `array_transform_vector(800000,5)` 剩余约 6%。

更强证据支持的实现方向是：

- 对运行时长度小于 8 或运行时别名检查失败的路径，直接进入与 v1 相同的 pointer scalar loop；
- 或把冷 vector/alias 检查体移到独立 outline 函数，避免每次短调用建立完整热栈帧；
- 不要全局关闭存储向量化。`vector_long` 的消融从 1.036 ms 退化到 5.510 ms。

验证：

- same/distinct/overlap、非零偏移实参、未知写调用；
- 检查特化函数数上限和输出顺序。

### P2：完善 unroll/SIMD 成本模型

涉及：

- `LoopUnroller.profitablePair`
- `LoopUnroller.mayHaveFullVector`
- `LoopUnroller.canSeparateShortDot`

建议增加的成本信号：

- pair body 是否仍含整数索引 GEP；
- 是否可形成 pointer PHI；
- 动态 trip count 的已知上界/区间；
- body 是否位于高调用次数外层循环；
- Clang `-O0` 下的 PHI/Spill 风险；
- 全向量路径是否有真实 `>=8` 次工作可摊销。

不建议直接按 IR 指令数评估 Clang `-O0`；应以 Assembly 临时量/Spill 和实测成本校准。

### P3：新的循环变换

只有当 P0/P1 在 OJ B04 上验证后才考虑：

- 通用跨迭代依赖模型；
- 多层循环交换；
- 新的 4×N 微内核；
- 动态四路展开。

当前没有证据支持先做这些高风险改造。

## 13. 原始数据索引

| 内容 | 路径 |
|---|---|
| 最终 IR/Assembly/exe | `forensics/b04_20261213/artifacts/` |
| 分阶段 IR | `forensics/b04_20261213/stages/` |
| 额外 LICM/别名样例 | `forensics/b04_20261213/extra/` |
| JVM 开关消融 IR/Assembly | `forensics/b04_20261213/ablations/` |
| 全部结构指标 | `forensics/b04_20261213/metrics.csv` |
| 54 输入 × 21 轮计时 | `forensics/b04_20261213/timings.csv` |
| CPU 2 × 101 轮关键计时 | `forensics/b04_20261213/ablation_cpu2_101.csv` |
| CPU 2 × 101 轮别名计时 | `forensics/b04_20261213/alias_cpu2_101.csv` |
| 环境元数据 | `forensics/b04_20261213/metadata.json` |
| 统一 IR/ASM/计时驱动 | `forensics/b04_20261213/forensic_run.py` |
| 消融驱动 | `forensics/b04_20261213/ablation_run.py` |
| 第二组独立 26-case 交叉取证 | `forensics/b04_20261213/crosscheck/` |
| Reduction 消融原始结果 | `forensics/b04_20261213/crosscheck/reduction-ablation/results.csv` |
| Store-vector/guard 消融原始结果 | `forensics/b04_20261213/crosscheck/ablations/results.csv` |
| Loop/ScalarEvolution 分析 | `forensics/b04_20261213/crosscheck/analysis/loops/`、`crosscheck/analysis/scev/` |
| 文件校验清单 | `forensics/b04_20261213/MANIFEST.sha256` |

## 14. 最终判断

当前最强证据支持两个 v4 优先目标：

1. **展开后保留标量指针递推。** 这对应 `sum`、`cube` 的 v1 → v2 → v3 未恢复问题，是明确存在的优化机会丢失。
2. **短点积选择真正的 pointer scalar epilogue，而不是 7 段分支链。** 这对应 v3 比 v1 仍慢 14.2% 的本地热点，且与 OJ B04 的 13.39% 差距最接近。

v3 已修复 v2 的多个问题，尤其是分块回归、长重叠数组、向量尾部和双偏移版本化。不能因为 OJ B04 仍低于 v1 就重启全面优化；应先完成 P0/P1 的最小结构修复，并用与 OJ 同样的 50/50 计分方式验证。
