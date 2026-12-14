# ZIP 源码对照与实施依赖（改动前）

下列行号指各 ZIP 的 src/main/java/impl。V5 为正式提交包，和 T 的 ZIP 字节一致，HEAD 仍为 v4。V2 和 V5 均解压留档，hash 为各自清单。

|功能|V2|V5|v6 范围|
|---|---|---|---|
|位置与别名|ScalarOptimizer 829–908 MemoryLocation(root,path,precise,source)，1187–1280 subobjectPath、disjointSubobjects、locationKey，跨迭代另行判断|ScalarOptimizer 630 附近 LICM 写集合检查，无独立位置模型|M1 用精确字节区间、类型、未知 SSA 身份|
|跨块转发|909–977 forwardLoads，1050 mergeAvailableLoads，逆后序合并可用加载和存储，调用按摘要失效|仅有标量 CSE|M2 仅从同一支配 store 传播，不做 load→load 或合流 PHI|
|死写|978–1049 eliminateOverwrittenStores、storeIsOverwritten，对调用检查 may-write|无|M3L 局部、M3 全路径，调用也可能读取，一律阻断|
|过程间|FunctionInliner:149 调 FunctionEffects.analyze，按全局和形参根迭代写集合，ScalarOptimizer:813 映射实参|无 FunctionEffects|M4 独立模块末端计算，递归保守|
|动态范围|654 inferLoopIndexRanges 依赖自然循环、归纳证明，1242 symbolicIndex 处理动态基值和偏移|769 proveInduction 与 1054 versionAffineOffsetLoop 为地址递推服务|不移植范围假设，不改 A2，仅用相同 SSA 或逐次相等的自回边指针|
|聚合|446–653 aggregatePaths 跨块收集路径，promoteAggregate 构建值|397 起只处理 entry 中非逃逸 struct 的常量 typedSubobject|M5 只拆全程可证独立的字段|

依赖为 V5 生成并完成 IPO-T → M1 → M2，M1 → M3L → M3 跨块。M4 向 M2 提供失效信息。M5 依赖 M1 的布局与逃逸检查。各阶段单独快照，阶段之间先验证。无需移植 V2 的循环流水线、调用方重优化或动态别名推测。
