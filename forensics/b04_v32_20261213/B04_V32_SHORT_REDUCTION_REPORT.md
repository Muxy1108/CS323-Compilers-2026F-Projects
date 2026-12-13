# B04 v3.2 Short Reduction Refinement

## 0. 结论

v3.2 在 v3.1 基础上只调整短 reduction 的实现选择：

- v3.1 把双载短 reduction 的运行时分段路径扩到 1–15，并设置向量门槛 16；
- v3.2 改为保留 1–7 段短路径，在 address-recurrence 后外提循环不变 GEP，再让 `trip >= 8` 进入向量主体。

101 轮 `dot_product(700000,7)`：

| 版本 | Median |
|---|---:|
| v3 | 4.159 ms |
| v3.1 | 约 2.98 ms |
| v3.2 | **2.78 ms** |

长点积 `(1300,4096)` 保持约 1.45 ms。

该调整是数据驱动的：把 15 个短分支全部放进热函数，代码体积和 Spill 超过收益。

## 1. 修改内容

### 1.1 Reduction 门槛

[LoopUnroller.vectorizeReductions](src/main/java/impl/LoopUnroller.java:579) 恢复统一最小向量 trip count：

```text
minimumTrips = vectorLanes = 8
```

静态或 SSA 范围可证明 trip `< 8` 时仍跳过向量化；动态 trip 使用现有运行时版本。

### 1.2 短路径

[LoopUnroller.emitShortDot](src/main/java/impl/LoopUnroller.java:1156) 只生成 1–7 段 scalar path。

与 v3 的区别不是重新引入昂贵地址计算，而是 [ScalarOptimizer](src/main/java/impl/ScalarOptimizer.java:788) 在地址递推完成后允许安全 speculated GEP 外提。短路径的常量地址因此在 outer loop 外形成。

### 1.3 保留 v3.1 其他修复

- pointer induction 优先；
- 短 alias-versioned store scalar pair fallback；
- 长 vector store/reduction；
- double-offset runtime versioning；
- matrix、alias、alignment、scoped allocation 均不变。

## 2. 被否决的实验

本轮同时实现过 pointer-based pair unroll，让 sum/cube 使用：

```llvm
load ptr
load ptr+1
ptr += 2
```

IR 合法，但性能明显退化：

| 配置 | `sum(1200,4093)` | `cube(1200,4093)` |
|---|---:|---:|
| v3.1 pointer loop | 2.187 ms | 2.192 ms |
| pointer pair | 2.746 ms | 2.765 ms |

因此该变换未保留。当前源码中不存在 `pointer.pair.*` 生成路径。

## 3. 性能

### 3.1 关键 101 轮

| Case | v3 E0 | v3.2 E4 | v1 |
|---|---:|---:|---:|
| `sum_4093` | 2.471 ms | 2.205 ms | 2.251 ms |
| `cube_4093` | 2.446 ms | 2.202 ms | 2.167 ms |
| `dot_short` | 4.159 ms | 2.780 ms | 3.650 ms |
| `dot_long` | 1.452 ms | 1.445 ms | 3.467 ms |
| `overlap_short` | 4.307 ms | 3.058 ms | 2.577 ms |
| `overlap_long` | 6.331 ms | 6.379 ms | 约 6.1 ms |
| `loop_vector(500000,9)` | 2.509 ms | 2.463 ms | — |

### 3.2 全代理套件

35 程序、57 输入、CPU 2、21 轮：

| 对比 | 几何平均 |
|---|---:|
| v3 / v3.2 | 1.028× |
| v3.1 / v3.2 | 约 1.00× |

总体变化不大，因为主要收益集中在双载短 reduction。B01/B03/B05 没有结构性改动。

## 4. 正确性

全部通过：

- `make test`；
- Java 17 `-Xlint:all -Werror`；
- `ScalarOptimizerTest`；
- LLVM 19 verifier；
- 46 个 examples × 5 配置；
- 22 个 boundary cases × 5 配置；
- 35 程序 / 57 输入 × 5 配置；
- 合计 625 次 variant 原生输出核对。

边界包括：

- trip 0、1、2、3、4、7、8、9、15、16、17、63、4093；
- 奇偶 trip；
- `vector_offset`；
- i32 回绕；
- RAW/WAR/WAW；
- 部分重叠；
- vector tail；
- matrix、scoped allocation。

日志与数据：

```text
forensics/b04_v32_20261213/make-test.log
forensics/b04_v32_20261213/unit.log
forensics/b04_v32_20261213/validation/results.csv
forensics/b04_v32_20261213/suite/metrics.csv
forensics/b04_v32_20261213/suite/timings.csv
forensics/b04_v32_20261213/quick/results.csv
```

## 5. 结论与提交建议

v3.2 相比 v3.1 是低风险 refinement：

- 短点积再改善约 6%；
- 长点积、长 store、矩阵保持不变；
- 不增加新的复杂 CFG；
- 被否决的 pointer-pair 未进入正式源码。

推荐将 v3.2 作为下一次 OJ 候选。仍未自动提交 OJ，也未创建 commit 或推送。
