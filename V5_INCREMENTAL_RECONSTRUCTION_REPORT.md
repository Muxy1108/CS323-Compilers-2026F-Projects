# Project 6 v5 增量重建与候选选择

历史回测表明，本文最初的 B04 代理把 v1 与 v4 的性能方向排反了。后续重建另用 27 个冻结输入验证，可单独查看其与历史 OJ 的误差。本文原 B04 表格保留作回归证据。ABC 的首投价值限于有对照的诊断实验。[B04 代理回测](v5_experiments/B04_PROXY_CALIBRATION.md) · [后续重建与 27 个冻结输入](v5_experiments/B04_PROXY_REBUILD.md)

## 源码身份与隔离

| 版本 | 归档锚点 | 实际构建的提交包 | SHA-256 |
| --- | --- | --- | --- |
| R1 | `ad5b25f` | `submission_v1.zip` | `9c26b62476b194a74c7de775a9a9e0f96112f8d0f92f3e98caa7fa42aca25fc4` |
| R2 | `1f1b747` | `submission_V2.zip`，当前小写文件名对应同一 Git blob | `41a4f24b80dffe81730cffacda401262f99bcd09dce1b8f5ddf3118c12e3c30d` |
| R3 | `ad6feed` | `submission_v3.zip` | `6eeb871268fe51cb268ef47f0e5831f65e8cc5485301c93b810cef3ab9e20de3` |
| R4 | `96b7dbc` | `submission_v4.zip` | `ef517e3aa9ba4050a083356d7c17307c5cf9c9abe2f14672d589b357faf51df6` |

v4 的归档与该提交及检查时 HEAD 的 `Splc.g4` 和 11 个实现 Java 文件逐字节一致。检查时这些路径没有未提交或新增源码。现存的未跟踪 `config/` 无需参与构建。仓库保存了本地提交包与源码证据，未从 OJ 服务器重新下载归档。R2 与 R3 的包也和对应源码树一致。R1 的 `IrInstruction.java` 和 `ScalarOptimizer.java` 在同一提交的源码树与 ZIP 中不同。本轮依照 v1 提交包重建 A，避免把打包后的本地修改算入历史 v1。

初始分支为 `project6`，唯一正式 worktree 位于仓库根目录。实验把固定框架和归档安装到 `/tmp/v5-incremental`，各候选各自编译。没有改动正式编译器、运行时、构建脚本或已有提交包。完整归档、文件级哈希和框架 Git blob 可用于离线重建。 [R4 提交包](v5_experiments/evidence/R4-submission_v4.zip) · [归档、源码与构建环境](v5_experiments/evidence/provenance.json)

## A 的正确性修复

| 改动 | 理由与影响 |
| --- | --- |
| 保留 entry 与作用域 alloca 块的边 | v1 已生成 `stacksave/stackrestore`。CFG 合并原可把大型作用域 alloca 吸入固定栈帧，导致不必要的并存分配。 |
| SROA 仅沿类型匹配的常量子对象路径建模 | 动态或无法解析的 GEP 使根对象逃逸。聚合 SSA 替换沿用已知别名映射，避免引用已移除的 load。 |
| 约束 LICM 的加载 | 只有已证明可解引用的加载，或进入循环就会执行的 header 加载，才可提升。未知地址、调用和未建模的内存指令采用保守判断。 |
| 证明地址的支配关系、仿射偏移和 i32 无回绕 | 确保基址在预头可用。证明失败则保留原整数地址，不生成依赖无回绕假设的 pointer PHI。 |
| 识别实际回边比较 | Pointer Termination 只重写真正控制回边的条件，同时要求正向单位步长、严格上界和可证明的循环入口。 |
| 按 SSA 名称统一应用替换 | 多地址递推共同出现时正确移除旧 GEP，保留循环外仍使用的值。 |

A 保留 v1 的单块函数内联、SROA、标量流水线、LICM、Pointer PHI 和适用时的 Pointer Termination。v1 实际归档没有后来版本的块间转发或 DSE。Opaque pointer、部分重叠、写入摘要等新路径的合法性约束随 C 接入。A 没有引入任何新增向量或循环变换。 [Safe-v1 细节及专项复现](v5_experiments/safe-notes.md)

## 模块与依赖

