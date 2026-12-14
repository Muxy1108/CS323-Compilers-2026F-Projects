# Project 6 — v6.1 B01 IPO Recovery Report

**Recommended candidate: D** — v6.0 M3L plus I1 multi-block leaf inlining, I2 constant argument specialization, and I3 bounded call-chain inlining. On the local B01 proxy, D reaches **1.39242× v6.0** over 21 interleaved rounds and **1.35554×** in the 41-round B01 repeat. B02, B03 and B05 are byte-identical to v6.0 and therefore 1.00000×. The frozen B04 gate is **1.01223× v1**.

I4 (`FunctionEffects`) was implemented and validated independently, but it changed zero binaries across the 95-program suite. It is therefore disabled in the recommended candidate. No OJ submission was made, no Git push was performed, and no existing submission package was overwritten.

## 0. Freeze and provenance

- v6.0 M3L package: [submission.zip](forensics/v6_b03/build/M3L/submission.zip), SHA-256 `96d3a8f8b11190cd8ccd110fec4a4d1c4f273ecfe5694296e7e649e2049e6557`.
- v6.0 M3L source: [M3L](forensics/v6_b03/M3L). Candidate A's eight source files are byte-identical to this package; see [v60_m3l_manifest.json](forensics/v6_1_b01_ipo/freeze/v60_m3l_manifest.json) and [baseline-identical.log](forensics/v6_1_b01_ipo/lab/baseline-identical.log).
- Main repository: HEAD `96b7dbcf10461e92e09aea630455fe67712a858e` (`v4` commit), tracked tree clean. Pre-existing untracked reports, config and v5/v6.0 evidence were left untouched. See [git_head.txt](forensics/v6_1_b01_ipo/freeze/git_head.txt), [git_status_tracked.txt](forensics/v6_1_b01_ipo/freeze/git_status_tracked.txt), and [git_status_short.txt](forensics/v6_1_b01_ipo/freeze/git_status_short.txt).
- Independent worktree: detached at `96b7dbc` as `/tmp/v61-ipo`; its experiment directory is archived at [forensics/v6_1_b01_ipo/lab](forensics/v6_1_b01_ipo/lab).
- Baseline and package hashes: v1 `9c26b624...`, v2 `41a4f24b...`, v4 `ef517e3a...`, v5 `560181cf...`, v6.0 M3L `96d3a8f8...`. Full records are in [package_hashes.json](forensics/v6_1_b01_ipo/freeze/package_hashes.json) and [archives](forensics/v6_1_b01_ipo/lab/archives).
- Environment: OpenJDK 21.0.13.1, `--release 17`; ANTLR 4.13.2; LLVM/Clang 19.1.1; Python 3.13.13; 128 MiB recursion stack; timing pinned to logical CPU 2.

Candidate identity:

| Candidate | Features | Source snapshot |
|---|---|---|
| A | v6.0 M3L | [lab/A](forensics/v6_1_b01_ipo/lab/A) |
| B | A + I1 | [lab/B](forensics/v6_1_b01_ipo/lab/B) |
| C | A + I1 + I2 | [lab/C](forensics/v6_1_b01_ipo/lab/C) |
| D | A + I1 + I2 + I3 | [lab/D](forensics/v6_1_b01_ipo/lab/D) |
| E | D + I4 | [lab/E](forensics/v6_1_b01_ipo/lab/E) |
| E4 | C + I4 (extra independent I4 ablation) | [lab/E4](forensics/v6_1_b01_ipo/lab/E4) |

## 1. Source comparison and implementation changes

### Historical comparison

All four requested historical/reference trees were extracted from their actual archives and compared directly:

