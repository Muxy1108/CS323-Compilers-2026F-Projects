# Project 6 v6.0 — B03 内存优化恢复

**推荐 [M3L 本地候选包](forensics/v6_b03/build/M3L/submission.zip)**。相对正式 v5，B03 的 19 个输入在 21 轮和 41 轮分别为 **1.07748×、1.07799×**。冻结 B04 对原始 v1 为 **0.99473×**，对 v5 为 1.00000×。B01、B02、B05 均通过门槛。推荐保留 M1、M2 和局部精确覆盖 DSE。回退到 M2 仍有 1.05810× 的 B03 复测结果。

历史 B03 OJ 分别为 v1 1.4802、v2 1.5897、v3 1.5889、v4 1.5893、v5 1.4801。v2/v5 历史差距约 7.4%。本地增幅与其接近，但下面的历史回测未能复现 OJ 排序，因此不能据此声称已达到 1.5897×。没有提交 OJ 或推送 Git。

## 1. 冻结和源码身份

在 96b7dbc 建立独立 detached worktree `/tmp/v6-b03`，以 lab 内 ZIP 解压源码构建。原工作区只新增报告与[实验目录](forensics/v6_b03/)。正式包复核见 [archives](forensics/v6_b03/archives)。下文相对文件名均在该实验目录内。

|来源|SHA-256|
|---|---|
|submission_v5.zip，与上轮 T 同包|560181cf5c81abec85bbe7d4c0e6775f03662a24cb60cbae654c965f34bff6a7|
|submission_v2.zip|41a4f24b80dffe81730cffacda401262f99bcd09dce1b8f5ddf3118c12e3c30d|
|submission_v1.zip，B04 永久基准|9c26b62476b194a74c7de775a9a9e0f96112f8d0f92f3e98caa7fa42aca25fc4|
|M3L 本地包|96d3a8f8b11190cd8ccd110fec4a4d1c4f273ecfe5694296e7e649e2049e6557|

[V5 逐文件哈希](forensics/v6_b03/V5/hash) · [V2 哈希](forensics/v6_b03/V2/hash) · [M3L 哈希](forensics/v6_b03/M3L/hash) · [提交源码差异](forensics/v6_b03/candidate.patch)。每版本独立 build、native 和源码目录。M3L 包含语法和 7 个 Java 文件。IRGenerator 只在 FunctionInliner 完成后调用内存优化器。ScalarOptimizer 新增一个复用现有死定义清理的方法。A2、指针归纳和终止、常量幂、内联与尾递归实现均未改动。转发后死掉的冗余指针 PHI 可以被普通 DCE 删除。

## 2. 实包源码比较与依赖

[实施前对照表](forensics/v6_b03/mapping.md) 给出 V2 和 V5 的函数与行号。v2 ScalarOptimizer 以根、子对象路径、精度和来源表示位置，区分单次访问与跨迭代的重叠检查。它从循环证明得到动态范围，跟踪符号基值及偏移。v5 的范围分析服务于地址递推，LICM 独立检查写入。v6 不沿用 v2 的动态范围推断。仅在能证明同次迭代地址相等时转发。

v2 的 forwardLoads 同时记录加载和存储，按逆后序合并可用值。v2 的 storeIsOverwritten 沿 CFG 检查读取与覆盖，但调用处只检查写入风险，可能漏掉读旧值的调用。FunctionInliner 将函数体交给 FunctionEffects 迭代分析全局与参数写入。v5 没有这些独立模块。聚合处理上，v2 跨块收集常量字段路径，v5 的原有提升限于 entry 中的非逃逸结构体。

```text
v5 完整标量与 IPO-T 流水线
  → M1 位置与别名
      → M2 支配存储转发 ← M4 函数写摘要
      → M3L 局部死写 → M3 跨块必然覆盖
      → M5 独立字段标量替换
  → 复用 v5 死定义清理
```

## 3. 逐步实现与安全边界

[推荐源码](forensics/v6_b03/M3L/src/main/java/impl/MemoryOptimizer.java) 和 [完整实验源码](forensics/v6_b03/M5/src/main/java/impl/MemoryOptimizer.java)。各快照默认启用已经实现的阶段，完整快照支持以下 JVM 开关，传 false 即关闭。M1 是整体依赖。flags.py 用 M5 逐级关闭功能，7 种配置各自重现对应快照全部 95 份 IR，见 flags.log。