| 模块 | 构成与主要边界 |
| --- | --- |
| B · IPO | 多块、调用链和常量实参特化，直接标量尾递归改写，对发生内联的函数重跑原标量管线。支持四个独立的 `spl.v5.ipo.*` 开关。 |
| C · Memory | 放在内联之后。包括符号 i32 下标、局部范围、跨块 load 可用性和有限的 join PHI、跨块标量 DSE、保守的 FunctionEffects 写摘要。B 与 C 可独立应用。增强版 aggregate SROA 仍未移植，A 已包含聚合合法性修正。 |
| D1 · 完全展开 | 小的可证明常量行程数，保留展开后标量清理。 |
| D2 · 动态部分展开 | 双迭代与标量尾部，使用不触发 i32 溢出的 guard。 |
| D3 / D4 · 向量归约 / 向量写入 | 共用 D34 的向量 IR 表示与发射器，有独立开关。新增检查要求基址在循环内不变，排除将对角线访问视为连续。 |
| D5 · 融合 | 仅融合相邻且迭代域一致的纯标量循环，拒绝跨阶段数据依赖、内存和调用。 |
| D6 · Cache Blocking | v4 的通用线性分块缺省关闭，本次未重启。矩阵内的列分块属于 D9。 |
| D7 · Affine recurrence | 在 A 已证明合法的只读单块 i32 递推上，共用基址、起点和步长相同的 pointer stream。 |
| D8 · 双偏移版本化 | 保留原整数路径，在有符号不回绕 guard 支配的克隆路径复用 A 的 pointer 递推。 |
| D9 · 4×8 微内核 | 源级匹配规范三重乘法累加。仅引入固定 4×8 和必要的列分块。检查索引、形状和别名，必要时执行原循环。复用 D34 的向量文本 IR 支持，缺省不启用 D3 或 D4。 |
| D10 · 成本模型 | 用 D4 默认策略与 `p6.v5.store-policy=false` 对照，验证向量 store 行程门槛和短路径。v4 的短归约和 pointer 优先策略已分别受 D3、D2 所选的合法性与成本限制约束。 |
| E · 标量 | 计数归约闭式计算和常量幂乘法成本分别可关闭。动态除法、取模以及原有标量化简继续使用 v1 的既有代码。 |

D9 根据 SPL AST、类型和运行时条件识别通用语义形态。其他变换同样依据 IR、控制流、依赖与成本。性能用例名称、输入和识别指纹均在实验驱动器内。 [IPO 和内存实现细节](v5_experiments/IPO_MEMORY_PORTS.md) · [循环与标量实现细节](v5_experiments/loop-scalar-notes.md) · [补丁](v5_experiments/patches/)

## 套件与测量方法

统一套件合并 46 个现有 examples、22 个边界输入、35 程序／57 输入、32 程序／54 输入、独立 26 项 crosscheck、11 项既有代表性输入。新增 9 个程序／34 个输入和 9 个专项 fixture，按源程序及输入去重后为 **86 个程序、176 个输入**。测试保留零次、单次、奇偶尾部、未对齐、作用域回收、i32 及聚合相关输入。矩阵回退和对角线向量专项另行验证。

B04 扩展覆盖三维非矩形域、二维 stencil 和循环携带依赖、跨步及逆序访问、结构体数组、长循环调用、多个数组读写、大小和长宽比变化、动态边界与混合矩阵。统一套件中的 B01～B05 名称仅用于本地分类。

所有候选采用 OpenJDK 17.0.21.1、ANTLR 4.13.2 和 LLVM／Clang 19.1.1。构建运行 `make test`、`javac --release 17 -Xlint:all -Werror`，再对每个程序集独立运行 `opt-19 -passes=verify`、`clang-19 -O0` 和逐字节 stdout 校对。参考来自已有 fixture 或独立 C 程序，以 `-fwrapv` 实现 i32 语义。涉及有副作用的 C 调用显式排序。全组统一使用 128 MiB 栈，以覆盖历史版本的百万层递归 fixture。固定测试脚本的临时路径通过外层 Python 包装重定向至实验目录。候选源码和正式框架保持其正常入口。

历史四版均采用提交包自身默认开关。R4 的矩阵乘默认开启，配置为 4 行、8 lanes、无 B 面板打包和 K 分块。矩阵更新与通用 cache blocking 关闭。Loop Fusion、Vector Store、提前归约、双偏移版本化、常量幂预算及 `p6.v31` 的三项策略开启。只重优化变更 caller、跨合并点的增强转发及 affine guard hoist 保持关闭。候选使用各补丁默认值及记录的 JVM profile 参数。诊断计数写 stderr，最终三个 ZIP 在关闭诊断计数的正常入口下生成与计时完全一致的 IR。 [逐候选源码与开关](v5_experiments/evidence/candidates.json)

计时固定逻辑 CPU 2，使用相同 x86-64 编译默认值、输入、运行时和输出检查。对不同二进制在各轮以固定种子随机打乱顺序。字节完全相同的程序共用一组测量，原始记录保存实际测量对象。用子进程 user+system CPU 时间，另外记录 wall time。规模较小的功能 fixture 只参加正确性筛选。预先指定 77 个性能输入，要求至少一个版本的试跑达到 1.5 ms。对闭式归约等降至进程启动量级的结果，CPU 时间衡量整次程序运行，报告保留其量级限制。

