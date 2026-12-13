# B04 v3.1 Confirmed Regression Fix Report

> 历史记录：短 reduction 的 16-trip/1–15 段策略已在 v3.2 被更快的 8-trip/1–7 段策略替代。当前结论见 `B04_V32_SHORT_REDUCTION_REPORT.md`。

## 0. 结论

v3.1 以 `ad6feed` 的 v3 工作区为基线，只增加盈利性策略，不改变矩阵、向量尾部、别名检查和偏移版本化的合法性规则。

本地 101 轮关键结果：

| 场景 | v3 | v3.1 | 变化 |
|---|---:|---:|---:|
| `sum(1200,4093)` | 2.471 ms | 2.233 ms | -9.6% |
| `cube(1200,4093)` | 2.446 ms | 2.186 ms | -10.6% |
| `dot_product(700000,7)` | 4.157 ms | 2.960 ms | -28.8% |
| `overlap(500000,7)` | 4.315 ms | 3.085 ms | -28.5% |
| `dot_product(1300,4096)` | 1.446 ms | 1.450 ms | +0.3% |
| `overlap(1500,4096)` | 6.192 ms | 6.239 ms | +0.8% |
| `array_transform_vector(1500,4096)` | 1.051 ms | 1.051 ms | 0% |
| `raw(1200,4093)` | 4.173 ms | 4.196 ms | +0.6% |

完整 35 程序、57 输入、5 组配置的代理套件中，v3.1 相对 v3 的总体几何平均为 `1.026×`。B01/B03/B05 代理组变化都约为 ±1%，矩阵代码基本不变。

未提交 OJ，未消耗剩余额度。

## 1. 三个已确认退化原因

### 1.1 Pair Unrolling 先于 Address Recurrence

`sum`、`cube` 的原始单块循环先被二路展开成整数 index pair，随后地址递推无法再恢复为 pointer PHI。

v3 最终形态：

```llvm
partial:
  %i1 = getelementptr [N x i32], ptr @a, i32 0, i32 %index
  %v1 = load i32, ptr %i1
  %i2 = getelementptr [N x i32], ptr @a, i32 0, i32 %next
  %v2 = load i32, ptr %i2
```

v3.1 让简单只读 indexed loop 保持单块形态，先完成地址递推：

```llvm
loop:
  %acc = phi i32 ...
  %ptr = phi ptr ...
  %v = load i32, ptr %ptr
  %acc.next = add i32 %acc, %v
  %ptr.next = getelementptr i32, ptr %ptr, i32 1
  %more = icmp ne ptr %ptr.next, %end
  br i1 %more, label %loop, label %exit
```

### 1.2 短双载 Reduction 的 SIMD 门槛过低

`dot_product(700000,7)` 进入 8 路 reduction 的双载 hot shape。原 v3 已用小 SIMD 路径修复 v2，但仍执行 1–7 段常量地址分支。

v3.1 对这类双载 reduction 要求至少 `2 × vector width = 16` 次迭代才进入向量主体；1–15 次使用分段 scalar path，且相关常量 GEP 会外提。

该阈值不是 `n == 7` 特判。它来自：

- 两个完整向量迭代；
- horizontal reduction；
- scalar remainder；
- Clang `-O0` 向量初始化/栈搬运。

其他只包含一个载入的 reduction 仍使用原 8-lane 盈利门槛，避免 `n=9` 等路径被误切到较慢 scalar 尾。

### 1.3 短 Alias-versioned Store 保持完整 Vector CFG

`overlap(500000,7)` 的每次调用都建立 vector-store guard、alias guard 和覆盖整个 trip range 的 scalar tail。即使 `n < 8`，热函数仍承担完整版本化结构。

v3.1 对带 runtime alias guard 的短 store 增加 scalar pair fallback：

- `n >= 16` 且别名安全：vector store；
- `n >= 16` 但别名不安全：pointer scalar fallback；
- `n < 16`：scalar pair fast path；
- 奇数次尾部由单迭代 epilogue 处理。

对无 runtime alias guard 的全局数组 store 不启用该 pair fallback，避免 `array_transform_vector(...,5)` 回退到较慢形态。