| File | v2 / v4 | v5 | v6.0 M3L (A) | v6.1 D |
|---|---|---|---|---|
| `FunctionInliner.java` | 459 / 462 lines. Multi-block acyclic inlining up to 6 blocks, 24-instruction leaf budget, 96-line growth budget, constant argument specialization, recursive inlining up to depth 6, PHI predecessor remapping, and `FunctionEffects` analysis. v2 and v4 differ only in the changed-caller re-optimization guard. | 203 lines. Single-block fixed point only: 24 instructions, optional 32-instruction one-use leaf extension off by default. No multi-block, specialization, chain inlining, or effects. | Same as v5. | 508 lines. Preserves the existing single-block fixed point and adds I1, I2, I3 after it. |
| `FunctionEffects.java` | 84 lines. Fixed-point write summary over globals and formal pointer arguments. Used by historical forwarding/hoisting and by overwritten-store checks. Historical DSE checked only writes on a call, so it could miss a read-only call observing a store. | Absent. | Absent. | Absent in D. Reimplemented as an opt-in 249-line read/write analysis in E and E4 only. |
| `FunctionIR.java` | 276 lines. Adds `instructionCount`/`replaceInstruction` for removed lowering paths. | 263 lines. | Same as v5. | Same as A. |
| `IRGenerator.java` | 1613 / 1620 lines. Includes v2/v4 matrix, vector, and loop-lowering emitters. | 821 lines. Calls `FunctionInliner.optimize` only. | 821 lines. Adds `MemoryOptimizer.optimize(FunctionInliner.optimize(...))` after inlining. | Same as A; B05 constant-power expansion and the M3L pass order are untouched. |
| `ScalarOptimizer.java` | 1735 / 2247 lines. Integrates `FunctionEffects`, cross-block forwarding, overwritten-store analysis, and the old loop passes. | 1291 lines. Contains the A2 pointer pipeline and scalar cleanup. | 1297 lines. Adds `cleanMemoryResult` for M3L's dead-definition cleanup. | 1308 lines. Adds `cleanAfterInlining` for IPO; the existing full `optimize` path is unchanged. |
| `TailRecursionConverter.java` | 172 lines. Lacks the v5/A2 i32-only parameter and stack/alloca guards and the simultaneous argument-swap rename. | 181 lines. Adds those guards and `renameArguments`. | Same as v5. | Same as A; untouched. |
| `MemoryOptimizer.java` | Absent. | Absent. | 266 lines. M1 precise locations, M2 cross-block load forwarding, M3L local DSE. | Same as A; untouched in D. |

The useful IPO features removed between v4 and v5 were:

1. Multi-block inlining for small leaf functions.
2. Constant argument specialization with branch folding.
3. Bounded call-chain inlining.
4. Call memory summaries (`FunctionEffects`) for later memory optimization.

The v4 vector, matrix, loop-unrolling and microkernel machinery was not reintroduced.

### Implementation changes in candidate D

Only two files differ from v6.0 M3L in the recommended candidate: `FunctionInliner.java` and `ScalarOptimizer.java`. The complete diff is [candidate_D_vs_A.patch](forensics/v6_1_b01_ipo/candidate_D_vs_A.patch).

**I1 — Multi-block leaf inlining** ([FunctionInliner.java](forensics/v6_1_b01_ipo/lab/D/src/main/java/impl/FunctionInliner.java), line 217):

- Runs after the existing single-block fixed point.
- Selects call-free, non-`main0`, acyclic leaves with 2–4 basic blocks, at most 24 instructions, no allocation, and only forward edges in source order. The ordering rule rejects internal loops and converted tail loops.
- Renames SSA values and block labels, substitutes parameters by position, remaps PHI inputs when a caller block is split, and joins multiple `ret i32` blocks with a continuation PHI.
- Preserves memory operations and side effects in the callee body.
- Limits growth to 48 lines per caller.
- Calls `ScalarOptimizer.cleanAfterInlining`, which runs SCCP, CFG cleanup, CSE, and DCE without loop transformations.

**I2 — Constant argument specialization** ([FunctionInliner.java](forensics/v6_1_b01_ipo/lab/D/src/main/java/impl/FunctionInliner.java), line 111):

- Specializes acyclic functions when at least one scalar i32 argument at a direct call site is a constant.
- Keeps the original generic function and preserves call-site argument evaluation and the generic ABI.
- Accepts a clone only when constant folding strictly reduces both the instruction count and block count; folded clones are at most 24 lines.
- Reuses identical `(callee, constant arguments)` specializations, with at most 8 clones module-wide and 2 clones per generic callee.
- Single-block folded clones reuse the existing `inlineCall`; larger folded clones become callable residual clones. All rewriting uses `cleanAfterInlining`.