分类几何平均使用各输入的 `median(T_R4)/median(T_candidate)`，权重依次为 0.20、0.15、0.20、0.35、0.10。75% 分位的配对加速比仍小于 `1/1.10` 时，记为稳定退化超过 10%。原始 CSV 给出全部轮次，汇总给出中位数、最小值、最大值、IQR 和配对比值。共享主机的时钟、频率和其他来宾负载不可完全观测。重复轮次用于区分波动与可重现差异。 [输入清单与输出哈希](v5_experiments/evidence/suite.json)
## 正确性筛选结果

| 构建 | make test / Java 17 lint | 统一套件通过 | LLVM 错误 | 退出失败 | 输出不匹配 |
| --- | --- | ---: | ---: | ---: | ---: |
| R1 | 通过 / 通过 | 170/176 | 5 | 1 | 0 |
| R2 | 通过 / 通过 | 168/176 | 0 | 2 | 6 |
| R3 | 通过 / 通过 | 173/176 | 0 | 1 | 2 |
| R4 | 通过 / 通过 | 173/176 | 0 | 1 | 2 |
| A | 通过 / 通过 | 176/176 | 0 | 0 | 0 |
| B | 通过 / 通过 | 176/176 | 0 | 0 | 0 |
| C | 通过 / 通过 | 176/176 | 0 | 0 | 0 |
| D1 | 通过 / 通过 | 176/176 | 0 | 0 | 0 |
| D2 | 通过 / 通过 | 176/176 | 0 | 0 | 0 |
| D3 | 通过 / 通过 | 176/176 | 0 | 0 | 0 |
| D4 | 通过 / 通过 | 176/176 | 0 | 0 | 0 |
| D5 | 通过 / 通过 | 176/176 | 0 | 0 | 0 |
| D7 | 通过 / 通过 | 176/176 | 0 | 0 | 0 |
| D8 | 通过 / 通过 | 176/176 | 0 | 0 | 0 |
| D9 | 通过 / 通过 | 176/176 | 0 | 0 | 0 |
| D10off | 通过 / 通过 | 176/176 | 0 | 0 | 0 |
| E | 通过 / 通过 | 176/176 | 0 | 0 | 0 |
| Ecount | 通过 / 通过 | 176/176 | 0 | 0 | 0 |
| Epower | 通过 / 通过 | 176/176 | 0 | 0 | 0 |
| ABC | 通过 / 通过 | 176/176 | 0 | 0 | 0 |
| ABCE | 通过 / 通过 | 176/176 | 0 | 0 | 0 |
| ABCD1 | 通过 / 通过 | 176/176 | 0 | 0 | 0 |
| ABCD9 | 通过 / 通过 | 176/176 | 0 | 0 | 0 |
| ABCED1 | 通过 / 通过 | 176/176 | 0 | 0 | 0 |
| ABCED4 | 通过 / 通过 | 176/176 | 0 | 0 | 0 |
| ABCED14 | 通过 / 通过 | 176/176 | 0 | 0 | 0 |
| ABCED9 | 通过 / 通过 | 176/176 | 0 | 0 | 0 |
| ABCED19 | 通过 / 通过 | 176/176 | 0 | 0 | 0 |
| ABCED149 | 通过 / 通过 | 176/176 | 0 | 0 | 0 |

R1 在 `loop_diagonal`、`loop_gep_chain` 和三个新增用例出现 verifier 错误，零次 LICM 用例在本机崩溃。R2 额外暴露未对齐向量访问、动态别名和部分重叠问题。R3、R4 均在 `ipo_tail_parameter_swap` 得到 504，参考为 608。在 `memory_dse_call_read` 得到 `0, 7`，参考为 `15, 7`。两版在 `licm_zero_trip` 上均为 SIGSEGV。历史版本只用于回顾与对照。R2 的两个长 `symbolic_calls` 输入未进入其性能对比。 [逐版本逐输入结果](v5_experiments/evidence/verification.csv.gz)

初筛的 25 个重建配置另通过 2,900 次独立差分执行。每配置覆盖 113 个由固定种子生成的合法输入，以及 `matrix_guards`、`pair_signed_limit`、`vector_diagonal` 三个专项。向量模块在重建中发现过二维对角线误向量化，修复地址不变性及有符号边界后重新构建、验证和测量。 [附加差分结果](v5_experiments/evidence/stress.csv)

## 独立重建与消融