## 2. 对应代码修改

### 2.1 统一盈利性策略

新增 [LoopProfitabilityPolicy.java](src/main/java/impl/LoopProfitabilityPolicy.java:1)：

- reduction vector 最少 `2 × lanes`；
- store vector 最少 `2 × lanes`；
- 有静态 SSA range/constant bound 时，能证明短循环就跳过向量化；
- 动态未知 trip count 保留运行时版本选择。

三个独立开关位于 [OptimizationOptions.java](src/main/java/impl/OptimizationOptions.java:10)：

```text
p6.v31.pointer.defer-partial-unroll
p6.v31.reduction.short-scalar
p6.v31.store.short-cost
```

默认全部开启。

### 2.2 Pointer Induction 保护

[LoopUnroller.profitablePair](src/main/java/impl/LoopUnroller.java:1406) 现在拒绝：

- 已含 pointer PHI 的二路展开；
- 只读、有 load、无 store/call、直接使用 induction 作为 GEP index 的单块循环。

[ScalarOptimizer](src/main/java/impl/ScalarOptimizer.java:108) 在地址递推后再次执行计数归约折叠；对可证明的单流非零起点循环也允许 end-pointer 终止。

对应修改位于 [ScalarOptimizer.applyAddressInduction](src/main/java/impl/ScalarOptimizer.java:2106)。

### 2.3 短 Reduction 策略

[LoopUnroller.vectorizeReductions](src/main/java/impl/LoopUnroller.java:579) 现在把 SSA trip range 纳入合法性之后的盈利性判断。

双载 dot shape：

- `trip < 16`：scalar segmented path；
- `trip >= 16`：vector reduction；
- 短路径扩展到 1–15，修复了阈值提高后 `n=8` 的越界遗漏；
- 地址均已在 vector/address pass 之后可外提时，GEP 可 speculated 到循环外。

### 2.4 短 Store 策略

[LoopUnroller.vectorizeStores](src/main/java/impl/LoopUnroller.java:608)：

- 使用统一最小 store vector trip count；
- 跳过已经生成的 `simd.tail` 和 `store.scalar`，避免二次向量化。

[LoopUnroller.applyStoreVector](src/main/java/impl/LoopUnroller.java:740)：

- runtime alias 检查晚于长度/盈利性检查；
- alias-safe long path 保持 vector store；
- alias-failing long path 保持 pointer scalar；
- short alias-versioned path 使用 [emitStoreScalarFast](src/main/java/impl/LoopUnroller.java:879) 的 scalar pair + epilogue。

## 3. 独立消融

固定 CPU 2，关键测试 101 轮，单位 ms。

| Case | E0 原 v3 | E1 Pointer | E2 Short Reduction | E3 Short Store | E4 全部 | v1 |
|---|---:|---:|---:|---:|---:|---:|
| `sum_4093` | 2.472 | 2.205 | 2.508 | 2.488 | 2.233 | 2.215 |
| `cube_4093` | 2.446 | 2.192 | 2.416 | 2.466 | 2.186 | 2.159 |
| `dot_short` | 4.157 | 2.758 | 2.977 | 4.167 | 2.960 | 3.646 |
| `dot_long` | 1.446 | 1.439 | 1.445 | 1.445 | 1.450 | 3.429 |
| `overlap_short` | 4.315 | 4.304 | 4.289 | 3.061 | 3.085 | 2.777 |
| `overlap_long` | 6.192 | 6.238 | 6.223 | 6.224 | 6.239 | 6.251 |
| `vector_short` | 2.919 | 2.917 | 2.917 | 2.945 | 2.910 | 2.731 |
| `vector_long` | 1.051 | 1.050 | 1.058 | 1.056 | 1.051 | 3.247 |
| `raw_long` | 4.173 | 4.192 | 4.161 | 4.159 | 4.196 | 5.090 |
| `counted` | 0.323 | 0.325 | 0.328 | 0.324 | 0.323 | 3.561 |

解释：