**I3 — Bounded call-chain inlining** ([FunctionInliner.java](forensics/v6_1_b01_ipo/lab/D/src/main/java/impl/FunctionInliner.java), line 227):

- Builds the user-call graph and identifies functions in recursive cycles. Functions in cycles are neither inlined nor modified, and calls into a recursive cycle remain intact.
- Inlines non-recursive acyclic callees with 1–4 blocks and at most 32 instructions, no allocation, and no internal loops.
- Limits expansion to depth 2 and 72 added lines per caller.
- Reuses the existing `inlineCall` for one-block callees and the shared multi-block `splice` for multi-block callees.
- Prioritizes already-proven leaf work by running after I1 and the existing single-block fixed point.

**Post-inlining scalar cleanup** ([ScalarOptimizer.java](forensics/v6_1_b01_ipo/lab/D/src/main/java/impl/ScalarOptimizer.java), line 29):

- `optimize(String)` remains the original full scalar pipeline.
- `cleanAfterInlining(String)` runs `propagate`, `rewrite`, `cleanControlFlow`, `eliminateCommonExpressions`, and `removeDeadDefinitions`.
- It skips `promoteAggregateSlots`, `hoistLoopInvariantExpressions`, `versionAffineOffsetLoop`, and `strengthReduceLoopAddresses`, so IPO does not trigger aggressive loop transformations.

**Preserved passes:** A2 pointer induction and pointer termination in `ScalarOptimizer.optimize`, B05 constant-power expansion in `IRGenerator`, direct scalar tail-recursion conversion in `TailRecursionConverter`, M1/M2/M3L in `MemoryOptimizer`, and the existing single-block inliner are all preserved. `MemoryOptimizer.java`, `IRGenerator.java`, `FunctionIR.java`, `IrInstruction.java`, `TailRecursionConverter.java`, and `Splc.g4` have the same hashes in A and D.

**I4 — FunctionEffects (evaluated in E/E4, not enabled in D):**

- Computes separate read and write root sets for direct user calls, mapping global roots and formal pointer parameters to call-site roots.
- Treats recursive cycles, unknown external calls, unresolved roots, and unmodeled instructions as unknown.
- In `MemoryOptimizer`, write summaries can preserve live stores across a call and invalidate only potentially written roots. Read and write summaries are both required to let dead-store elimination cross a call; a call that reads a location remains a barrier.
- Targeted micro-tests show the analysis works, but it changes zero IR modules in the 95-program suite. See section 2.

## 2. Independent I1–I4 ablation results

All timing results below are from the final 21-round interleaved run (`final.*`) and the 41-round B01 repeat (`recheck.*`). Raw observations are in [final.raw.csv](forensics/v6_1_b01_ipo/lab/final.raw.csv), [recheck.raw.csv](forensics/v6_1_b01_ipo/lab/recheck.raw.csv), and the per-candidate `gate-*.raw.csv` files. Identical executables share one measurement per round and are marked with `measured_as` in the raw CSV.

| Candidate | Features | B01 21r / A | B01 41r / A | B02 / A | B03 / A | B04 / A | B05 / A | Frozen B04 / v1 | Distinct changed binaries vs A |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| A | v6.0 M3L | 1.00000 | 1.00000 | 1.00000 | 1.00000 | 1.00000 | 1.00000 | 1.01223 | 0 |
| B | A + I1 | 1.14575 | 1.12192 | 1.00000 | 1.00000 | 1.00326 | 1.00000 | 1.01223 | 8 |
| C | A + I1 + I2 | 1.32696 | 1.29677 | 1.00000 | 1.00000 | 1.00326 | 1.00000 | 1.01223 | 10 |
| D | A + I1 + I2 + I3 | **1.39242** | **1.35554** | 1.00000 | 1.00000 | 1.00326 | 1.00000 | 1.01223 | 10 |
| E | D + I4 | 1.39242 | 1.35554 | 1.00000 | 1.00000 | 1.00326 | 1.00000 | 1.01223 | 10 |
| E4 | C + I4 (extra) | 1.32696 | 1.29677 | 1.00000 | 1.00000 | 1.00326 | 1.00000 | 1.01223 | 10 |