| 版本 | B01 | B02 | B03 | B04 | B05 | 加权 | A 参考 B04 | 相对 R4 稳定慢 >10% |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| R1 | 0.619 | 0.487 | 0.767 | 0.702 | 0.429 | 0.628 | 1.007 | 46 |
| R2 | 1.004 | 0.565 | 0.700 | 0.830 | 0.441 | 0.739 | 1.190 | 32 |
| R3 | 1.004 | 0.992 | 0.980 | 0.980 | 1.000 | 0.989 | 1.405 | 5 |
| R4 | 1.000 | 1.000 | 1.000 | 1.000 | 1.000 | 1.000 | 1.434 | 0 |
| A | 0.619 | 0.487 | 0.767 | 0.697 | 0.429 | 0.627 | 1.000 | 47 |
| B | 0.936 | 0.495 | 0.773 | 0.702 | 0.429 | 0.685 | 1.006 | 42 |
| C | 0.620 | 0.480 | 0.779 | 0.707 | 0.429 | 0.631 | 1.014 | 42 |
| D1 | 0.619 | 0.513 | 0.767 | 0.719 | 0.429 | 0.638 | 1.031 | 46 |
| D2 | 0.673 | 0.530 | 0.759 | 0.697 | 0.440 | 0.645 | 1.000 | 45 |
| D3 | 0.619 | 0.487 | 0.767 | 0.697 | 0.429 | 0.627 | 1.000 | 47 |
| D4 | 0.619 | 0.487 | 0.857 | 0.697 | 0.429 | 0.641 | 1.000 | 45 |
| D5 | 0.619 | 0.502 | 0.767 | 0.697 | 0.429 | 0.629 | 1.000 | 46 |
| D7 | 0.619 | 0.487 | 0.780 | 0.697 | 0.429 | 0.629 | 1.000 | 45 |
| D8 | 0.619 | 0.487 | 0.767 | 0.695 | 0.429 | 0.626 | 0.996 | 47 |
| D9 | 0.619 | 0.487 | 0.767 | 0.780 | 0.429 | 0.651 | 1.118 | 44 |
| D10off | 0.619 | 0.487 | 0.872 | 0.697 | 0.429 | 0.643 | 1.000 | 45 |
| E | 0.619 | 0.889 | 0.767 | 0.697 | 0.998 | 0.746 | 1.000 | 42 |
| Ecount | 0.619 | 0.889 | 0.767 | 0.697 | 0.429 | 0.686 | 1.000 | 44 |
| Epower | 0.619 | 0.487 | 0.767 | 0.697 | 0.998 | 0.682 | 1.000 | 45 |

## 组合实验

| 版本 | B01 | B02 | B03 | B04 | B05 | 加权 | A 参考 B04 | 相对 R4 稳定慢 >10% |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| ABC | 0.941 | 0.489 | 0.785 | 0.711 | 0.429 | 0.689 | 1.019 | 38 |
| ABCE | 0.941 | 0.907 | 0.785 | 0.711 | 0.998 | 0.823 | 1.019 | 33 |
| ABCD1 | 0.941 | 0.514 | 0.785 | 0.729 | 0.429 | 0.701 | 1.046 | 38 |
| ABCD9 | 0.941 | 0.489 | 0.785 | 0.801 | 0.429 | 0.719 | 1.148 | 35 |
| ABCED1 | 0.941 | 0.954 | 0.785 | 0.729 | 0.998 | 0.837 | 1.046 | 33 |
| ABCED4 | 0.941 | 0.907 | 0.877 | 0.711 | 0.998 | 0.841 | 1.019 | 31 |
| ABCED14 | 0.941 | 0.954 | 0.877 | 0.729 | 0.998 | 0.855 | 1.046 | 31 |
| ABCED9 | 0.941 | 0.907 | 0.785 | 0.801 | 0.998 | 0.858 | 1.148 | 30 |
| ABCED19 | 0.941 | 0.954 | 0.785 | 0.821 | 0.998 | 0.872 | 1.178 | 30 |
| ABCED149 | 0.941 | 0.954 | 0.877 | 0.821 | 0.998 | 0.892 | 1.178 | 28 |


D10off 是 D4 禁用短 store 策略的对照。Ecount 和 Epower 分别只启用计数归约和常量幂预算。组合名按其后缀叠加模块，例如 ABCED149 包含 A、B、C、E、D1、D4、D9，D3 关闭。A+B 和 A+C 即独立表中的 B、C。

最终属于计时集的 76 项全部跑了 21 轮，B01/B02/B03/B04/B05 分别为 5/13/19/34/5 项。一个较短的三维输入试跑不足 1 ms，只参加正确性筛选。R2 分数基于其可比较的 74 项，和 76 项候选分数的比较只作参考。 [R4 基准明细](v5_experiments/evidence/per-input-final-R4.csv) · [A 基准明细](v5_experiments/evidence/per-input-final-A.csv) · [21 轮 CPU 与 wall 原始记录](v5_experiments/evidence/raw-final.csv.gz) · [入选记录](v5_experiments/evidence/selection-independent.csv)

归档中的 `raw-independent` 和 `raw-confirmation` 是前期筛查记录，包含修正前的部分向量配置。表格和候选选择采用修正后重新构建的 `raw-final`、`raw-finalist-confirmation` 和 `raw-finalists`。

