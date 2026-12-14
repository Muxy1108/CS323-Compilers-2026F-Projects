# IPO and memory port notes

B replaces the submitted v1 inliner with the reusable parts of the v4 module optimizer. C adds a post-inlining memory pass and can run on Safe-v1 alone. Both use the same v1 scalar pipeline for individual functions.

| Port | Changes and dependencies | Default limits |
|---|---|---|
| B | Acyclic multi-block and call-chain inlining, i32 constant specialization, direct scalar tail recursion, and scalar reoptimization of changed bodies. Uses the existing IR instruction parser and scalar optimizer. | 25 instructions and six blocks per callee, 96 inserted lines per caller, 16 specialized clones per module. Recursive call graph members, functions with stack allocation, and cyclic CFGs are excluded from inline eligibility. |
| C | Symbolic GEP indices, bounded index ranges, load availability through control-flow joins, cross-block overwritten i32 stores, and aggregate-root write summaries. Uses the submitted v1 IR parser and adds a module-level hook after inlining. | Two load PHIs per join, 128 available facts per block, and 96 visited instructions per store proof. |

B keeps specialization separate from inlining. Tail conversion rejects functions with non-i32 parameters, allocas, or stack intrinsics. It rewrites arguments on every recursive edge to use the current parameter PHIs, including arguments passed through unchanged. This matters when a separate recursive edge updates the same parameter.

C uses i32 wrapping offsets when canonicalizing symbolic indices. In-bounds paths and checked ranges can establish that scalar accesses are disjoint. Opaque paths require the same SSA pointer for forwarding. Aggregate and vector stores clear scalar availability. Written-parameter summaries invalidate the entire corresponding allocation root. The DSE proof stops at calls because a write summary cannot prove that a callee does not read the location. It also stops at backedges, where the same SSA pointer can represent a different address on the next iteration. Aggregate SROA remains the Safe-v1 implementation. The additional range analysis covers local AND, signed remainder, and non-wrapping arithmetic bounds. Loop induction range inference remains outside this port.

`-Dspl.v5.stats=true` prints counters to stderr. The IPO counters describe expansion classes and completed transformations. Eligible functions are reconsidered during fixed-point iteration, so rejection counts are events. Memory counts include forwarded loads, their join-load subset, removed stores, and facts retained at calls. Memory legality counts include failed store proofs and facts invalidated at calls. Cost counts represent budget exhaustion.

Set each of these Java system properties to `false` for a feature ablation.

| Port | Properties |
|---|---|
| B | `spl.v5.ipo.multiblock`, `spl.v5.ipo.chain`, `spl.v5.ipo.specialize`, `spl.v5.ipo.tail` |
| C | `spl.v5.memory.symbolic`, `spl.v5.memory.forward`, `spl.v5.memory.dse`, `spl.v5.memory.effects` |

The B flags gate new behaviors inside the replacement inliner. Use A for comparisons against the original inliner and its rerun policy. The chain counter records an expanded callee whose body still has a user call at that point. It does not count every expansion of a function that contained a call before earlier rounds.

Observed application events with A+B+C and the supplied fixture inputs:

| SPL program | Single-block inline | Multi-block inline | Chain | Clones | Tail | Forward | Join | DSE | State entries kept at calls |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| call_chain | 7 | 1 | 2 | 2 | 0 | 0 | 0 | 0 | 0 |
| call_effects | 4 | 3 | 2 | 2 | 0 | 7 | 1 | 0 | 5 |
| cross_block_load | 2 | 0 | 0 | 2 | 0 | 10 | 1 | 2 | 2 |
| dynamic_alias | 0 | 0 | 0 | 0 | 0 | 2 | 0 | 1 | 3 |
| multiblock_inline | 0 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| ipo_tail_parameter_swap | 0 | 0 | 0 | 1 | 1 | 0 | 0 | 0 | 0 |

The three added fixture triplets cover a tail call with swapped and pass-through arguments, partial overlap between a two-dimensional array and a passed row, and a read-only callee between two stores. The isolated A+B+C build passed the 46 repository examples and all three triplets through LLVM 19 verification, Clang 19 `-O0`, and exact stdout checks.

[ipo-memory-structure.csv](evidence/ipo-memory-structure.csv) records whole-module IR and assembly counts for eleven examples across A, B, C, and A+B+C. The assembly used `clang-19 -O0 -S`. The stack count is a count of instruction lines with a stack-pointer or frame-pointer memory operand and can include locals or ABI traffic. It cannot identify register allocator spills by itself.

On `cross_block_load`, C reduces the emitted i32 loads from 7 to 1 while keeping the two user calls. A+B+C emits one i32 load and removes the calls. On `call_effects`, B removes four static user calls but increases the whole-module instruction count from 89 to 138. C brings the combined instruction count to 131. On the `loop_address` fixture, B produces two extra pointer PHIs in the whole module alongside two specialized clones. C retains A's seven pointer PHIs and the same assembly instruction counts. On `loop_gep_chain`, all four variants keep two pointer PHIs.