- E1 明确修复 pointer recurrence。
- E2 明确降低短 dot 成本，并保持长 dot。
- E3 明确降低短重叠 store 成本，并保持长重叠 store。
- E4 组合后没有抵消单项收益。
- E1/E2 对 `dot_short` 都有帮助：E1 外提短路径地址，E2 提高向量门槛；最终保留两者。

原始逐轮样本：

```text
forensics/b04_v31_20261213/quick/results.csv
```

## 4. 最终盈利性规则

| Loop 类型 | 规则 |
|---|---|
| 单块只读 indexed reduction | 地址递推优先；必要时拒绝 pair unroll |
| 双载 dot reduction，静态证明 `<16` | 不生成 vector CFG |
| 双载 dot reduction，trip 未知 | 运行时 `<16` scalar，`>=16` vector |
| 单载 reduction | 保留原 8-lane 门槛 |
| alias-versioned store，静态证明 `<16` | 不生成 vector CFG |
| alias-versioned store，trip 未知 | 短 scalar pair；长 alias-safe vector；alias-fail pointer scalar |
| 非 alias-versioned global store | 保持现有 pointer scalar/vector 结构 |
| 矩阵 | 不使用普通 loop 的新短循环阈值；保留 4×8 路径 |

Legality 和 profitability 仍分离：

- alias、alignment、integer wrap、pointer range 检查不因成本模型被删除；
- 新规则只决定合法候选是否值得变换；
- 版本化慢路径始终保留。

## 5. IR 与 Assembly 对比

### 5.1 `sum`

| 指标 | v3 E0 | v3.1 E4 |
|---|---:|---:|
| IR instructions | 65 | 55 |
| Basic blocks | 10 | 7 |
| pointer PHI | 4 | 5 |
| in-loop loads | 3 | 1 |
| Spill/Reload comments | 29/28 | 26/21 |

v3.1 内层为 pointer PHI、`addq $4` 和 `cmpq/jne`。整数 index GEP 不再出现在 pair body。

### 5.2 `dot_product`

| 指标 | v3 E0 | v3.1 E4 |
|---|---:|---:|
| vector body | 有 | 有，门槛 16 |
| 短 scalar path | 1–7 段 | 1–15 段 |
| 二次 vectorize scalar tail | 否 | 显式跳过 |
| 长 trip vector path | 保留 | 保留 |

短路径中的常量 GEP 被外提，short dot 不再重复计算地址。

### 5.3 `overlap`

v3.1 IR 同时保留：

- `load <8 x i32>` / `store <8 x i32>`；
- alias `ptrtoint` / `select`；
- vector tail 的 pointer PHI 和 `icmp ne ptr`；
- `store.scalar.pair.*` 短 scalar pair；
- 单次 epilogue。

短 store 只增加静态代码，不执行 vector/alias 检查；长 alias-safe 输入仍走向量快路径。

## 6. 完整性能比较

### 6.1 代理组几何平均

完整 suite：35 程序、57 输入，CPU 2，21 轮。

| 代理组 | v3.1 / v3 时间比 | 解释 |
|---|---:|---|
| B01 调用/特化 | 0.993 | 约 0.7% 提升 |
| B02 标量/归约 | 0.944 | 约 5.6% 提升 |
| B03 内存/别名 | 0.976 | 约 2.4% 提升 |
| B04 循环/向量/仿射 | 0.979 | 约 2.1% 提升 |
| B05 其他 | 1.010 | 约 1% 波动 |
| 全部 57 输入 | 0.9748 | v3.1 总体快约 2.6% |

矩阵：

- `matrix_multiply_blocked(192)`：1768 → 1761 µs。
- `matrix_multiply_blocked(187)`：1753 → 1770 µs。
- `matrix_update_blocked(1024)`：4528 → 4511 µs。

这些变化处于本地波动范围，矩阵 IR 指标与 v3 相同。

### 6.2 明确保留的 trade-off

`cube(60000,63)` 在 101 轮中从 v3 的 2147 µs 变为 2497 µs，约慢 16%；但它恢复到 v1 附近的 pointer scalar 形态。长 trip `cube(1200,4093)` 从 2463 µs 降到 2202 µs。