Incremental gains:

| Stage | 21-round ratio | 41-round B01 ratio | Observation |
|---|---:|---:|---|
| I1: B / A | 1.14575 | 1.12192 | Reproducible B01 gain; changes 8 programs. |
| I2: C / B | 1.15816 | 1.15585 | Reproducible gain on `specialization_loop` (2.084× A, 2.063× in repeat). |
| I3: D / C | 1.04933 | 1.04532 | Reproducible gain on both `recursive_effect` inputs; gate run also gave 1.05830× and 1.04684×. |
| I4: E / D | 1.00000 | 1.00000 | Zero binary change. |
| I4: E4 / C | 1.00000 | 1.00000 | Zero binary change. |

Per-stage implementation evidence:

- **I1** changed `multiblock_inline` (1.11814× A), `call_chain_loop_example` (1.13510× A), both `recursive_effect` inputs (1.23819× and 1.25642× A), and B04 `records_stride_call` (1.06864× and 1.04516× A). Four untimed cases also changed. See [A-B.csv](forensics/v6_1_b01_ipo/lab/final.diff/A-B.csv).
- **I2** changed `specialization_loop`, `call_effects_example`, and `constant_specialize_example`. On `specialization_loop`, the constant branch was folded: IR instructions `-1`, assembly instructions `-7`, and `.text` `-32` bytes. The generic `pick` function remained present. See [B-C.csv](forensics/v6_1_b01_ipo/lab/final.diff/B-C.csv).
- **I3** changed `recursive_effect` (1.14291× and 1.11313× over C), `call_effects_example`, and `cfg_cse_example`. In `recursive_effect`, `chain` was inlined into `main0` twice while the recursive `recur` calls remained. No recursive function was cloned. See [C-D.csv](forensics/v6_1_b01_ipo/lab/final.diff/C-D.csv).
- **I4** produced no binary diffs. `D-E.csv` is empty, and E4 is byte-identical to C across all 95 programs. The targeted micro-test suite nevertheless confirmed the intended semantics:

| I4 micro case | C loads / stores | E4 loads / stores | Required behavior |
|---|---:|---:|---|
| `ro_forward` | 2 / 1 | 1 / 1 | Forward across a read-only call. |
| `partial_write` | 2 / 2 | 1 / 2 | Preserve live value across a call writing a different global. |
| `alias_write` | 3 / 2 | 3 / 2 | Do not forward across a call writing the same global. |
| `dse_other` | 1 / 3 | 1 / 2 | Remove a dead store across a call that touches another global. |
| `dse_read_same` | 1 / 2 | 1 / 2 | Keep the store because the call reads it. |
| `recursion` | 1 / 2 | 1 / 2 | Keep recursion conservative. |

All six micro cases match expected output and pass `opt-19 -passes=verify`. See [i4_cases/summary.csv](forensics/v6_1_b01_ipo/lab/i4_cases/summary.csv). Because the module does not change any timed or untimed suite binary, it is not enabled in the recommended candidate.

## 3. B01 per-program performance

`B01` contains 5 timed inputs across 4 programs. Medians are subprocess user+system CPU microseconds from the 21-round final run; `D` and `E` are identical binaries.

| ID | Program | A µs | B µs (×A) | C µs (×A) | D µs (×A) | D 41r ×A |
|---:|---|---:|---:|---:|---:|---:|
| 006 | `specialization_loop` | 8537 | 8537 (1.000) | 4097 (2.084) | 4097 (2.084) | 2.063 |
| 007 | `multiblock_inline` | 9332 | 8346 (1.118) | 8346 (1.118) | 8346 (1.118) | 1.042 |
| 123 | `call_chain_loop_example` | 7444 | 6558 (1.135) | 6558 (1.135) | 6558 (1.135) | 1.139 |
| 134 | `recursive_effect` | 7496 | 6054 (1.238) | 6054 (1.238) | 5297 (1.415) | 1.326 |
| 135 | `recursive_effect` | 16875 | 13431 (1.256) | 13431 (1.256) | 12066 (1.399) | 1.410 |
| | **B01 geometric mean** | **1.000** | **1.14575** | **1.32696** | **1.39242** | **1.35554** |