## 触发与拒绝统计

| 模块对照 | 应用或命中 | 合法性拒绝 | 成本拒绝 |
| --- | --- | ---: | ---: |
| B · ipo | single 60，multi 15，chain 9，specialized 35，tail 3 | 41 | 6 |
| C · memory | forward 68，join 10，dse 1，effects 257 | 263 | 0 |
| D1 · D1 | applied 6 | 224 | 0 |
| D2 · D2 | applied 22 | 158 | 25 |
| D3 · D3 | applied 1 | 231 | 0 |
| D4 · D4 | applied 6 | 231 | 0 |
| D5 · D5 | applied 1 | 228 | 0 |
| D7 · D7 | applied 4 | 152 | 0 |
| D8 · D8 | applied 1 | 120 | 108 |
| D9 · D9 | applied 3 | 168 | 0 |
| D10off · D4 | applied 6 | 231 | 0 |
| E · E-counted | applied 3 | 2 | 0 |
| E · E-power | applied 2 | 0 | 0 |
| ABC · ipo | single 60，multi 15，chain 9，specialized 35，tail 3 | 41 | 6 |
| ABC · memory | forward 84，join 10，dse 3，effects 258 | 280 | 0 |
| ABCED149 · D9 | applied 3 | 168 | 0 |
| ABCED149 · D1 | applied 7 | 132 | 0 |
| ABCED149 · D4 | applied 6 | 126 | 0 |
| ABCED149 · ipo | single 60，multi 18，chain 9，specialized 35，tail 3 | 35 | 11 |
| ABCED149 · memory | forward 116，join 10，dse 24，effects 294 | 382 | 0 |
| ABCED149 · E-counted | applied 4 | 2 | 0 |
| ABCED149 · E-power | applied 2 | 0 | 0 |

计数为编译期事件，重优化或迭代可能再次访问同一位置。C 的 effects 统计保留的可用事实，join 是 forward 的子集。D10 的两个配置共用 D4 的静态命中统计，运行时分支会按输入选择具体实现。D3 在原 `vector_offset` 功能用例命中，主计时集与 A 的二进制一致。对其吞吐的观察来自另行放大的补充探针。 [逐程序事件](v5_experiments/evidence/pass-events.csv.gz) · [IR 与汇编结构](v5_experiments/evidence/structure.csv.gz)

## 权重敏感性与 Pareto frontier

| 候选 | 默认权重 | 等权 | B04 权重 0.20 | 0.50 | 0.65 |
| --- | ---: | ---: | ---: | ---: | ---: |
| A | 0.627 | 0.586 | 0.611 | 0.642 | 0.658 |
| B | 0.685 | 0.641 | 0.681 | 0.689 | 0.693 |
| C | 0.631 | 0.588 | 0.614 | 0.648 | 0.665 |
| E | 0.746 | 0.783 | 0.758 | 0.735 | 0.723 |
| ABC | 0.689 | 0.643 | 0.685 | 0.694 | 0.699 |
| ABCE | 0.823 | 0.862 | 0.851 | 0.796 | 0.769 |
| ABCD9 | 0.719 | 0.659 | 0.701 | 0.737 | 0.755 |
| ABCED14 | 0.855 | 0.894 | 0.887 | 0.824 | 0.795 |
| ABCED19 | 0.872 | 0.896 | 0.884 | 0.860 | 0.848 |
| ABCED149 | 0.892 | 0.916 | 0.909 | 0.875 | 0.858 |

其余权重按默认相互比例缩放。在本轮 29 个主表配置中，五类几何平均组成的实测 Pareto frontier 只有 ABCED149。它在各套权重下均领先通过正确性筛选的配置。相对 A，它的五类加速比分别为 1.519×、1.959×、1.144×、1.178×、2.323×。相对 R4，B02 为 0.954×，B01、B03、B04 分别为 0.941×、0.877×、0.821×，均低于 0.98×。核心功能取舍依然存在。 [完整评分及敏感性](v5_experiments/evidence/summary-final-R4.csv)


## 最坏退化与 IR、汇编证据