这说明 pointer recurrence 与 pair unroll 在中等 trip count 上仍有权衡。本轮不增加双版本动态 pointer/pair dispatch，避免扩大高风险 CFG 变换。

`nested_loop(220000 31 7)` 在 101 轮中约慢 4.2%，其余关键长向量/矩阵路径没有超过 3% 的确认退化。

## 7. 正确性验证

全部通过：

- 仓库可用的 OJ 公开本地 case 只有 `testcases/project6/in/001.in`；隐藏 50 项不可得，未声称覆盖隐藏集。
- `make test`：协议、公开 case、原生运行通过。
- Java 17 编译：`-Xlint:all -Werror`。
- `ScalarOptimizerTest`：通过，覆盖 pointer induction、短 dot 门槛、store scalar fallback。
- LLVM 19 verifier：最终 IR 全部通过。
- 46 个 SPL examples × 5 配置：230 次原生输出通过。
- 22 个生成的边界 case × 5 配置：110 次原生输出通过。
- 35 程序 / 57 输入 × 5 配置：285 次输出核对通过。
- 合计 625 次 variant 原生输出核对。

边界覆盖：

- trip count 0、1、2、3、4、7、8、9、15、16、17、63、4093；
- 奇数/偶数；
- `sum`、dot、store；
- `vector_offset.spl`；
- 非零/负 offset、dynamic index；
- RAW/WAR/WAW、部分重叠；
- i32 回绕和 affine extreme bounds；
- vector 尾部与 unaligned fallback；
- matrix multiply/update；
- scope allocation；
- unknown SSA pointer。

日志：

```text
forensics/b04_v31_20261213/make-test.log
forensics/b04_v31_20261213/unit-test.log
forensics/b04_v31_20261213/validation/results.csv
forensics/b04_v31_20261213/suite/metrics.csv
forensics/b04_v31_20261213/suite/timings.csv
```

## 8. 默认启用/关闭清单

### v3.1 默认启用

- Pointer recurrence 优先于 pair unroll。
- 地址递推后计数归约折叠。
- 可证明短的双载 reduction 跳过向量化。
- 双载短 reduction 的运行时门槛为 16。
- 短 reduction 分段路径覆盖 1–15。
- alias-versioned 短 store scalar pair fallback。
- address recurrence 后需要的 cold GEP hoist。

### 保留的 v3 默认行为

- 通用线性分块默认关闭。
- 长 reduction/store SIMD 保持开启。
- 双偏移版本化保持开启。
- 未知 SSA pointer 独立 memory key。
- scoped allocation。
- 矩阵 4×8。
- 矩阵参数 alias safety。
- `align 4` 可能未对齐访问。

### 默认关闭

- changed-caller-only inline reoptimization。
- join memory PHI。
- 通用动态 pointer/pair 双版本。
- 动态四路展开。
- 新矩阵微内核。

## 9. 风险

1. `cube(...,63)` 的 pointer/pair trade-off 仍存在；长 trip 明确受益。
2. `overlap(...,7)` 已从 4.3 ms 降到约 3.1 ms，但仍比 v1 的 2.8 ms 慢；剩余差异包含函数调用/prologue 和短 pair 地址计算。
3. 没有隐藏 B04 源码，不能保证本代理组合直接映射 50/50 OJ 分数。
4. 没有硬件 PMC；Spill/Reload 是静态 Clang 注释。
5. 当前目标机器 CPU 0/2 并非完整 OJ 微架构。

## 10. 是否推荐提交 OJ

推荐提交一次 v3.1 默认配置，但不要连续提交。

理由：

- 三个目标退化都有独立消融和原生边界验证；
- 长 reduction、长 store、矩阵、别名和 `vector_offset` 正确性保持；
- 57 输入总体约快 2.6%，B02/B03/B04 代理组均改善；
- B01/B05 变化约在 ±1% 波动范围；
- 主要已知代价集中在 `cube n=63` 的中等 trip pointer/pair 权衡。

建议下一次 OJ 优先核对：

1. 50/50；
2. B04 是否从 1.5608× 回升；
3. B02 是否保持；
4. B01/B03/B05 是否没有明显回退。

本轮未提交 OJ、未创建 git commit、未推送。