The final 21-round `D` ratios are all positive for every changed input. The 41-round repeat preserves the ordering and the I3 gain on `recursive_effect`. Full ranges and all raw rounds are in [final.inputs.csv](forensics/v6_1_b01_ipo/lab/final.inputs.csv), [final.raw.csv](forensics/v6_1_b01_ipo/lab/final.raw.csv), [recheck.inputs.csv](forensics/v6_1_b01_ipo/lab/recheck.inputs.csv), and [recheck.raw.csv](forensics/v6_1_b01_ipo/lab/recheck.raw.csv).

These are local proxy measurements. They demonstrate recovery relative to v6.0 in this harness, but they are not an OJ score and do not establish the historical v4 OJ figure of 1.7002× without an OJ run.

## 4. Full five-branch regression results

The first five table rows report the 76 historic timed inputs (ratios relative to A); the frozen B04 row reports the 27-input v1 gate, weighted `padded = 8/15`, `padded_reverse = 4/15`, and `matrix_tiles = 3/15`, matching the v6.0 harness. The legacy B04 row is retained as a diagnostic and is not the v1 comparison. Summary source: [final.summary.csv](forensics/v6_1_b01_ipo/lab/final.summary.csv).

| Branch | Inputs | Constraint | A | B | C | D | E | Worst D input / A | Status |
|---|---:|---|---:|---:|---:|---:|---:|---:|---|
| B01 | 5 | Reproducible improvement over v6.0 | 1.00000 | 1.14575 | 1.32696 | **1.39242** | **1.39242** | 1.11814 | Pass |
| B02 | 13 | ≥ 0.98× v6.0 | 1.00000 | 1.00000 | 1.00000 | 1.00000 | 1.00000 | 1.00000 | Pass |
| B03 | 19 | ≥ 0.98× v6.0 M3L | 1.00000 | 1.00000 | 1.00000 | 1.00000 | 1.00000 | 1.00000 | Pass |
| B04 legacy | 34 | Diagnostic / v6.0 preservation | 1.00000 | 1.00326 | 1.00326 | 1.00326 | 1.00326 | 1.00000 vs A | Pass |
| B05 | 5 | ≥ 0.98× v6.0 | 1.00000 | 1.00000 | 1.00000 | 1.00000 | 1.00000 | 1.00000 | Pass |
| B04 frozen | 27 | ≥ 0.98× original v1 | 1.01223 | 1.01223 | 1.01223 | **1.01223** | 1.01223 | 1.00000 vs A | Pass |

No individual candidate-vs-v6.0 regression exceeded 5% in the final 21-round run; the minimum per-input `vsA` for D is 1.00000. Two frozen B04 inputs (`f-matrix_tiles-8-5`, `f-padded-15-7`) showed ratios below 0.95 to v1 in the 21-round run, but their binaries are identical to v6.0. A 61-round interleaved retest of those two inputs gave 0.97834 and 0.97665 for both A and D, so the dip was not stable; see [frozen-slow.summary.csv](forensics/v6_1_b01_ipo/lab/frozen-slow.summary.csv) and [frozen-slow.raw.csv](forensics/v6_1_b01_ipo/lab/frozen-slow.raw.csv).

### LLVM IR, assembly, and code size

Static totals across the 95 distinct native builds in the suite are from [final.diff/totals.csv](forensics/v6_1_b01_ipo/lab/final.diff/totals.csv). `.text` includes the fixed runtime and is measured with `size -A`; executable file size is page-aligned and stayed unchanged for the changed programs.

| Candidate | IR instructions | Assembly instructions | `.text` bytes | Loads | Stores | GEPs | Pointer PHIs |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 5332 | 9857 | 85382 | 360 | 294 | 879 | 211 |
| B | 5440 | 10002 | 85878 | 367 | 300 | 887 | 211 |
| C | 5441 | 9988 | 85814 | 368 | 301 | 887 | 211 |
| D | 5494 | 10065 | 86102 | 373 | 305 | 892 | 211 |
| E | 5494 | 10065 | 86102 | 373 | 305 | 892 | 211 |
| E4 | 5441 | 9988 | 85814 | 368 | 301 | 887 | 211 |