|阶段和开关|实现与回退|
|---|---|
|M1 · v6.m1|纯分析。Address 记录根、身份与常量字节偏移，Location 增加宽度和类型。按 SPL 的 i32、数组、结构体布局递归计算，使用 checked long。未知布局或溢出保守回退。未知根按 SSA 名保留身份，不同未知指针允许别名且不能相互转发。动态下标不推测相离。相同块的自回边指针仅在相同起始 SSA、相同常量 GEP 类型与步长且根已知时认作同步，限定同一迭代。|
|M2 · v6.m2|只从精确 i32 store 转发。前驱交集要求同一条 store 指令，未遍历前驱提供空集。可能重叠的写入失效，未知调用与未建模指令清空。无 load→load，无合流内存 PHI。对跨块使用且使用块以 PHI 开始的加载保守保留，以保护已外提值。|
|M3L · v6.local|块内逆序扫描，只有同类型、同位置、完整 i32 覆盖才删除前写。可能重叠读取阻断，所有调用均为屏障。|
|M3 · v6.cross|取所有后继必然覆盖集合的交集。出口、未分析后继、未证循环不提供覆盖。跨边只传全局或 entry alloca 上的固定偏移，绝不传播指针递推的同次等价。|
|M4 · v6.effects|对直接调用分析全局和指针形参写根，映射到调用点实参。已知只读调用保留可用存储。未知、无法解析或递归环返回未知。形参映射仍可能别名时清空。只影响转发，DSE 仍保留调用屏障。|
|M5 · v6.sroa|仅处理不逃逸结构体的类型匹配、固定直接 i32 字段。每次读取都必须有块内写入，不能证明的字段保留。拒绝整对象使用、动态路径、逃逸与复杂字段。无新增 PHI，原作用域栈操作保留。|

## 4. 全分组消融

Linux，OpenJDK 21、--release 17、ANTLR 4.13.2，opt-19 verifier、Clang 19 -O0，128 MiB 栈。CPU 2，预热后随机交错 21 轮，每轮校验 stdout。以 user+system CPU 中位数求基准时间/候选时间，再按输入取几何平均。各分组共 76 个旧代理输入，另测冻结 B04 的 27 项，按 padded、padded_reverse、matrix_tiles 的 8/15、4/15、3/15 加权。相同输入且 SHA-256 完全一致的可执行文件在每轮共享一次测量，原始记录标明 measured_as。阶段快筛对相同二进制使用基线样本，最终同场测试重新测量。

|累积版本|B01 / v5|B02 / v5|B03 / v5|旧 B04 / v5|B05 / v5|冻结 B04 / v1|B03 41 轮 / v5|
|---|---:|---:|---:|---:|---:|---:|---:|
|v5|1|1|1|1|1|0.99473|1|
|M1|1|1|1|1|1|0.99473|1|
|M2|1.00514|1|1.05754|1.02592|1|0.99473|1.05810|
|**M3L**|1.00514|1|**1.07748**|1.02592|1|0.99473|**1.07799**|
|M3|1.00514|1|1.07748|1.02592|1|0.99473|1.07799|
|M4|1.00514|1|1.07748|1.02592|1|0.99473|1.07799|
|M5|1.00514|1|1.08107|1.02592|1|0.99473|1.07714|

[逐输入中位数与范围](forensics/v6_b03/final.inputs.csv) · [原始轮次](forensics/v6_b03/final.raw.csv) · [41 轮复测](forensics/v6_b03/recheck.inputs.csv) · [原始复测](forensics/v6_b03/recheck.raw.csv)。各 gate-*.summary.csv 可查阶段门槛，冻结 B04 首测为 1.00137×/v1。check.log 核对所有候选 9 份冻结 IR、汇编、可执行文件均逐字节等于 v5。两次与 v1 的差异属于不同测量会话。

## 5. B03 归因与 v2 对照

静态数量合计覆盖 10 个 B03 程序，每程序仅计一次。指令数按 LLVM 文本行和汇编助记符统计，.text 含固定 runtime，不代表动态执行次数。

|版本|IR 指令|汇编指令|.text 字节|load|store|指针 PHI|
|---|---:|---:|---:|---:|---:|---:|
|v5、M1|591|1087|9316|51|41|39|
|M2|575|1063|9172|43|41|35|
|M3L、M3、M4|574|1062|9156|43|40|35|
|M5|569|1057|9140|43|38|35|