| 用例 | R4 中位数，范围 µs | ABCED149 中位数，范围 µs | 观察 |
| --- | ---: | ---: | --- |
| `array_transform_vector 1500 4096` | 1053，1010–1534 | 3186，3062–5233 | R4 中有 4 个向量型 IR 项。D4 对此迭代形态未应用，重建候选只有标量载入和写回。 |
| `dot_product 1300 4096` | 1438，1384–2684 | 3237，3127–5717 | R4 含向量累加和标量尾部。候选保留 4 个 pointer PHI，D3 没有匹配该形态。 |
| `waw 1200 4093` | 4324，4199–5425 | 8265，8105–10003 | R4 循环内静态 i32 load 为 0，重建版有 2 个。R4 生成部分展开块，重建版保留原多个 pointer stream。 |
| `matrix_multiply_blocked 192` | 1724，1619–3151 | 1585，1463–2191 | D9 生成 4×8 归约及受 guard 控制的原循环回退。ABC 为 9666 µs。 |
| `mixed 127` | 2077，1985–3939 | 2251，2141–4571 | ABC 为 4275 µs，A 为 3516 µs。D9 恢复了矩阵快路，该输入仍显示普通路径和矩阵路径布局交互。 |
| `counted 12000000 11` | 324，293–635 | 324，293–635 | ABC 为 5851 µs。E 删除循环后与 R4 二进制一致，剩余时间接近进程启动量级。 |
| `power 1000000 7` | 1714，1641–2136 | 1710，1634–2178 | ABC 为 14209 µs。常量幂预算去掉循环中的两处幂函数调用。 |

对性能候选相对 R4 的初筛，28 项达到稳定退化门槛。下面列出涉及程序和检查到的代码差异。推断未隔离到单个 pass 的项目保留为结构线索。

| 输入组 | 核对结果 |
| --- | --- |
| `loop_fusion_perf`、`loop_blocking` | 前者在 R4 合并循环，汇编指令行由 52 降至 34，D5 在独立列改善但覆盖有限。后者的 v4 代码走早期标量化和展开路径，重建版保留三个 pointer PHI。当前证据无法把差异归因于通用 cache blocking。 |
| `loop_address`、`fixed_unroll` | D1 将 ABC 的两条路径分别从 3153 降至 1637 µs 和从 4181 降至 1690 µs。后者 pointer PHI 消失是完全展开的直接结果。R4 的完整循环布局仍更快。 |
| `dot_product` 三种规模、`loop_vector`、`array_transform_vector`、`matrix_update_blocked` 两种规模、`producer` 两种规模 | R4 在这些程序生成向量累加或向量写入。重建版选择的 D4 子集对这些程序没有命中。数组变换和矩阵更新的地址及 CFG 前提仍限制端口覆盖。 |
| `offset` 两种规模、`streams` 两种规模 | R4 的 `offset` 有 guard 支配的多偏移快路径，独立 D8 也触发，但两个长短输入没有可重复收益。C 后 `streams` 的循环内 GEP 由 A 的 10 增至 15，Spill 标注却由 53 降至 48。D7 降到 8 个循环内 GEP 和 8 个 pointer PHI，整体收益不足以进入组合。 |
| `raw`、`war` 两种规模、`waw` 两种规模、`update` 两种规模 | R4 的依赖处理、冗余加载消除及部分展开生成不同的访存和 CFG。候选在前三类仍保留更多循环内 load 或 GEP。在 `update`，R4 与候选 load 数相同，GEP 为 6 对 10，汇编证据不足以把差异分配给某个单独的 pass。 |
| `transpose` 两种规模、`allocation`、`tensor_triangular` 长外短内 | 转置仍是源顺序与目标跨步访存，CPU 波动大，单次排序不可靠。分配代理中 C 已将循环内加载从 3 降为 0，保留 3 个循环内 store，R4 为 1 个。三维代理中候选的循环 GEP 为 13，R4 为 6，Spill 标注为 35 对 25。 |
| 额外 A 对照的 `join`、`mixed`、短 `overlap` | C 将 `join` 的循环内 load 从 5 降至 1，但 join PHI 增加搬运，Spill/Reload 标注从 6/11 至 9/14。C 使 `mixed` 少一个 load、增加 spill 和指令，退化在 ABC 中仍可复现，D9 抵消该局部回退。D2 在短重叠循环插入配对及尾部，实际命中且相对 A 降速，故淘汰。 |

A 和 R1 的组间差异很小，A 对 R1 的加权比约 0.998×。代表性四个程序的汇编字节一致。动态递推条件缺少无回绕证明时，A 会多保留整数地址计算；在 `mixed`，A 反而从 R1 的 4867 µs 降到 3516 µs。保留 A 的合法性修复不要求所有循环具有相同 LLVM CFG。

D9 把 `matrix_multiply_blocked` 的矩阵区域改为 4×8 向量 PHI，仍有标量备用路径。静态块、Spill/Reload 数因此增加。这些标注包含冷路径，不能从整模块行数推出热路径成本。B 将 `call_effects` 的静态用户调用减少四处，C 与其叠加时回收其中一部分增量指令。两模块在 `loop_gep_chain` 均保留 2 个 pointer PHI。C 使 `cross_block_load` 的静态 i32 load 从 7 减至 1。

[61 轮原始数据](v5_experiments/evidence/raw-finalist-confirmation.csv.gz) · [61 轮逐项汇总](v5_experiments/evidence/per-input-finalist-confirmation-R4.csv) · [可解压的 IR 与汇编](v5_experiments/evidence/selected-ir-asm.tar.gz)