D adds 162 IR instructions (+3.0%), 208 assembly instructions (+2.1%), and 720 `.text` bytes (+0.84%) across all 95 programs. The increase is concentrated in B01 (+432 `.text` bytes on 4 programs); B02, B03, B05, and frozen B04 are byte-identical to A; B04 changes only `records_stride_call` (+144 `.text` bytes). Static totals for the branches are in [final.diff/totals.csv](forensics/v6_1_b01_ipo/lab/final.diff/totals.csv).

## 5. B03 M3L and B04 A2 preservation evidence

### B03 M3L

| Check | A | D |
|---|---:|---:|
| B03 timed inputs | 19 | 19 |
| B03 speedup relative to A | 1.00000 | 1.00000 |
| B03 programs byte-identical in IR / CFG / assembly / executable | 10/10 | 10/10 |
| B03 static totals (IR / assembly / `.text` / loads / stores / GEPs / pointer PHIs) | 574 / 1062 / 9156 / 43 / 40 / 109 / 35 | same |
| `MemoryOptimizer.java` SHA-256 | `dc837958...` | `dc837958...` |

M1/M2/M3L are therefore unchanged. The only source difference in the scalar layer is the added `cleanAfterInlining` path, which does not alter `MemoryOptimizer` or the original full scalar path.

### B04 A2

The designated B04 gate is the frozen 27-input suite (9 programs). All 9 programs are byte-identical between A and D in LLVM IR, CFG, assembly, and executables, which preserves loop CFG, scalar cleanup/epilogue blocks, and register allocation:

| Frozen program | Blocks | Pointer PHIs | Pointer compares | GEPs | Loop GEPs | IR/CFG/ASM/EXE equal A–D |
|---|---:|---:|---:|---:|---:|---|
| `matrix_tiles-6` | 13 | 6 | 1 | 23 | 17 | yes |
| `matrix_tiles-7` | 13 | 6 | 1 | 25 | 17 | yes |
| `matrix_tiles-8` | 13 | 6 | 1 | 22 | 16 | yes |
| `padded-15` | 11 | 5 | 2 | 31 | 23 | yes |
| `padded-16` | 11 | 4 | 2 | 30 | 22 | yes |
| `padded-17` | 11 | 4 | 2 | 32 | 24 | yes |
| `padded_reverse-15` | 11 | 4 | 2 | 28 | 20 | yes |
| `padded_reverse-16` | 11 | 4 | 2 | 28 | 20 | yes |
| `padded_reverse-17` | 11 | 4 | 2 | 32 | 24 | yes |

Across the legacy 34-input B04 proxy, 17 of 18 programs are byte-identical to A. The sole changed program is `records_stride_call`, where I1 inlines the small `touch` helper: pointer PHIs remain `0 -> 0`, pointer compares remain `0 -> 0`, GEPs remain `14 -> 14`, loop GEPs remain `12 -> 12`, loop loads remain `8 -> 8`, and loop stores remain `7 -> 7`; loop calls drop `2 -> 0`. Its two timed inputs improve 1.06864× and 1.04516×. The static growth is +31 IR instructions, +41 assembly instructions, and +144 `.text` bytes, with static spill/reload annotations +5/+9; no A2 loop rewrite is introduced.

Additionally:

- `ScalarOptimizer.optimize(String)` retains the original A2 pointer induction/termination pipeline; only the new `cleanAfterInlining` path omits loop passes.
- `TailRecursionConverter.java` is byte-identical to A (`ed0f0ddc...`).
- `IRGenerator.java` is byte-identical to A (`b8ff7de7...`), preserving B05 constant-power expansion and M3L ordering.
- Frozen B04 is 1.01223× original v1, above the 0.98× requirement. Details are in [final.preserve.csv](forensics/v6_1_b01_ipo/lab/final.preserve.csv) and [A-B.csv](forensics/v6_1_b01_ipo/lab/final.diff/A-B.csv).

## 6. Correctness and LLVM verifier results

Every candidate was built independently and checked with `make test`, the 176-case historic suite, the 27-case frozen B04 suite, LLVM 19 verification, Clang 19 `-O0` compilation, and exact native stdout comparison.