- M1 无 IR 改动。M2 消除 raw、war 各一次循环 load，waw 两次，并清理对应的重复指针链。三程序相对 M1 分别为 1.2134、1.1706、1.1822×。symbolic_calls 少两次 load，约 1.0250×。allocation 少两次 load，但汇编指令总数未降，21 轮 0.9773×、复测方向改变，不能归因稳定收益。
- M3L 在 waw 中删去转发后已不可观察的第一条 store，较 M2 额外达到 1.1941×，B03 整组增量约 1.019×。未受影响的 streams、same、distinct、overlap、join 保持原机器码。
- M3、M4 在 95 程序上均无额外二进制变化。单独设计的 micro_cross 在 M3 由 6 次静态 store 减至 5 次，21 轮较 M3L 为 1.1498×。micro_effects 在 M4 由 4 次 load 减至 2 次，较 M3 为 1.0121×，不据此推断稳定分组收益。micro_local 的 M3L/M2 为 2.1276×。这些专项在 CPU 3 独立运行，见 [专项明细](forensics/v6_b03/extra/ablation-summary.csv)。
- M5 在 allocation 删除一个 Pair 分配、两个 GEP 和两个 store。整组 21 轮较 M4 略快，41 轮略慢。micro_fields 需跨迭代状态，安全回退。没有证据支持默认叠加 M3 跨块、M4、M5。

[指令统计](forensics/v6_b03/final.diff/totals.csv) · [M2 逐程序差异](forensics/v6_b03/final.diff/M1-M2.csv) · [M3L 差异](forensics/v6_b03/final.diff/M2-M3L.csv) · [全部 IR 和汇编 diff](forensics/v6_b03/final.diff/)。B01 仅 recursive_effect 的一处加载改变。旧 B04 的变化来自转发，含 fixed_unroll、loop_blocking 的冗余地址链删除，未引入展开、向量化、融合或微内核。

**历史 v2 对照限制**。实际 v2 的 symbolic_calls 输入 141、142 输出错误，见 [逐项记录](forensics/v6_b03/native/V2/verification.csv)。仅在 17 个共同正确输入上另测 31 轮，v2/v5 为 0.90524×，M3L/v5 为 1.06339×。v2 的 same、distinct 等含向量 IR，长短输入差异明显。未将这些差异归因给内存模块。该子集无法解释 OJ 优势，未将错误输出纳入计时。v6 验收保留全部 19 项。

## 6. 正确性及退化调查

- v5、M1、M2、M3L、M3、M4、M5 每版均通过 176 项历史输入和 27 项冻结输入，95 个程序经 LLVM 19 验证和原生输出校验。各版 make test 通过。另通过 12 项专项，包括部分重叠、未知指针、别名参数、调用观察、条件覆盖、乱序基本块、字段逃逸。stress.py 的独立 Python i32 参考模型每版再验证 100 组同址、不同址、跨调用和回绕组合。M1 另有 10 项分析断言。v1 仅作冻结参照。见 native/<版本>/verification.csv、extra/<版本>/results.csv、extra/analysis/M1.log、public.log、stress.log。
- 首版 M2 的乱序块替换链在验证器中失败，现于改写前解析传递替换。失败 IR 留在 extra/analysis。初版 loop_alias_perf 将外提值换成立即数，热循环 addl 寄存器变成立即数，B02 首测 0.94291×、再测 0.97925×。保留跨块 PHI 块使用的外提加载后，B02 所有计时二进制与 v5 一致。M2first、initial.* 为淘汰记录。
- 阶段内 fixed_unroll 018、tensor_triangular 145 曾慢超过 5%。前者删除冗余指针递推，61 轮为 1.0687×。后者将内层 addl 内存操作数替换为寄存器，未增加 spill，21 轮 1.0433×、61 轮 0.9265×。再测 101 轮为 0.9743×，同程序 146 为 1.0357×。单项仍有波动，未稳定复现超过 5% 的退化。见 slow.inputs.csv、tensor.inputs.csv。最终 M3L 在全部旧分组中最慢单项为 allocation 的 0.9773×。冻结 B04 没有相对 v5 的改动。

## 7. 复现

在仓库内复制实验目录到另一个 forensics 子目录复跑，避免覆盖原始记录。依赖现存 v5_experiments、框架与 /tmp/antlr.jar，工具版本和哈希见 env.log。详见 [基准说明](forensics/v6_b03/BENCHMARK.md) 和 [专项说明](forensics/v6_b03/extra/README.md)。

```bash
cd forensics/v6_b03
sha256sum -c archives
python3 -B vbench.py validate V1 V5
python3 -B vbench.py time base V5
taskset -c 0 python3 extra/run.py verify V5
for v in M1 M2 M3L M3 M4 M5; do
    bash verify "$v" || exit 1
    cat "gate-$v.summary.csv"
    # verify 最后执行 gatecheck.py，M1 仅分析无需 B03 增益。
done
bash alltime
python3 extra/run.py time ablation V5 M1 M2 M3L M3 M4 M5
python3 stress.py
python3 flags.py
python3 check.py
bash checkpublic
bash vbuild V2
python3 -B v2compare.py
python3 -B confirm.py
python3 -B tensor.py
make -C build/M3L handin
python3 package_check.py
```

最终推荐只用 M3L 快照。其余阶段可单独复查或用于后续消融。没有用本地几何平均替代 OJ 实测。