D3 的动态起点探针在 1,500,003 和 2,600,000 上界分别实测 31 轮。相对 A 约为 1.08×、1.08×，而主计时集未命中。这里有局部吞吐收益，但不足以判断 D3 对更复杂的 B04 形态有广泛收益。 [D3/D4 探针原始记录](v5_experiments/evidence/raw-vector-probe.csv.gz)

组合中 E 将 B02 和 B05 的缺口大幅收窄，D9 恢复矩阵主项，D4 主要恢复 B03 的不重叠数组长路径，D1 改善固定迭代。收益以组合实测为准。D2、D5、D7、D8 均未进入最终性能包，D3 不随其向量 IR 基础设施开启。

## 最终三份候选与首次 OJ 决策

最后一轮把三个交付配置、成本策略对照、R1、R4、A 放回同一 76 输入会话，每个输入重新随机交错测量 21 轮。关闭 D10 的较高门槛和短标量 pair 路径后，只有六个 alias 相关计时输入的二进制发生变化。另行交错测量 61 轮，`same` 和 `distinct` 的短输入均由约 2.95 ms 下降到 2.61 ms，短 `overlap` 从 3.10 ms 降到 2.60 ms。三个长输入在波动范围内接近。启用矩阵内核与维持短 store 策略是可分别控制的决定。 [成本策略 61 轮原始记录](v5_experiments/evidence/raw-store-combination.csv.gz)

| 角色 / 版本 | 组成 | B01/B02/B03/B04/B05 对 R4 | 加权 | 等权 | B04 权重 0.20 / 0.50 / 0.65 |
| --- | --- | --- | ---: | ---: | --- |
| Performance · ABCED149off | A+B+C+E+D1+D4+D9，D10 store 策略关 | 0.920 / 0.962 / 0.897 / 0.823 / 1.001 | **0.894** | 0.919 | 0.911 / 0.877 / 0.860 |
| Conservative · ABC | A+B+C | 0.920 / 0.494 / 0.785 / 0.711 / 0.431 | 0.688 | 0.642 | 0.683 / 0.693 / 0.699 |
| Diagnostic · ABCD9 | A+B+C+D9，D34 仅提供 IR 支持 | 0.920 / 0.494 / 0.785 / 0.801 / 0.431 | 0.717 | 0.658 | 0.699 / 0.736 / 0.755 |
| 成本策略对照 · ABCED149 | Performance 另开启 D10 store 策略 | 0.920 / 0.962 / 0.877 / 0.823 / 1.001 | 0.890 | 0.915 | 0.906 / 0.874 / 0.858 |

最终候选会话的五维 Pareto frontier 是 ABCED149off。它的 B04 为 A 的 1.174×，B01 与 B03 分别为 A 的 1.459× 和 1.171×。相对 R4 仍有 22 项稳定退化，最坏项目是长 `array_transform_vector`，0.327×。相对 A，超过 10% 的两个稳定退化均为 `join` 的不同输入。ABC 的 B04 接近 A，ABCD9 则把 B04 从 0.711× 提到 0.801×。两者的 B02、B05 代理差距主要受 E 的闭式计数归约和幂探针影响。v1 与 v4 的历史 OJ B02、B05 却相近，因此本地分数对首次提交的诊断取舍有明确限制。 [最终 21 轮原始数据](v5_experiments/evidence/raw-finalists.csv.gz) · [最终评分](v5_experiments/evidence/summary-finalists-R4.csv) · [A 基准最终复测](v5_experiments/evidence/summary-finalists-A.csv)

| 角色 | 本地提交包 | 包 SHA-256 |
| --- | --- | --- |
| Performance | [v5-performance.zip](v5_experiments/candidates/v5-performance.zip) | `81b158ac3d45acbde6eb9e4e37b5742d2f618256e29a3a35c6ee16c317cd176c` |
| Conservative | [v5-conservative.zip](v5_experiments/candidates/v5-conservative.zip) | `542e250f73b719533a2a6bb4ef48f04928644d6cc051d27f2c4c8dcce690a6ec` |
| Diagnostic | [v5-diagnostic.zip](v5_experiments/candidates/v5-diagnostic.zip) | `24f6e31771a055861c1374ea5d542538822b9479ffb61b279d6922f8dd35f260` |

每个 ZIP 都从隔离目录的 `make handin` 生成。使用固定 `oj-compile.sh` 解包重新构建后，无需 JVM 优化参数即可逐字节复现其 86 个程序的计时 IR。三份包都在默认 8 MiB 栈下通过百万层尾递归 smoke test。性能包把 D4 开启、D10 关闭写入源码默认配置。共 26 个重建配置通过 176/176，另有 3,016 次输入差分和专项校验通过。 [包复现日志及源码清单](v5_experiments/candidates/)