| Candidate | `make test` | 176 historic | 27 frozen | LLVM 19 verifier | Native stdout | `javac --release 17 -Xlint:all -Werror` | Extra 12 IPO/memory fixtures |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | pass | 176/176 | 27/27 | pass | pass | pass | 12/12 |
| B | pass | 176/176 | 27/27 | pass | pass | pass | 12/12 |
| C | pass | 176/176 | 27/27 | pass | pass | pass | 12/12 |
| D | pass | 176/176 | 27/27 | pass | pass | pass | 12/12 |
| E | pass | 176/176 | 27/27 | pass | pass | pass | 12/12 |
| E4 | pass | 176/176 | 27/27 | pass | pass | pass | 12/12 |
| V1 baseline | reference | — | 27/27 | pass | pass | — | — |

The 203 combined verification rows per candidate are recorded in [native/D/verification.csv](forensics/v6_1_b01_ipo/lab/native/D/verification.csv) and the corresponding `native/<candidate>/verification.csv` files. The public `make test` logs are in [build/D/public.log](forensics/v6_1_b01_ipo/lab/build/D/public.log) and the other `build/<candidate>/public.log` files. The 12 extra fixtures include multi-block returns, PHI joins, aliases, side-effecting branches, specialization, recursion, and wrapping arithmetic; see [extra/D/results.csv](forensics/v6_1_b01_ipo/lab/extra/D/results.csv). A copy of the validation commands and timing methodology is in [BENCHMARK.md](forensics/v6_1_b01_ipo/lab/BENCHMARK.md).

## 7. Recommended candidate and rollback instructions

**Recommendation: D.**

- Recommended source: [forensics/v6_1_b01_ipo/lab/D](forensics/v6_1_b01_ipo/lab/D)
- Recommended package: [forensics/v6_1_b01_ipo/candidates/D/submission.zip](forensics/v6_1_b01_ipo/candidates/D/submission.zip)
- Package SHA-256: `b28d3999dbdb3be2d31245334a9b6139fdf29575c605109c1b6097e41adc5cac`
- The package contains `Splc.g4` plus all seven implementation Java files and has been byte-checked against the D source snapshot.

D gives the best validated B01 result while leaving B02/B03/B05 byte-identical and the frozen B04 result unchanged. I4 adds source and compile-time work without changing any of the 95 suite binaries, so it remains disabled. E and E4 are retained only as reproducible ablated evidence.

Rollback:

1. **D to C (remove I3):** use [lab/C](forensics/v6_1_b01_ipo/lab/C), or set `-Dv61.chain=false` when compiling D. This removes the `recursive_effect` gain and leaves I1+I2 intact.
2. **C to B (remove I2):** use [lab/B](forensics/v6_1_b01_ipo/lab/B), or set `-Dv61.specialize=false` when compiling C. This restores `specialization_loop` to v6.0 behavior.
3. **B to A (remove I1):** use [lab/A](forensics/v6_1_b01_ipo/lab/A), or set `-Dv61.leaf=false` when compiling B. I1 is the pass that changes B01 `multiblock_inline`, `call_chain_loop_example`, `recursive_effect`, and B04 `records_stride_call`.
4. **Full v6.0 rollback:** restore [forensics/v6_b03/build/M3L/submission.zip](forensics/v6_b03/build/M3L/submission.zip) (SHA-256 `96d3a8f8...`) or copy only `FunctionInliner.java` and `ScalarOptimizer.java` from [lab/A](forensics/v6_1_b01_ipo/lab/A) over D. The other five implementation files and `Splc.g4` are already identical to v6.0.

Reproduction order used for the retained evidence. Work in a new copy so the retained evidence is not overwritten:

```sh
cp -a forensics/v6_1_b01_ipo/lab forensics/repro_v61_ipo
cd forensics/repro_v61_ipo
python3 -B vbench.py validate A B C D E E4
bash checkpublic A B C D E E4
bash finals A B C D E E4
python3 -B extra/run.py verify A B C D E E4
```

The raw timing data, intermediate gate runs, source snapshots, IR/assembly diffs, preservation tables, and micro-tests are preserved under [forensics/v6_1_b01_ipo](forensics/v6_1_b01_ipo).