**若首次人工提交的目标是进行可解释的对照实验，建议 Conservative（ABC）。** 历史 B04 从 v1 的 1.8022 降到 v2 的 1.5595，到 v4 的 1.5601 仍未恢复；B01、B03 则从 v1 的 1.5357、1.4802 提高到 v4 的 1.7002、1.5893。ABC 将这个对照压缩为“在 v1 循环上加入 IPO 与内存优化”，避免首次就同时改变归约、展开、向量写入和矩阵内核。它在本地保留了 A 的 B04 水平，且 B01 明显改善。一次 OJ 结果即可决定后续是否值得引入新增循环变换。Performance 是适合后续验证的本地综合配置。

| 首次 OJ 结果 | 剩余额度的用法 |
| --- | --- |
| 50/50，B04 接近 1.80，B01/B03 接近 v4 | ABC 达成主要假设。若还要验证收益上限，可选择 Performance 比较整体五项，预留一次恢复已知表现的额度。 |
| 50/50，B04 接近 v1，B01/B03 有清晰缺口 | 用缺口决定单模块验证。B01 优先核对 IPO 子开关，B03 优先核对 C 的作用和与 B 的交互。已有 ABC 和 A+B/A+C 对照支持缩小提交差异。 |
| 50/50，B04 仍约 1.56，B01/B03 保留收益 | 用 Safe-v1 隔离 A 的合法性修复与 B/C 的影响。若需要检验矩阵路径对同一 IPO/Memory 基线的贡献，选 ABCD9。它只切换 D9 的功能路径。 |
| 50/50，B04 中间恢复，其他类别稳定 | ABCD9 可判断孤立的矩阵内核改变是否带来可复现的变化。Performance 比它再增加 E、D1 和 D4，适合单模块结果明确后比较。 |
| 未达到 50/50 | 暂停性能试投。固定失败包与输出，优先从 A、B、C 的模块边界定位。剩余额度留给有本地复现和修复证据的提交。 |

可将相对历史约 1%–2% 以内的波动视为接近区域，并结合实际榜单位置判断。课程以最后一次成功完整提交计分，单日最多 3 次。用已知表现的完整包计划回退，不跨包拼接五项成绩。 [课程规则](project6_Chinese.pdf)

## 复现与回退

准备 Java/Javac/Jar 17、ANTLR 4.13.2、LLVM 19 和 Python 3.13，按需把 `JAVA`、`JAVAC`、`JAR`、`ANTLR_JAR` 设为本机可执行路径。以下从仓库根目录运行，默认使用 `/tmp/v5-incremental`。如已存在同名实验且补丁已变化，用 `V5_WORK` 指向新的实验目录。

```bash
python3 -B v5_experiments/prepare.py R4 --origin R4
python3 -B v5_experiments/prepare.py A A
python3 -B v5_experiments/prepare.py ABC A B C
python3 -B v5_experiments/prepare.py ABCD9 A B C D34 D9
python3 -B v5_experiments/prepare.py ABCED149src A E B C D1 D34 D9
python3 -B v5_experiments/workloads.py
python3 -B v5_experiments/experiment.py refs
python3 -B v5_experiments/experiment.py verify R4 A ABC ABCD9 ABCED149 ABCED149off
python3 -B v5_experiments/stress.py ABC ABCD9 ABCED149off

ids=$(awk -F, 'NR>1 && $4 ~ /True/ {printf (n++?",":"") $1}' v5_experiments/evidence/selection-independent.csv)
python3 -B v5_experiments/experiment.py time R4 A ABC ABCD9 ABCED149 ABCED149off \
  --cpu 2 --rounds 21 --min-us 0 --only "$ids" --tag reproduce
python3 -B v5_experiments/summarize.py reproduce

python3 -B v5_experiments/package.py conservative ABC A B C
python3 -B v5_experiments/package.py diagnostic ABCD9 A B C D34 D9
python3 -B v5_experiments/package.py performance ABCED149off A E B C D1 D34 D9 EnableStore DisableStorePolicy
```

`prepare.py provenance` 可重查提交包成员和工具链。将 `prepare.py` 的 `--origin` 设为 R1、R2、R3、R4，可各自恢复历史源码。Performance 回到 Conservative 时直接切换其独立 ZIP。Diagnostic 回到 Conservative 时同样切换 ZIP，或在本地对照把 `p6.v5.matrix` 设为 `false`。Conservative 回到 Safe-v1 时只应用 A。需恢复上一份历史 OJ 源码时使用已保全的 R4 ZIP。重新打包的 ZIP 时间戳可能变化，复现以成员哈希和 IR 一致性为准。整个实验未上传 OJ，未推送 GitHub，五次剩余额度未使用。
