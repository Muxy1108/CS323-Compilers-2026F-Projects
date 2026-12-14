# Project 6 — Benchmark Calibration Report

This report freezes the actual historical submission packages, reruns them under one local toolchain and input set, audits the benchmark programs, measures local–OJ correlation, and proposes a conservatively regularized three-layer benchmark. No compiler optimization source was edited, no submission archive was overwritten, no test was removed, no OJ submission was made, and no Git push was performed.

The main result is a clear separation between mechanism evidence and OJ prediction. The existing B04 frozen proxy remains the only branch with a validated absolute match to recorded OJ scores. The B01 and B03 local proxies are strong mechanism detectors whose aggregate gains are dominated by a few tailored programs; they overstate the observed v6.1 OJ change by orders of magnitude. Recalibration improves B03 ordering and preserves B01/B04 ordering, while absolute scale prediction remains limited by sparse historical OJ data and distribution shift.

## 1. Historical version identities and package hashes

The root file `submission_v6.zip` is the **v6.1** package. The actual **v6.0** package is `forensics/v6_b03/build/M3L/submission.zip`. This naming ambiguity is material and is frozen explicitly below. `v0` is included as an extra pre-v1 reference because it has a recorded B04 OJ score; the requested sequence remains v1 through v6.1.

| Version | Authoritative archive | SHA-256 | Git/source anchor | Archive matches source tree | Identity note |
| --- | --- | --- | --- | --- | --- |
| v0 | submission_v0.zip | `765c45f8d7c2216cf727a9d36422daddc780bf6037dd23390017de9e8e5ecdbf` | ad5b25f | no (4 files) |  |
| v1 | submission_v1.zip | `9c26b62476b194a74c7de775a9a9e0f96112f8d0f92f3e98caa7fa42aca25fc4` | ad5b25f | no (2 files) |  |
| v2 | submission_v2.zip | `41a4f24b80dffe81730cffacda401262f99bcd09dce1b8f5ddf3118c12e3c30d` | 1f1b747 | yes | The lowercase submission_v2.zip introduced at 244ceff has the same Git blob. |
| v3 | submission_v3.zip | `6eeb871268fe51cb268ef47f0e5831f65e8cc5485301c93b810cef3ab9e20de3` | ad6feed | yes |  |
| v4 | submission_v4.zip | `ef517e3aa9ba4050a083356d7c17307c5cf9c9abe2f14672d589b357faf51df6` | 96b7dbc | yes |  |
| v5 | submission_v5.zip | `560181cf5c81abec85bbe7d4c0e6775f03662a24cb60cbae654c965f34bff6a7` | 96b7dbc (working-tree package; not committed) | yes | Byte-identical to forensics/v5a2/T/submission.zip and matches forensics/v6_b03/V5 sources. |
| v6.0 | forensics/v6_b03/build/M3L/submission.zip | `96d3a8f8b11190cd8ccd110fec4a4d1c4f273ecfe5694296e7e649e2049e6557` | 96b7dbc (working-tree experiment) | yes | v6.0 M3L candidate; root submission_v6.zip is v6.1, not v6.0. |
| v6.1 | submission_v6.zip | `b28d3999dbdb3be2d31245334a9b6139fdf29575c605109c1b6097e41adc5cac` | 96b7dbc (working-tree experiment) | yes | Root submission_v6.zip is byte-identical to forensics/v6_1_b01_ipo/candidates/D/submission.zip. |

Source/package differences are deliberate provenance evidence. The v1 archive differs from the `ad5b25f` source tree in `IrInstruction.java` and `ScalarOptimizer.java`; the archive is the submission identity. The v2 package matches `1f1b747` (and the lowercase duplicate at `244ceff`). v3 and v4 match `ad6feed` and `96b7dbc`. v5 matches `forensics/v5a2/T` and `forensics/v6_b03/V5`; v6.0 matches the M3L snapshot, and v6.1 matches `forensics/v6_1_b01_ipo/lab/D`. Complete per-member hashes are in [version_members.csv](benchmark_calibration/data/version_members.csv). Local candidate archives (the v5 conservative/diagnostic/performance zips and v6.1 A/B/C/E ablations) are not historical submissions and are excluded from the version matrix.

| Version | Compiler mechanisms represented by the archive | Calibration role |
| --- | --- | --- |
| v0 | Pre-v1 baseline archive | B04 absolute OJ reference only (1.0971×). |
| v1 | Single-block inlining; scalar simplification, SROA, LICM, pointer induction/termination | Historical B01/B02/B04/B05 baseline; B04 score 1.8022×. |
| v2 | Multi-block/chain/recursive inlining, constant specialization, tail recursion, FunctionEffects forwarding/DSE/join values, loop transforms, vector/matrix kernels | Large local changes and the B04 local regression. |
| v3 | v2.1 fixes plus early counted reduction, affine-offset versioning, power budget, short-reduction policy | B03/B04 OJ recover; B02 local gains are much larger than observed OJ changes. |
| v4 | v3.1/v3.2 policies: deferred partial unroll, short scalar reductions, short store cost, profitability model | Last pre-v5 compiler with the full v2/v4 transform stack. |
| v5 | Incremental reconstruction: single-block inlining, direct scalar tail recursion, A2 pointer induction/termination, B05 constant-power budget; no v2/v4 multi-block IPO or matrix/vector stack | Actual v5 package is the `T` package; local B04 returns near v1. |
| v6.0 | v5 plus MemoryOptimizer M1/M2/M3L: precise locations, exact i32 store-to-load forwarding, local DSE | M3L local B03 gain; frozen B04 binaries unchanged from v5. |
| v6.1 | v6.0 plus multi-block leaf inlining (I1), constant specialization (I2), bounded chain inlining (I3), and post-inline scalar cleanup | B01 local IPO gain; B02/B03/B05 and frozen B04 binaries unchanged locally. |

## 2. Local reproduction and historical performance matrix

### 2.1 Uniform environment, inputs, and validity

All builds were compiled from their authoritative archives in isolated trees using OpenJDK 21.0.13.1 with `--release 17`, ANTLR 4.13.2 (`eae2dfa119a64327444672aff63e9ec35a20180dc5b8090b7a6ab85125df4d76`), LLVM/Clang 19.1.1, the same `Makefile`, `Main.java`, `SplLexer.g4`, and `runtime.c` from repository HEAD `96b7dbcf10461e92e09aea630455fe67712a858e`. No `-D` optimization overrides were supplied. Student IR used `opt-19 -passes=verify` and `clang-19 -O0`; native runs used the 128 MiB stack and exact stdout checks. The independent C reference was compiled with `clang-19 -O0 -fwrapv`; at `-O0` the checked C files produced identical assembly with and without `-fwrapv`.

Timing was serialized on logical CPU 2 (Intel(R) Core(TM) i7-14700HX), one warmup plus 21 randomized rounds per input, recording subprocess user+system CPU time. Byte-identical executables were measured once per round and shared. The clean session contains 142 timed inputs: 103 standard inputs (76 historic proxies + 27 frozen B04 inputs) and 39 new microbenchmark inputs, with C `-O0` included in every interleaved round. Raw observations are preserved in [raw_timing_with_c.csv.gz](benchmark_calibration/data/raw_timing_with_c.csv.gz).

| Version | All 242 verification rows passed | Timed valid / 142 | Compile/LLVM failures | Output mismatches | Native exits/timeouts |
| --- | --- | --- | --- | --- | --- |
| v0 | 241/242 | 142/142 | 0 | 0 | 1 |
| v1 | 235/242 | 142/142 | 5 | 0 | 2 |
| v2 | 234/242 | 140/142 | 0 | 6 | 2 |
| v3 | 239/242 | 142/142 | 0 | 2 | 1 |
| v4 | 239/242 | 142/142 | 0 | 2 | 1 |
| v5 | 242/242 | 142/142 | 0 | 0 | 0 |
| v6.0 | 242/242 | 142/142 | 0 | 0 | 0 |
| v6.1 | 242/242 | 142/142 | 0 | 0 | 0 |

v5, v6.0 and v6.1 pass all 242 rows. The older failures reproduce the known issues in the archive: v0 has one untimed crash, v1 has five LLVM/compile failures and two native exits, v2 has six output mismatches and two native exits, and v3/v4 each have two output mismatches and one native exit. Only two timed inputs lose one version: v2 fails the two timed `symbolic_calls` B03 inputs. Cross-version B03 calculations use the common 17-input set (9 programs); all other timed branches are complete. No invalid timing is included.

### 2.2 Branch-level local-versus-OJ matrix

`speedup` is the geometric mean of `C-O0 median / version median` on the common valid set. OJ values are actual speedups recorded in the repository; a dash means no actual OJ score is present and none was invented. The B04 primary row is the frozen 27-input anchor with 8:4:3 family weights; the legacy 34-input B04 proxy is shown separately. Cell-level OJ provenance is retained in [known_oj_scores.json](benchmark_calibration/data/known_oj_scores.json).

| Benchmark group | Version | n | Geo mean µs | Speedup vs C | Speedup vs v1 | Median / max relative IQR | Actual OJ speedup |
| --- | --- | --- | --- | --- | --- | --- | --- |
| B01 (5 inputs) | v0 | 5 | 6401.5 | 0.878 | 0.738 | 0.034 / 0.051 | — |
| B01 (5 inputs) | v1 | 5 | 4721.9 | 1.190 | 1.000 | 0.034 / 0.051 | 1.5357 |
| B01 (5 inputs) | v2 | 5 | 2939.9 | 1.912 | 1.606 | 0.026 / 0.065 | 1.6948 |
| B01 (5 inputs) | v3 | 5 | 2939.9 | 1.912 | 1.606 | 0.026 / 0.065 | — |
| B01 (5 inputs) | v4 | 5 | 2953.1 | 1.903 | 1.599 | 0.031 / 0.065 | 1.7002 |
| B01 (5 inputs) | v5 | 5 | 4457.0 | 1.261 | 1.059 | 0.037 / 0.051 | — |
| B01 (5 inputs) | v6.0 | 5 | 4399.7 | 1.277 | 1.073 | 0.031 / 0.051 | — |
| B01 (5 inputs) | v6.1 | 5 | 3213.5 | 1.749 | 1.469 | 0.039 / 0.224 | — |
| B02 (13 inputs) | v0 | 13 | 3228.9 | 1.093 | 0.983 | 0.041 / 0.161 | — |
| B02 (13 inputs) | v1 | 13 | 3175.5 | 1.112 | 1.000 | 0.059 / 0.174 | 1.8701 |
| B02 (13 inputs) | v2 | 13 | 2760.8 | 1.279 | 1.150 | 0.052 / 0.141 | 1.8582 |
| B02 (13 inputs) | v3 | 13 | 1547.4 | 2.281 | 2.052 | 0.088 / 0.159 | — |
| B02 (13 inputs) | v4 | 13 | 1541.6 | 2.290 | 2.060 | 0.080 / 0.159 | — |
| B02 (13 inputs) | v5 | 13 | 3177.7 | 1.111 | 0.999 | 0.059 / 0.174 | — |
| B02 (13 inputs) | v6.0 | 13 | 3177.7 | 1.111 | 0.999 | 0.059 / 0.174 | — |
| B02 (13 inputs) | v6.1 | 13 | 3177.7 | 1.111 | 0.999 | 0.059 / 0.174 | — |
| B03 (17 common of 19) | v0 | 17 | 4852.4 | 1.228 | 0.908 | 0.028 / 0.079 | — |
| B03 (17 common of 19) | v1 | 17 | 4408.3 | 1.351 | 1.000 | 0.045 / 0.346 | 1.4802 |
| B03 (17 common of 19) | v2 | 17 | 4724.3 | 1.261 | 0.933 | 0.032 / 0.191 | 1.5897 |
| B03 (17 common of 19) | v3 | 17 | 3399.6 | 1.752 | 1.297 | 0.038 / 0.243 | 1.5889 |
| B03 (17 common of 19) | v4 | 17 | 3273.9 | 1.819 | 1.346 | 0.033 / 0.227 | 1.5893 |
| B03 (17 common of 19) | v5 | 17 | 4408.3 | 1.351 | 1.000 | 0.045 / 0.346 | 1.4801 |
| B03 (17 common of 19) | v6.0 | 17 | 4020.3 | 1.482 | 1.097 | 0.066 / 0.346 | — |
| B03 (17 common of 19) | v6.1 | 17 | 4020.3 | 1.482 | 1.097 | 0.066 / 0.346 | — |
| B04 frozen (27, 8:4:3) | v0 | 27 | 4636.2 | 1.211 | 0.675 | 0.065 / 0.340 | 1.0971 |
| B04 frozen (27, 8:4:3) | v1 | 27 | 3129.1 | 1.794 | 1.000 | 0.100 / 0.365 | 1.8022 |
| B04 frozen (27, 8:4:3) | v2 | 27 | 3473.6 | 1.616 | 0.901 | 0.070 / 0.455 | 1.5595 |
| B04 frozen (27, 8:4:3) | v3 | 27 | 3500.8 | 1.604 | 0.894 | 0.075 / 0.455 | 1.5608 |
| B04 frozen (27, 8:4:3) | v4 | 27 | 3698.9 | 1.518 | 0.846 | 0.082 / 0.543 | 1.5601 |
| B04 frozen (27, 8:4:3) | v5 | 27 | 3157.3 | 1.778 | 0.991 | 0.103 / 0.487 | — |
| B04 frozen (27, 8:4:3) | v6.0 | 27 | 3157.3 | 1.778 | 0.991 | 0.103 / 0.487 | — |
| B04 frozen (27, 8:4:3) | v6.1 | 27 | 3157.3 | 1.778 | 0.991 | 0.103 / 0.487 | — |
| B04 legacy (34) | v0 | 34 | 5509.7 | 1.131 | 0.746 | 0.034 / 0.116 | 1.0971 |
| B04 legacy (34) | v1 | 34 | 4109.5 | 1.516 | 1.000 | 0.050 / 0.451 | 1.8022 |
| B04 legacy (34) | v2 | 34 | 3525.1 | 1.767 | 1.166 | 0.040 / 0.193 | 1.5595 |
| B04 legacy (34) | v3 | 34 | 2983.0 | 2.088 | 1.378 | 0.045 / 0.193 | 1.5608 |
| B04 legacy (34) | v4 | 34 | 2918.1 | 2.135 | 1.408 | 0.045 / 0.193 | 1.5601 |
| B04 legacy (34) | v5 | 34 | 4138.4 | 1.505 | 0.993 | 0.044 / 0.173 | — |
| B04 legacy (34) | v6.0 | 34 | 4030.3 | 1.546 | 1.020 | 0.044 / 0.211 | — |
| B04 legacy (34) | v6.1 | 34 | 4017.6 | 1.551 | 1.023 | 0.046 / 0.211 | — |
| B05 (5 inputs) | v0 | 5 | 8882.2 | 1.320 | 1.000 | 0.035 / 0.060 | — |
| B05 (5 inputs) | v1 | 5 | 8882.2 | 1.320 | 1.000 | 0.035 / 0.060 | 2.0909 |
| B05 (5 inputs) | v2 | 5 | 8772.0 | 1.336 | 1.013 | 0.025 / 0.045 | 2.0876 |
| B05 (5 inputs) | v3 | 5 | 3804.4 | 3.081 | 2.335 | 0.025 / 0.054 | — |
| B05 (5 inputs) | v4 | 5 | 3804.4 | 3.081 | 2.335 | 0.025 / 0.054 | — |
| B05 (5 inputs) | v5 | 5 | 3838.4 | 3.054 | 2.314 | 0.028 / 0.070 | — |
| B05 (5 inputs) | v6.0 | 5 | 3838.4 | 3.054 | 2.314 | 0.028 / 0.070 | — |
| B05 (5 inputs) | v6.1 | 5 | 3838.4 | 3.054 | 2.314 | 0.028 / 0.070 | — |

The B04 comparison is the clearest calibration result. On the frozen 27 inputs, the absolute local speedups for v1–v4 are 1.794, 1.616, 1.604 and 1.518, versus actual OJ 1.8022, 1.5595, 1.5608 and 1.5601. The absolute errors are −0.4%, +3.6%, +2.8% and −2.7%, and every version pair agrees within the OJ 1% tie rule. Exact Spearman is 0.40 on requested v1–v4 (0.70 if the extra v0 reference is included), because the three middle scores are tied within 1%. The legacy 34-input suite reverses v1 against v4 locally (1.516 versus 2.135) while OJ is 1.8022 versus 1.5601; it must not be used as the B04 score.

The B01 and B03 proxy changes are much larger than OJ. v6.1/v6.0 on the local B01 proxy is +36.9%, while the reported v6.1 B01 OJ change (interpreted as v6.1 versus the prior official v5 score) is +0.0065%. v6.0/v5 on the local B03 proxy is +9.65% in this clean rerun (the earlier retained reports record 7.75–7.80%), while the reported v6.1 B03 OJ change carrying M3L is +0.027% under the same interpretation. The input-weighted B03 number is dominated by mechanism probes described in Section 5.

### 2.3 Static code shape and optimization statistics

Static counts are summed over distinct programs in each standard proxy branch. They describe generated code shape, not dynamic execution frequency. `.text` bytes include the fixed runtime. `phi`/pointer-PHI, vector IR and annotated Spill/Reload counts give mechanism evidence that timing medians alone cannot provide.

| Branch | Version | Progs | IR inst | Blocks | ASM inst | .text B | Loads | Stores | GEPs | Calls | ptr PHI | Vector IR | Spill/Reload |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| B01 | v1 | 4 | 171 | 48 | 312 | 3000 | 5 | 2 | 2 | 20 | 0 | 0 | 45/64 |
| B01 | v2 | 4 | 441 | 109 | 792 | 4744 | 12 | 10 | 9 | 21 | 0 | 0 | 125/176 |
| B01 | v3 | 4 | 441 | 109 | 792 | 4744 | 12 | 10 | 9 | 21 | 0 | 0 | 125/176 |
| B01 | v4 | 4 | 437 | 109 | 791 | 4744 | 12 | 10 | 5 | 21 | 0 | 0 | 126/181 |
| B01 | v5 | 4 | 173 | 49 | 315 | 3016 | 5 | 2 | 2 | 19 | 0 | 0 | 49/66 |
| B01 | v6.0 | 4 | 172 | 49 | 314 | 3000 | 4 | 2 | 2 | 19 | 0 | 0 | 49/66 |
| B01 | v6.1 | 4 | 254 | 67 | 444 | 3432 | 8 | 6 | 5 | 14 | 0 | 0 | 68/94 |
| B02 | v1 | 8 | 355 | 56 | 656 | 6336 | 16 | 18 | 61 | 32 | 21 | 0 | 148/128 |
| B02 | v2 | 8 | 594 | 74 | 1011 | 7920 | 55 | 58 | 114 | 31 | 18 | 0 | 203/188 |
| B02 | v3 | 8 | 541 | 59 | 876 | 7440 | 48 | 58 | 112 | 31 | 20 | 0 | 169/144 |
| B02 | v4 | 8 | 531 | 56 | 855 | 7360 | 46 | 58 | 112 | 31 | 21 | 0 | 166/137 |
| B02 | v5 | 8 | 353 | 56 | 655 | 6320 | 16 | 18 | 60 | 32 | 20 | 0 | 147/128 |
| B02 | v6.0 | 8 | 353 | 56 | 655 | 6320 | 16 | 18 | 60 | 32 | 20 | 0 | 147/128 |
| B02 | v6.1 | 8 | 353 | 56 | 655 | 6320 | 16 | 18 | 60 | 32 | 20 | 0 | 147/128 |
| B03 | v1 | 10 | 591 | 69 | 1087 | 9316 | 51 | 41 | 113 | 49 | 39 | 0 | 219/199 |
| B03 | v2 | 10 | 751 | 99 | 1388 | 10068 | 52 | 44 | 104 | 55 | 16 | 12 | 236/258 |
| B03 | v3 | 10 | 717 | 96 | 1373 | 10244 | 46 | 49 | 118 | 55 | 30 | 12 | 237/262 |
| B03 | v4 | 10 | 801 | 108 | 1493 | 10724 | 55 | 58 | 139 | 55 | 30 | 12 | 249/289 |
| B03 | v5 | 10 | 591 | 69 | 1087 | 9316 | 51 | 41 | 113 | 49 | 39 | 0 | 219/199 |
| B03 | v6.0 | 10 | 574 | 69 | 1062 | 9156 | 43 | 40 | 109 | 49 | 35 | 0 | 211/195 |
| B03 | v6.1 | 10 | 574 | 69 | 1062 | 9156 | 43 | 40 | 109 | 49 | 35 | 0 | 211/195 |
| B04 | v1 | 27 | 1960 | 228 | 3886 | 29342 | 151 | 111 | 437 | 134 | 112 | 0 | 737/709 |
| B04 | v2 | 27 | 3334 | 390 | 6671 | 42014 | 317 | 300 | 603 | 132 | 24 | 231 | 952/1194 |
| B04 | v3 | 27 | 3361 | 394 | 6730 | 42094 | 319 | 306 | 616 | 132 | 28 | 231 | 973/1193 |
| B04 | v4 | 27 | 3223 | 373 | 6575 | 41662 | 283 | 306 | 599 | 132 | 37 | 231 | 961/1129 |
| B04 | v5 | 27 | 2506 | 264 | 4829 | 33326 | 181 | 123 | 506 | 152 | 118 | 0 | 849/843 |
| B04 | v6.0 | 27 | 2497 | 264 | 4816 | 33262 | 176 | 123 | 504 | 152 | 116 | 0 | 845/841 |
| B04 | v6.1 | 27 | 2528 | 270 | 4857 | 33406 | 176 | 123 | 504 | 150 | 116 | 0 | 850/850 |
| B05 | v1 | 3 | 101 | 9 | 172 | 2046 | 0 | 0 | 0 | 12 | 0 | 0 | 27/25 |
| B05 | v2 | 3 | 240 | 18 | 406 | 2846 | 0 | 0 | 0 | 16 | 0 | 0 | 54/63 |
| B05 | v3 | 3 | 252 | 18 | 396 | 2766 | 0 | 0 | 0 | 10 | 0 | 0 | 47/54 |
| B05 | v4 | 3 | 252 | 18 | 396 | 2766 | 0 | 0 | 0 | 10 | 0 | 0 | 47/54 |
| B05 | v5 | 3 | 105 | 9 | 165 | 1998 | 0 | 0 | 0 | 10 | 0 | 0 | 23/20 |
| B05 | v6.0 | 3 | 105 | 9 | 165 | 1998 | 0 | 0 | 0 | 10 | 0 | 0 | 23/20 |
| B05 | v6.1 | 3 | 105 | 9 | 165 | 1998 | 0 | 0 | 0 | 10 | 0 | 0 | 23/20 |

The two critical transitions are visible in these totals. v6.0→v6.1 adds 82 IR instructions, 18 blocks and 432 .text bytes across the four B01 programs while removing five static call instructions. v5→v6.0 removes 17 IR instructions, 8 loads, one store, four pointer PHIs and 160 .text bytes across the ten B03 programs. The frozen B04 programs have byte-identical executables across v5, v6.0 and v6.1.

### 2.4 Per-program median execution time

The table below reports `median(T_v1), …, median(T_v6.1)` in microseconds for each timed program; the median is over the per-input 21-round medians. Full per-program geomean time, dispersion, IR/ASM counts and C-baseline columns are in [per_program_matrix.csv](benchmark_calibration/data/per_program_matrix.csv).

| Program | Branch | Suite | Inputs | v1 | v2 | v3 | v4 | v5 | v6.0 | v6.1 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ipo_callchain | B01 | micro | 3 | 939.0 | 828.0 | 828.0 | 828.0 | 939.0 | 939.0 | 939.0 |
| ipo_multiblock | B01 | micro | 3 | 3173.0 | 2473.0 | 2473.0 | 2473.0 | 3173.0 | 3173.0 | 3173.0 |
| ipo_specialization | B01 | micro | 3 | 6127.0 | 1883.0 | 1883.0 | 1883.0 | 6127.0 | 6127.0 | 2612.0 |
| call_chain_loop_example | B01 | standard | 1 | 3891.0 | 3081.0 | 3081.0 | 3081.0 | 3891.0 | 3891.0 | 3446.0 |
| multiblock_inline | B01 | standard | 1 | 3721.0 | 3128.0 | 3128.0 | 3128.0 | 3721.0 | 3721.0 | 3552.0 |
| recursive_effect | B01 | standard | 2 | 7263.5 | 4372.5 | 4372.5 | 4433.0 | 6255.5 | 6055.5 | 4423.5 |
| specialization_loop | B01 | standard | 1 | 3701.0 | 1398.0 | 1398.0 | 1398.0 | 3701.0 | 3701.0 | 1695.0 |
| scalar_counted | B02 | micro | 3 | 3950.0 | 3205.0 | 319.0 | 319.0 | 3950.0 | 3950.0 | 3950.0 |
| counted | B02 | standard | 2 | 5808.5 | 4518.5 | 312.0 | 312.0 | 5808.5 | 5808.5 | 5808.5 |
| dynamic_scalar | B02 | standard | 2 | 6180.0 | 6180.0 | 6180.0 | 6180.0 | 6180.0 | 6180.0 | 6180.0 |
| loop_address | B02 | standard | 1 | 2700.0 | 1116.0 | 1086.0 | 1086.0 | 2724.0 | 2724.0 | 2724.0 |
| loop_alias_perf | B02 | standard | 1 | 2486.0 | 2067.0 | 262.0 | 262.0 | 2486.0 | 2486.0 | 2486.0 |
| loop_fusion_perf | B02 | standard | 1 | 3994.0 | 2638.0 | 2638.0 | 2638.0 | 3994.0 | 3994.0 | 3994.0 |
| reverse | B02 | standard | 2 | 2275.0 | 2349.0 | 2248.5 | 2248.5 | 2275.0 | 2275.0 | 2275.0 |
| stride | B02 | standard | 2 | 2236.5 | 2254.0 | 2254.0 | 2254.0 | 2236.5 | 2236.5 | 2236.5 |
| sum | B02 | standard | 2 | 1958.5 | 2043.0 | 2043.0 | 1993.0 | 1958.5 | 1958.5 | 1958.5 |
| memory_alias | B03 | micro | 3 | 4355.0 | 5206.0 | 4143.0 | 4143.0 | 4355.0 | 4762.0 | 4762.0 |
| memory_dse | B03 | micro | 3 | 2722.0 | 5130.0 | 2170.0 | 2170.0 | 2722.0 | 2345.0 | 2345.0 |
| memory_forward | B03 | micro | 3 | 4804.0 | 6909.0 | 3825.0 | 3825.0 | 4804.0 | 3908.0 | 3908.0 |
| memory_join | B03 | micro | 3 | 3963.0 | 4744.0 | 4744.0 | 4744.0 | 3963.0 | 3963.0 | 3963.0 |
| allocation | B03 | standard | 1 | 3293.0 | 1859.0 | 1859.0 | 1859.0 | 3293.0 | 3172.0 | 3172.0 |
| distinct | B03 | standard | 2 | 2981.5 | 2711.5 | 1811.5 | 1864.5 | 2981.5 | 2981.5 | 2981.5 |
| join | B03 | standard | 2 | 8240.0 | 8593.5 | 8593.5 | 8593.5 | 8240.0 | 8240.0 | 8240.0 |
| overlap | B03 | standard | 2 | 4191.0 | 8460.5 | 5106.0 | 4479.0 | 4191.0 | 4191.0 | 4191.0 |
| raw | B03 | standard | 2 | 4504.5 | 6727.5 | 4098.5 | 3435.0 | 4504.5 | 3439.5 | 3439.5 |
| same | B03 | standard | 2 | 2511.5 | 2348.5 | 1598.0 | 1635.5 | 2511.5 | 2511.5 | 2511.5 |
| streams | B03 | standard | 2 | 7377.0 | 6903.5 | 6174.5 | 6176.5 | 7377.0 | 7377.0 | 7377.0 |
| symbolic_calls | B03 | standard | 2 | 7220.5 | — | 6753.0 | 6753.0 | 7220.5 | 6864.0 | 6864.0 |
| war | B03 | standard | 2 | 3612.5 | 4714.5 | 3017.5 | 2996.0 | 3612.5 | 3025.5 | 3025.5 |
| waw | B03 | standard | 2 | 6099.0 | 5432.5 | 3171.0 | 3171.0 | 6099.0 | 4418.5 | 4418.5 |
| loop_affine | B04 | micro | 3 | 2600.0 | 2909.0 | 2909.0 | 2600.0 | 2600.0 | 2600.0 | 2600.0 |
| loop_matrix | B04 | micro | 3 | 3436.0 | 3421.0 | 3421.0 | 3421.0 | 3435.0 | 3435.0 | 3435.0 |
| loop_offset | B04 | micro | 3 | 3606.0 | 4532.0 | 3381.0 | 3377.0 | 4536.0 | 4536.0 | 4536.0 |
| array_transform_vector | B04 | standard | 2 | 2438.0 | 2410.0 | 1642.0 | 1649.5 | 2438.0 | 2438.0 | 2438.0 |
| cube | B04 | standard | 2 | 1983.5 | 1991.0 | 1991.0 | 2029.0 | 1983.5 | 1983.5 | 1983.5 |
| dot_product | B04 | standard | 3 | 2935.0 | 2378.0 | 1683.0 | 1676.0 | 2935.0 | 2935.0 | 2935.0 |
| fixed_unroll | B04 | standard | 1 | 3447.0 | 1509.0 | 1173.0 | 1173.0 | 3447.0 | 2942.0 | 2942.0 |
| loop_blocking | B04 | standard | 1 | 2537.0 | 2125.0 | 2125.0 | 2125.0 | 2537.0 | 2439.0 | 2439.0 |
| loop_fusion | B04 | standard | 1 | 2582.0 | 2245.0 | 2245.0 | 2245.0 | 2582.0 | 2582.0 | 2582.0 |
| loop_vector | B04 | standard | 2 | 2223.0 | 2251.5 | 1696.5 | 1696.5 | 2223.0 | 2223.0 | 2223.0 |
| matrix_multiply_blocked | B04 | standard | 2 | 6534.0 | 1428.5 | 1428.5 | 1428.5 | 6821.0 | 6821.0 | 6821.0 |
| matrix_tiles-6 | B04 | standard | 3 | 6426.0 | 8414.0 | 8414.0 | 8414.0 | 6528.0 | 6528.0 | 6528.0 |
| matrix_tiles-7 | B04 | standard | 3 | 3417.0 | 5868.0 | 5868.0 | 5868.0 | 3554.0 | 3554.0 | 3554.0 |
| matrix_tiles-8 | B04 | standard | 3 | 6418.0 | 7033.0 | 7033.0 | 7033.0 | 6560.0 | 6560.0 | 6560.0 |
| matrix_update_blocked | B04 | standard | 2 | 4345.5 | 3587.0 | 3533.5 | 3539.0 | 4642.0 | 4642.0 | 4642.0 |
| mixed | B04 | standard | 1 | 3991.0 | 1731.0 | 1731.0 | 1731.0 | 2874.0 | 2874.0 | 2874.0 |
| nested_loop | B04 | standard | 2 | 4031.5 | 4021.0 | 4021.0 | 4029.0 | 3894.5 | 3894.5 | 3894.5 |
| offset | B04 | standard | 2 | 2239.5 | 2898.5 | 2116.0 | 2131.0 | 2844.5 | 2844.5 | 2844.5 |
| padded-15 | B04 | standard | 3 | 2591.0 | 2769.0 | 2769.0 | 3104.0 | 2629.0 | 2629.0 | 2629.0 |
| padded-16 | B04 | standard | 3 | 2472.0 | 2671.0 | 2671.0 | 2902.0 | 2464.0 | 2464.0 | 2464.0 |
| padded-17 | B04 | standard | 3 | 2615.0 | 2778.0 | 2778.0 | 3151.0 | 2557.0 | 2557.0 | 2557.0 |
| padded_reverse-15 | B04 | standard | 3 | 2512.0 | 2746.0 | 3001.0 | 3140.0 | 2653.0 | 2653.0 | 2653.0 |
| padded_reverse-16 | B04 | standard | 3 | 2621.0 | 3008.0 | 3008.0 | 3278.0 | 2591.0 | 2591.0 | 2591.0 |
| padded_reverse-17 | B04 | standard | 3 | 2558.0 | 2659.0 | 2659.0 | 3029.0 | 2538.0 | 2538.0 | 2538.0 |
| producer | B04 | standard | 2 | 4086.5 | 3404.0 | 2851.5 | 2851.5 | 4086.5 | 4086.5 | 4086.5 |
| records_stride_call | B04 | standard | 2 | 14061.5 | 12116.5 | 12116.5 | 12116.5 | 14061.5 | 12738.0 | 12024.0 |
| stencil_rect | B04 | standard | 3 | 11220.0 | 9270.0 | 9270.0 | 9270.0 | 11220.0 | 9487.0 | 9487.0 |
| tensor_triangular | B04 | standard | 2 | 5771.0 | 5159.5 | 5159.5 | 5159.5 | 5732.0 | 5509.5 | 5509.5 |
| transpose | B04 | standard | 2 | 7259.5 | 5916.5 | 5916.5 | 5916.5 | 7044.5 | 7044.5 | 7044.5 |
| update | B04 | standard | 2 | 2902.0 | 4509.5 | 2872.0 | 2333.5 | 2902.0 | 2902.0 | 2902.0 |
| scalar_arithmetic | B05 | micro | 3 | 3824.0 | 3821.0 | 3821.0 | 3821.0 | 3824.0 | 3824.0 | 3824.0 |
| scalar_power | B05 | micro | 3 | 10947.0 | 10390.0 | 1354.0 | 1354.0 | 1339.0 | 1339.0 | 1339.0 |
| power | B05 | standard | 2 | 13879.0 | 13607.0 | 1685.5 | 1685.5 | 1704.0 | 1704.0 | 1704.0 |
| sample | B05 | standard | 1 | 2913.0 | 2887.0 | 2887.0 | 2887.0 | 2913.0 | 2913.0 | 2913.0 |
| signed_arithmetic | B05 | standard | 2 | 9997.0 | 9936.0 | 9936.0 | 9936.0 | 9997.0 | 9997.0 | 9997.0 |

## 3. Per-program benchmark classification

The repository contains 144 unique SPL sources after content-hash deduplication: 108 benchmark programs and 36 extra validation/forensic fixtures. The canonical benchmark set is 95 standard programs (86 historic/example/regression programs contributing 76 timed inputs, plus 9 frozen B04 programs contributing 27 timed inputs) plus the 13 new mechanism microbenchmarks. All 108 are classified in Appendix A.1; the 36 extra correctness/forensic fixtures are classified in [program_classification.csv](benchmark_calibration/data/program_classification.csv).

The classification is structural and source-based: it records the optimization candidate patterns, CFG shape, memory access shape, call structure, loop shape, and exact input tuples. It does not assert that a historical compiler fired a pass; activation is measured separately from IR, assembly and timing.

### 3.1 B01: call-shape concentration

The timed B01 set has only five inputs across four programs: `specialization_loop`, `multiblock_inline`, `call_chain_loop_example` and two inputs of `recursive_effect`. Each is a targeted call-shape probe. In the fresh v6.0→v6.1 run, `specialization_loop` contributes 49.7% and `recursive_effect` 39.6% of the net log gain; the remaining two programs contribute 10.7%. The set has no large non-inlinable callee, no chain beyond the inliner depth, no recursive side-effect variant, and no cold/rare call path. It therefore measures whether a specific IPO transform fires, with little information about a hidden program whose hot path may have a different call distribution.

### 3.2 B03: memory-shape concentration

The B03 timed set has 19 declared inputs across ten programs. Its programs cover same-iteration load forwarding (`raw`), write-after-read (`war`), write-after-write/DSE (`waw`), branch/join forwarding (`join`), call-parameter forwarding and overlap (`same`, `distinct`, `overlap`), multiple streams (`streams`), scope allocation (`allocation`) and interprocedural effects (`symbolic_calls`). This is a useful mechanism matrix, but it is not a random sample of a hidden memory workload. In v5→v6.0, `raw`, `war`, and `waw` account for 97.6% of the net local log gain; all six inputs of those three programs change, while most of the other programs are byte-identical. Two timed `symbolic_calls` inputs fail under v2, so the common 17-input cross-version comparison drops that program entirely.

### 3.3 Other branches and input-scale issues

B02 has 13 inputs across eight scalar-loop programs. v2 is locally +15.0% faster than v1, while recorded OJ is 1.8582 versus 1.8701 (−0.64%, inside the OJ 1% tie band). B04's legacy 34-input proxy reverses the historical v1/v4 order and is therefore rejected; only the frozen 27-input, 8:4:3 anchor is retained. B05 has five inputs across three programs, all with stable or unchanged binaries between v6.0 and v6.1, while the reported OJ B05 change is −1.11%. The per-program source classification and exact stdin tuples show which loop trip counts and input sizes are actually represented.

Input-count weighting is a second representativeness problem. The standard suite has 5 B01 inputs, 13 B02, 17 common B03, 27 frozen B04 and 5 B05. Averaging inputs equally lets B04 (27) and B03 (17) dominate a five-branch total even though the course specifies five equal hidden benchmarks, each worth 10 points. The previous v5 weights (0.20/0.15/0.20/0.35/0.10) were local heuristics rather than course weights; the official rule is 20% per benchmark.

## 4. Local–OJ correlation

The correlation table uses only scores actually recorded in repository evidence. Missing cells are intentionally blank. Correlation estimates with two or three versions are descriptive and have wide uncertainty; they are not significance tests. Relative error compares `local_v/local_ref` with `OJ_v/OJ_ref`, using v1 as reference except for B04 (v4 reference).

| Branch | Metric | OJ n | Spearman ρ | Exact pair agreement | 1% tie-adjusted agreement | Relative MAPE vs reference | Absolute C-baseline MAPE |
| --- | --- | --- | --- | --- | --- | --- | --- |
| B01 | original | 3 | 0.500 | 2/3 | 1.000 (2/2) | 45.0% | 15.7% |
| B01 | representative | 3 | 0.500 | 2/3 | 1.000 (2/2) | 44.4% | 17.9% |
| B01 | recalibrated | 3 | 0.500 | 2/3 | 1.000 (2/2) | 44.2% | 19.3% |
| B02 | original | 2 | -1.000 | 0/1 | — (1 ties) | 15.8% | 35.9% |
| B02 | representative | 2 | -1.000 | 0/1 | — (1 ties) | 29.4% | 31.3% |
| B02 | recalibrated | 2 | -1.000 | 0/1 | — (1 ties) | 29.1% | 32.2% |
| B03 | original | 5 | -0.051 | 5/10 | 0.667 (4/6) | 14.8% | 12.6% |
| B03 | representative | 5 | 0.667 | 7/10 | 1.000 (6/6) | 8.8% | 8.3% |
| B03 | recalibrated | 5 | 0.667 | 7/10 | 1.000 (4/4) | 8.8% | 8.6% |
| B04 | frozen v1–v4 | 4 | 0.400 | 4/6 | 1.000 (3/3) | 4.8% | 2.4% |
| B04 | frozen v0–v4 | 5 | 0.700 | 8/10 | 1.000 (7/7) | 7.0% | 4.0% |
| B05 | original | 2 | -1.000 | 0/1 | — (1 ties) | 1.4% | 36.4% |
| B05 | representative | 2 | -1.000 | 0/1 | — (1 ties) | 1.4% | 33.9% |
| B05 | recalibrated | 2 | -1.000 | 0/1 | — (1 ties) | 1.3% | 34.3% |

Measured facts from this table: B04's frozen anchor has Spearman 0.40 for requested v1–v4 and 0.70 when v0 is added, but 1.00 tie-adjusted pair agreement in both cases; absolute errors are within 3.6% for v1–v4, and the extra v0 reference is the 10.4% outlier. B03's original equal-input proxy has −0.05 Spearman and 0.67 tie-adjusted agreement; replacing synthetic memory probes with the representative combined set raises Spearman to 0.67 and tie-adjusted agreement to 1.00. B01 has 0.50 exact Spearman but 1.00 tie-adjusted agreement because v2 and v4 differ by less than 1% locally and are within the OJ tie band. B05's recorded v1/v2 OJ scores are 2.0909 and 2.0876 (a 0.16% OJ decline inside the tie band), while local v2/v1 is +1.3%. B02 and B05 each have only one non-baseline OJ observation; their negative two-point correlations are not evidence of a usable predictive law.

Recorded OJ coverage is 17 of 36 covered branch/version slots (the 35 requested v1–v6.1 cells plus v0 B04). Missing requested cells are B01: v3, v5, v6.0, v6.1; B02: v3, v4, v5, v6.0, v6.1; B03: v6.0, v6.1; B04: v5, v6.0, v6.1; B05: v3, v4, v5, v6.0, v6.1. The v6.1 user-reported changes are recorded under the explicit interpretation that they compare with the prior official v5 score, because the retained reports say v6.0 was a local candidate and was not submitted. No absolute v6.0/v6.1 OJ speedup is inferred.

### 4.1 v6.1 reported changes against local proxies

| Branch | Local metric | Local v6.1 vs v5 | Local v6.1 vs v6.0 | Reported OJ v6.1 vs v5 | Reported comparison |
| --- | --- | --- | --- | --- | --- |
| B01 | original | +38.697% | +36.913% | +0.0065% | v6.1 OJ result versus prior official v5 score |
| B01 | recalibrated | +37.713% | +36.659% | +0.0065% | v6.1 OJ result versus prior official v5 score |
| B02 | original | +0.000% | +0.000% | — | Not reported |
| B02 | recalibrated | +0.000% | +0.000% | — | Not reported |
| B03 | original | +9.652% | +0.000% | +0.0270% | v6.1 OJ result (carrying v6.0 M3L) versus prior official v5 score |
| B03 | recalibrated | +1.033% | +0.000% | +0.0270% | v6.1 OJ result (carrying v6.0 M3L) versus prior official v5 score |
| B04 | original | +0.000% | +0.000% | — | Reported as largely consistent with local results |
| B04 | recalibrated | +0.000% | +0.000% | — | Reported as largely consistent with local results |
| B05 | original | +0.000% | +0.000% | -1.1100% | v6.1 OJ result versus prior official v5 score |
| B05 | recalibrated | +0.000% | +0.000% | -1.1100% | v6.1 OJ result versus prior official v5 score |

The B01 IPO local change is +36.9% for v6.1/v6.0, matching the reported 35–39% local observation, while the reported OJ improvement is only +0.0065%. The B03 M3L local change is +9.65% in this rerun (+7.75–7.80% in the earlier retained runs), while the reported OJ change is +0.027%. B04 is stable at the frozen anchor locally and consistent with OJ; B05 is exactly unchanged locally while reported OJ is −1.11%.

### 4.2 Per-program contribution and the two observed failures

The contribution table reports each input's share of the net log-geometric-mean gain. A positive input contribution is `weight * log(T_base/T_new)`; shares approach 100% when a small group of programs dominates.

| Transition | B01 | B02 | B03 | B04 frozen | B05 |
| --- | --- | --- | --- | --- | --- |
| v1 → v2 | 1.606 | 1.150 | 0.933 | 0.901 | 1.013 |
| v2 → v3 | 1.000 | 1.784 | 1.390 | 0.992 | 2.306 |
| v3 → v4 | 0.996 | 1.004 | 1.038 | 0.946 | 1.000 |
| v4 → v5 | 0.663 | 0.485 | 0.743 | 1.172 | 0.991 |
| v5 → v6.0 | 1.013 | 1.000 | 1.097 | 1.000 | 1.000 |
| v6.0 → v6.1 | 1.369 | 1.000 | 1.000 | 1.000 | 1.000 |

| Transition | Program | Input | Input speedup | Log contribution | Share of net gain |
| --- | --- | --- | --- | --- | --- |
| B01 v6.0→v6.1 | specialization_loop | 006 | 2.183 | 0.15618 | 49.7% |
| B01 v6.0→v6.1 | multiblock_inline | 007 | 1.048 | 0.00930 | 3.0% |
| B01 v6.0→v6.1 | call_chain_loop_example | 123 | 1.129 | 0.02429 | 7.7% |
| B01 v6.0→v6.1 | recursive_effect | 134 | 1.355 | 0.06069 | 19.3% |
| B01 v6.0→v6.1 | recursive_effect | 135 | 1.375 | 0.06372 | 20.3% |
| B03 v5→v6.0 | raw | 028 | 1.228 | 0.01210 | 13.1% |
| B03 v5→v6.0 | raw | 029 | 1.385 | 0.01914 | 20.8% |
| B03 v5→v6.0 | war | 030 | 1.201 | 0.01077 | 11.7% |
| B03 v5→v6.0 | war | 031 | 1.186 | 0.01001 | 10.9% |
| B03 v5→v6.0 | waw | 032 | 1.381 | 0.01899 | 20.6% |
| B03 v5→v6.0 | waw | 033 | 1.379 | 0.01892 | 20.5% |
| B03 v5→v6.0 | allocation | 048 | 1.038 | 0.00220 | 2.4% |

**Measured fact — B01.** Of the 36.9% v6.0→v6.1 local aggregate gain, 49.7% of the net log gain comes from `specialization_loop` and 39.6% from the two `recursive_effect` inputs. These two programs account for 89.3%; `call_chain_loop_example` and `multiblock_inline` supply the remaining 10.7%. The B01 result is therefore a direct consequence of the four deliberately inlinable call shapes in the proxy.

**Measured fact — B03.** Of the 9.65% v5→v6.0 local aggregate gain, `raw`, `war` and `waw` account for 97.6% of the net log gain. Their inputs are the ones where M2 exact store-to-load forwarding removes a redundant i32 load and M3L removes a dead overwritten store. `allocation` contributes 2.4%; the remaining five programs in the common set contribute zero in this run. The two `symbolic_calls` inputs are not in the common comparison because v2 outputs are wrong.

**Working explanation (hypothesis).** The hidden benchmarks are single programs with ten inputs, where only the final input is timed. Their hot paths need not contain the exact small inlinable leaves, constant arguments, recursive wrappers, or exact repeated i32 store/load shapes selected by the local probes. Even when one of those shapes occurs, its dynamic cost can be small relative to arithmetic, memory latency, startup, or code-size effects. The B05 local binaries are byte-identical between v6.0 and v6.1 while OJ reports −1.11%, so a hidden call/loop shape or roughly 1% OJ measurement noise is required to explain that difference; the local benchmark alone cannot distinguish them.

A second measured clue is B02: v1 and v4 historical OJ scores are similar in the reports, while v2 is locally 15.0% faster than v1 and OJ v2 is slightly lower than v1 (1.8582 versus 1.8701, both within the 1% tie rule). This shows that a local proxy can move substantially while the hidden program remains inside the OJ tie band. It also means the flat local B05 result is more plausible than treating a small OJ movement as a deterministic compiler effect.

## 5. Identified benchmark representativeness problems

| Area | Measured representativeness problem | Calibration implication |
| --- | --- | --- |
| B01 | Only five timed inputs across four call-focused programs. All are designed to expose an inliner/specializer path; there is no non-inlinable large callee, deep chain, side-effecting recursion, or cold call. 89.3% of the v6.0→v6.1 local gain comes from two programs. | Use B01 as mechanism evidence only; add balanced non-inlinable and deep-call controls, and do not tune their weights against one OJ report. |
| B03 | Nineteen selected inputs across ten programs are dominated by targeted raw/war/waw, join and alias probes. `raw`+`war`+`waw` contribute 97.6% of the M3L local gain; v2 fails both timed symbolic_calls inputs; the original common-set rank correlation is −0.05. | Separate micro mechanism probes from representative combined programs; use equal program weights and exclude failed versions from common comparisons. |
| B04 | The legacy 34-input proxy reverses v1/v4 (1.516 vs 2.135 locally while OJ is 1.8022 vs 1.5601). The frozen 27-input 8:4:3 anchor reproduces v1–v4 absolute OJ within 3.6%. | Keep the frozen anchor fixed; do not mix in synthetic microbenchmarks or the legacy suite for B04 ranking. |
| B02 | The 13-input set mixes scalar-loop mechanisms with very different weights. Local v2 is +15.0% over v1; recorded OJ v2 is −0.64% (inside tie). Only two actual OJ versions are recorded. | Represent scalar patterns with equal program weights, and collect more historical OJ observations before fitting a scale. |
| B05 | Five inputs across three programs emphasize constant exponentiation and signed arithmetic. v6.0/v6.1 outputs are identical in the local suite; reported OJ regresses 1.11%. | Keep the local result stable, treat small OJ deltas as unresolved, and add hidden-like call/loop composition controls. |
| Global | Input-count weighting differs from the official equal five-benchmark scoring; there are many more B04 and B03 inputs than B01/B05 inputs. Missing OJ cells are common, so global scale fitting has high variance. | Use 20% branch weights, equal program weights within each representative branch, and report missing cells explicitly. |

## 6. Recalibrated three-layer benchmark

The recalibrated suite keeps all existing benchmarks and adds one mechanism microbenchmark per optimization shape. It uses three layers and no fitted per-program OJ weights.

### 6.1 Layer 1 — mechanism microbenchmarks

| Microbenchmark | Branch | Inputs | Mechanism | Weighting |
| --- | --- | --- | --- | --- |
| ipo_callchain | B01 | 3 | bounded-call-chain-inlining | 3 sizes; equal program weight |
| ipo_multiblock | B01 | 3 | multi-block-leaf-inlining | 3 sizes; equal program weight |
| ipo_specialization | B01 | 3 | constant-argument-specialization | 3 sizes; equal program weight |
| scalar_counted | B02 | 3 | counted-reduction-folding | 3 sizes; equal program weight |
| memory_alias | B03 | 3 | dynamic-alias-conservatism | 3 sizes; equal program weight |
| memory_dse | B03 | 3 | local-dead-store-elimination | 3 sizes; equal program weight |
| memory_forward | B03 | 3 | same-iteration-store-forwarding | 3 sizes; equal program weight |
| memory_join | B03 | 3 | cross-block-load-forwarding | 3 sizes; equal program weight |
| loop_affine | B04 | 3 | affine-pointer-induction | 3 sizes; equal program weight |
| loop_matrix | B04 | 3 | small-matrix-kernel | 3 sizes; equal program weight |
| loop_offset | B04 | 3 | two-offset-loop-versioning | 3 sizes; equal program weight |
| scalar_arithmetic | B05 | 3 | division-modulo-arithmetic | 3 sizes; equal program weight |
| scalar_power | B05 | 3 | constant-exponent-expansion | 3 sizes; equal program weight |

These 13 programs provide 39 timed inputs. They are deliberately small and separable: a mechanism that does not fire has a clear baseline, and a regression in a mechanism can be localized from IR and assembly before looking at an aggregate. Their branch assignment is equal-program within each branch; no microbenchmark is used for the B04 absolute score.

### 6.2 Layer 2 — representative combined-behavior programs

| Branch | Representative programs | Inputs | Within-branch weights |
| --- | --- | --- | --- |
| B01 | call_chain_loop_example, multiblock_inline, recursive_effect, specialization_loop | 5 | equal program; equal input within program |
| B02 | counted, dynamic_scalar, loop_address, loop_fusion_perf, reverse, stride | 10 | equal program; equal input within program |
| B03 | allocation, join, overlap, same, streams | 9 | equal program; equal input within program |
| B04 | matrix_tiles-6, matrix_tiles-7, matrix_tiles-8, padded-15, padded-16, padded-17, padded_reverse-15, padded_reverse-16, padded_reverse-17 | 27 | frozen 8:4:3 family weights |
| B05 | power, sample, signed_arithmetic | 5 | equal program; equal input within program |

B04 is deliberately left at the already-frozen 27-input anchor. For B01/B02/B03/B05, program-level equal weighting prevents a program with many duplicated inputs from dominating a branch. The selection was structural, not fitted to the small set of available OJ values.

### 6.3 Layer 3 — OJ-calibrated aggregate

The official course rule gives each of the five hidden benchmarks equal maximum weight (10 points each), so the aggregate uses 20% per branch. Within each branch: representative weight is 95% and micro weight is 5%, with a geometric combination. B04 uses 100% frozen representative anchor and 0% micro weight. The 5% cap is a prior, not an optimized weight: the sensitivity table in Section 8 shows that 10% or more of the synthetic B03 micro layer reverses its historical ordering, while 5% preserves it.

This is an **ordering-calibrated** aggregate. A regularized global log-scale exponent (`γ`) was also analyzed as a way to predict absolute OJ magnitudes, but leave-one-version-out errors remain large (about 12–14 percentage points) and the sparse B01/B02/B05 series cannot identify branch-specific scales. We therefore retain the raw local speedup, the OJ-anchored relative index, and the validated B04 absolute anchor, and we label exploratory scale predictions as such in the data files.

### 6.4 Conservative regularization and proposed changes

1. Keep 20% equal branch weights from the course rule.  
2. Keep the frozen B04 27-input 8:4:3 anchor unchanged; it has the only validated absolute scale.  
3. Use equal program weights in the representative layer and equal input weights within a program.  
4. Cap isolated microbenchmarks at 5% of the non-B04 branch score; use them first as mechanism diagnostics and regression gates.  
5. Do not fit branch-specific local-to-OJ multipliers from the current 2–5 observations. Collect additional independent OJ versions before estimating them.  
6. Add future B01 controls that cover large non-inlinable callees, chains longer than depth two, side-effecting recursion and cold calls; retain equal program weights rather than selecting weights to match the single v6.1 OJ change.

## 7. Original versus recalibrated results

The original aggregate here is the v6 convention: equal input weight inside B01/B02/B03/B05, the frozen B04 anchor, and equal 20% branch weights. The legacy v5 aggregate uses the old 0.20/0.15/0.20/0.35/0.10 weights and the legacy 34-input B04 proxy; it is shown only to make the weighting change explicit. The recalibrated aggregate uses 20% branches, 95% representative / 5% micro for non-B04, and the frozen B04 anchor.

| Version | Original v6 aggregate (vs C) | Legacy v5 weighted aggregate (vs C) | Recalibrated aggregate (vs C) |
| --- | --- | --- | --- |
| v0 | 1.1349 | 1.1041 | 1.1510 |
| v1 | 1.3345 | 1.3287 | 1.3949 |
| v2 | 1.4610 | 1.5544 | 1.5806 |
| v3 | 2.0672 | 2.0870 | 2.1066 |
| v4 | 2.0598 | 2.1183 | 2.0956 |
| v5 | 1.5936 | 1.4581 | 1.6167 |
| v6.0 | 1.6274 | 1.5029 | 1.6225 |
| v6.1 | 1.7330 | 1.6022 | 1.7271 |

| Branch | Version | Original local speedup C | Recalibrated local speedup C | Recalibrated relative index vs v1 |
| --- | --- | --- | --- | --- |
| B01 | v0 | 0.8779 | 0.8738 | 0.6795 |
| B01 | v1 | 1.1902 | 1.2860 | 1.0000 |
| B01 | v2 | 1.9116 | 2.0529 | 1.5963 |
| B01 | v3 | 1.9116 | 2.0529 | 1.5963 |
| B01 | v4 | 1.9031 | 2.0474 | 1.5921 |
| B01 | v5 | 1.2609 | 1.3308 | 1.0349 |
| B01 | v6.0 | 1.2774 | 1.3411 | 1.0429 |
| B01 | v6.1 | 1.7489 | 1.8327 | 1.4252 |
| B02 | v0 | 1.0933 | 1.0923 | 0.9863 |
| B02 | v1 | 1.1117 | 1.1075 | 1.0000 |
| B02 | v2 | 1.2787 | 1.4203 | 1.2824 |
| B02 | v3 | 2.2813 | 2.4533 | 2.2151 |
| B02 | v4 | 2.2899 | 2.4533 | 2.2151 |
| B02 | v5 | 1.1109 | 1.1060 | 0.9986 |
| B02 | v6.0 | 1.1109 | 1.1060 | 0.9986 |
| B02 | v6.1 | 1.1109 | 1.1060 | 0.9986 |
| B03 | v0 | 1.2275 | 1.2813 | 0.8458 |
| B03 | v1 | 1.3512 | 1.5148 | 1.0000 |
| B03 | v2 | 1.2608 | 1.5163 | 1.0010 |
| B03 | v3 | 1.7521 | 1.8284 | 1.2070 |
| B03 | v4 | 1.8193 | 1.8866 | 1.2454 |
| B03 | v5 | 1.3512 | 1.5148 | 1.0000 |
| B03 | v6.0 | 1.4816 | 1.5305 | 1.0103 |
| B03 | v6.1 | 1.4816 | 1.5305 | 1.0103 |
| B04 | v0 | 1.2109 | 1.2109 | 0.6749 |
| B04 | v1 | 1.7941 | 1.7941 | 1.0000 |
| B04 | v2 | 1.6162 | 1.6162 | 0.9008 |
| B04 | v3 | 1.6036 | 1.6036 | 0.8938 |
| B04 | v4 | 1.5178 | 1.5178 | 0.8460 |
| B04 | v5 | 1.7781 | 1.7781 | 0.9911 |
| B04 | v6.0 | 1.7781 | 1.7781 | 0.9911 |
| B04 | v6.1 | 1.7781 | 1.7781 | 0.9911 |
| B05 | v0 | 1.3196 | 1.3643 | 1.0000 |
| B05 | v1 | 1.3196 | 1.3643 | 1.0000 |
| B05 | v2 | 1.3362 | 1.3805 | 1.0119 |
| B05 | v3 | 3.0810 | 2.8096 | 2.0593 |
| B05 | v4 | 3.0810 | 2.8096 | 2.0593 |
| B05 | v5 | 3.0537 | 2.7854 | 2.0416 |
| B05 | v6.0 | 3.0537 | 2.7854 | 2.0416 |
| B05 | v6.1 | 3.0537 | 2.7854 | 2.0416 |

The recalibrated suite changes the B03 conclusion materially: the original v5→v6.0 local gain of +9.65% becomes +1.03% at the combined representative/micro score (the fresh representative layer is +0.75% over v5 and the micro layer is +6.53%). The reported OJ change is +0.027%, so the recalibrated proxy is much closer in sign and magnitude, while the original gain was driven by raw/war/waw. B04 remains unchanged at the frozen anchor. B01 remains overconfident in magnitude (+36.66% locally for v6.1/v6.0 versus +0.0065% OJ), which is reported rather than hidden by a weight fit. B05 remains locally unchanged and cannot explain the reported −1.11% OJ change.

## 8. Cross-validation results

Leave-one-version-out (LOVO) validation held out all recorded OJ observations for one non-baseline version at a time, fitted one regularized global damping exponent (`ridge = 0.25`, shrunk toward 1) on the remaining versions, and predicted the held-out relative change against v1. Each branch received equal total weight in the fit. Only one global parameter was learned; no per-program weights or per-branch multipliers were learned from the small historical sample.

| Metric | Held-out predictions | LOVO MAE | LOVO bias | Max abs error | LOVO RMSE |
| --- | --- | --- | --- | --- | --- |
| original | 12 | 12.74 pp | 11.48 pp | 33.32 pp | 16.97 pp |
| representative | 12 | 13.71 pp | 13.12 pp | 34.55 pp | 18.14 pp |
| recalibrated | 12 | 13.71 pp | 12.97 pp | 34.62 pp | 18.12 pp |

| Micro weight | Global γ | LOVO MAE | LOVO bias | ρ B01 | ρ B02 | ρ B03 | ρ B04 (v0–v4) | ρ B05 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 0.00 | 0.604 | 13.71 pp | 13.12 pp | 0.50 | -1.00 | 0.67 | 0.70 | -1.00 |
| 0.05 | 0.606 | 13.71 pp | 12.97 pp | 0.50 | -1.00 | 0.67 | 0.70 | -1.00 |
| 0.10 | 0.609 | 13.70 pp | 12.83 pp | 0.50 | -1.00 | -0.05 | 0.70 | -1.00 |
| 0.20 | 0.613 | 13.66 pp | 12.53 pp | 0.50 | -1.00 | -0.05 | 0.70 | -1.00 |
| 0.50 | 0.622 | 13.49 pp | 11.57 pp | 0.50 | -1.00 | -0.05 | 0.70 | -1.00 |

The 12 held-out predictions include the extra v0 B04 reference; the remaining 11 are the available requested-version cells. Cross-validation exposes the limit of the available history: LOVO scale error remains about 12–14 percentage points regardless of the weighting candidate. The direct ordering checks are more informative: B03's representative/recalibrated score raises Spearman ρ from −0.05 to 0.67 and tie-adjusted agreement from 0.67 to 1.00; B04's frozen anchor stays at ρ 0.40 for v1–v4 (0.70 with v0), with 1.00 tie-adjusted agreement and absolute errors ≤3.6% for v1–v4; B01 stays at ρ 0.50 (1.00 tie-adjusted). B02 and B05 have only two recorded versions, so LOVO cannot establish a reliable correlation.

For B04, the retained repository evidence independently includes leave-one-program-out checks on the frozen proxy: R1/R4 relative speedup ranges remain approximately 1.16–1.19 across omitted programs and the absolute C-baseline match remains within 4.1% for v1–v4. The fresh uniform run reproduces the same conclusion (absolute errors ≤3.6% for v1–v4).

## 9. Recommended benchmark suite for future v6.x development

Use the following order for every compiler change; this keeps mechanism diagnosis, representative behavior and OJ calibration separate.

1. **Mechanism micro layer (diagnostic gate).** Run the 13 microbenchmarks at their three sizes. Require exact output and the LLVM verifier; flag any mechanism whose large-size median regresses more than 5% relative to the previous version. Do not promote a mechanism solely because its microbenchmark improves.  
2. **Representative layer (primary within-branch ranking).** Use equal program weights over the combined-behavior programs, the frozen B04 27-input 8:4:3 anchor, and exact C `-O0` comparison in the same timing session. Check that non-affected branches remain within noise before interpreting small differences.  
3. **OJ-aligned aggregate (submission decision).** Use 20% per branch, 95% representative / 5% micro for B01/B02/B03/B05, and 100% frozen anchor for B04. Report the original local score, recalibrated score, C-baseline speedup and dispersion side by side. Keep missing OJ cells missing.  
4. **Calibration data discipline.** Do not fit per-program weights or branch-specific absolute multipliers from the 2–5 current OJ points. Collect new independent OJ submissions and only then re-estimate a shrinkage model. Use leave-one-version-out and leave-one-program-out before accepting any new weight.  
5. **Required negative controls.** Add B01 programs with a large non-inlinable callee, a chain deeper than the inliner limit, a side-effecting recursive function and a cold call path. Add B03 programs with control-flow merges, unknown aliases, partial overlap and read-only calls. Do not tune their weights to the single v6.1 observation.  
6. **Measurement hygiene.** Pin one CPU, interleave all versions plus the independent C baseline, warm up once, use at least 21 rounds, retain all raw rounds, and run the timing session while no other calibration job is active.

The executable specification is [recommended_suite.json](benchmark_calibration/data/recommended_suite.json). The recalibrated suite is intentionally conservative: it changes test aggregation and selection only, and leaves every historical archive and existing test intact.

## Reproduction and retained artifacts

From the repository root, in this order:

```bash
python3 -B benchmark_calibration/scripts/freeze_versions.py
python3 -B benchmark_calibration/scripts/run_benchmark.py --stage build
python3 -B benchmark_calibration/scripts/run_benchmark.py --stage verify
python3 -B benchmark_calibration/scripts/time_with_c_baseline.py
python3 -B benchmark_calibration/scripts/analyze_calibration.py
python3 -B benchmark_calibration/scripts/classify_benchmarks.py
python3 -B benchmark_calibration/scripts/generate_report.py
python3 -B benchmark_calibration/scripts/validate_outputs.py
```

The first preliminary timing sessions ran while other commands shared the host and showed roughly doubled CPU times and high dispersion. They are preserved with `_contended` names for audit and are excluded from every calculation in this report. The clean session is `raw_timing_with_c.csv.gz`; it has exact 21 observations for every valid version/input, one C baseline per input, and no concurrent calibration workload.

| Evidence | Path | Contents |
| --- | --- | --- |
| Version identities | [version_identity_table.json](benchmark_calibration/data/version_identity_table.json) | Archive hashes, git/source anchors, package-member differences. |
| Package members | [version_members.csv](benchmark_calibration/data/version_members.csv) | SHA-256 of every archive member. |
| Environment | [environment.json](benchmark_calibration/data/environment.json) | Toolchain, CPU, flags, timing method. |
| Verification | [verification.csv.gz](benchmark_calibration/data/verification.csv.gz) | All compile/output checks, including known historical failures. |
| Raw clean timing | [raw_timing_with_c.csv.gz](benchmark_calibration/data/raw_timing_with_c.csv.gz) | 26,796 interleaved observations, including C -O0. |
| Recorded OJ cells | [known_oj_scores.json](benchmark_calibration/data/known_oj_scores.json) | Actual OJ speedups, source paths, and user-reported v6.1 changes; missing cells remain absent. |
| Per-input timing | [per_input_timing_with_c.csv](benchmark_calibration/data/per_input_timing_with_c.csv) | Medians, quartiles, min/max, CV and wall time. |
| Per-program matrix | [per_program_matrix.csv](benchmark_calibration/data/per_program_matrix.csv) | Per-program medians, geomeans, dispersion, IR/ASM counts. |
| Static branch matrix | [static_branch_matrix.csv](benchmark_calibration/data/static_branch_matrix.csv) | Branch/version code-shape totals. |
| Program classification | [program_classification.csv](benchmark_calibration/data/program_classification.csv) | All 144 unique SPL sources, including 36 validation fixtures. |
| Correlation statistics | [correlation_stats.csv](benchmark_calibration/data/correlation_stats.csv) | Spearman, pairwise agreement and errors for all branches. |
| Contribution analysis | [per_program_contributions.csv](benchmark_calibration/data/per_program_contributions.csv) | Per-input contribution for every transition. |
| Recalibrated results | [recalibrated_results.csv](benchmark_calibration/data/recalibrated_results.csv) | Original and recalibrated branch/aggregate results. |
| Cross-validation | [cross_validation_summary.csv](benchmark_calibration/data/cross_validation_summary.csv) | LOVO magnitude validation and sensitivity. |
| Recommended suite | [recommended_suite.json](benchmark_calibration/data/recommended_suite.json) | Machine-readable layers, weights and development gates. |
| Preliminary contended runs | [raw_timing_contended_versions_only.csv.gz](benchmark_calibration/data/raw_timing_contended_versions_only.csv.gz) and [raw_timing_contended_with_c.csv.gz](benchmark_calibration/data/raw_timing_contended_with_c.csv.gz) | Preserved but excluded due concurrent host load. |

## Appendix A. Complete per-program classification

A.1 lists the 108 canonical benchmark programs (95 standard, including the 9 frozen B04 programs, plus 13 new microbenchmarks). The exact input tuples are shown in full in the CSV; the report gives up to three tuples per program for readability. The input tuples are positional integers; the `Scale` column is their largest absolute value. The CFG and loop columns identify what controls trip count (for example `rounds`/`n` in the standard generators and the first integer in each new microbenchmark).

| Program | Branch | Role | Unique inputs | Input tuples (sample) | Scale | Optimization patterns | CFG | Memory | Calls | Loops |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ipo_callchain | B01 | timed proxy benchmark | 3 | 200000; 800000; 2000000 | 2000000 | bounded-call-chain-inlining | single loop; 3 helper function(s) | no user arrays/structs | 3 helper(s); call(s) inside loop; multiple direct callees | 1 while loop(s); max depth 1 |
| ipo_multiblock | B01 | timed proxy benchmark | 3 | 300000; 1000000; 2500000 | 2500000 | multi-block-leaf-inlining | single loop; branch/merge; 1 helper function(s); multi-block/helper returns | no user arrays/structs | 1 helper(s); call(s) inside loop | 1 while loop(s); max depth 1 |
| ipo_specialization | B01 | timed proxy benchmark | 3 | 1000000; 4000000; 9000000 | 9000000 | constant-argument-specialization | single loop; branch/merge; 1 helper function(s); multi-block/helper returns | no user arrays/structs | 1 helper(s); call(s) inside loop | 1 while loop(s); max depth 1 |
| multiblock_inline | B01 | timed proxy benchmark | 2 | 4000000; 3 | 4000000 | IPO: multi-block inline; branching callee; direct call in loop | single loop; branch/merge; 2 helper function(s); multi-block/helper returns | no user arrays/structs | 2 helper(s); call(s) inside loop; multiple direct callees | 1 while loop(s); max depth 1 |
| recursive_effect | B01 | timed proxy benchmark | 3 | 240000 -9; 590000 47; 0 7 | 590000 | IPO: recursive-call handling; IPO: constant-argument specialization; cross-call memory effects | single loop; branch/merge; 3 helper function(s); multi-block/helper returns; recursive cycle | 1 array declaration(s); constant index; array load+store | 3 helper(s); recursive call; call(s) inside loop; multiple direct callees | 1 while loop(s); max depth 1 |
| specialization_loop | B01 | timed proxy benchmark | 2 | 4000000; 5000000 | 5000000 | IPO: single-block inline; IPO: constant-argument specialization; direct call in loop | single loop; branch/merge; 1 helper function(s); multi-block/helper returns | no user arrays/structs | 1 helper(s); call(s) inside loop | 1 while loop(s); max depth 1 |
| counted | B02 | timed proxy benchmark | 3 | 12000000 11; 12000000 -2147483648; 0 -9 | 2147483648 | loop: counted reduction; scalar recurrence folding | single loop | no user arrays/structs | no user calls | 1 while loop(s); max depth 1; uniform trip count |
| dynamic_scalar | B02 | timed proxy benchmark | 4 | 4500000 97; 5300001 -2147483648; 0 4; ... (4 total) | 2147483648 | mixed branch loop; scalar strength reduction | single loop; branch/merge | no user arrays/structs | no user calls | 1 while loop(s); max depth 1 |
| loop_address | B02 | timed proxy benchmark | 2 | 600000 11; 4 10 | 600000 | affine/pointer induction; strided access | nested loops; 2 helper function(s); multi-block/helper returns | 1 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | 2 helper(s); call(s) inside loop; multiple direct callees | 8 while loop(s); max depth 2 |
| loop_alias_perf | B02 | timed proxy benchmark | 2 | 6000000; 100000000 | 100000000 | affine/pointer induction; alias-sensitive loop | single loop | 1 array declaration(s); constant index; array load+store | no user calls | 1 while loop(s); max depth 1 |
| loop_fusion_perf | B02 | timed proxy benchmark | 2 | 5000000; 1000000 | 5000000 | loop: fusion candidate | sequential loops | no user arrays/structs | no user calls | 2 while loop(s); max depth 1 |
| reverse | B02 | timed proxy benchmark | 2 | 1200 4093; 60000 63 | 60000 | affine/pointer induction; reverse index | nested loops | 5 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; reverse index; array load+store | no user calls | 3 while loop(s); max depth 2 |
| scalar_counted | B02 | timed proxy benchmark | 3 | 3000000 11; 8000000 11; 15000000 11 | 15000000 | counted-reduction-folding | single loop | no user arrays/structs | no user calls | 1 while loop(s); max depth 1 |
| stride | B02 | timed proxy benchmark | 2 | 1200 4093; 60000 63 | 60000 | affine/pointer induction; strided access | nested loops | 5 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; strided/multiplied index; array load+store | no user calls | 3 while loop(s); max depth 2 |
| sum | B02 | timed proxy benchmark | 13 | 1200 4093; 60000 63; 1 0; ... (13 total) | 60000 | affine/pointer induction; reduction | nested loops | 5 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 3 while loop(s); max depth 2 |
| affine_bounds_example | B03 | example/regression | 1 | 2147483646 -2147483646 -2147483646 | 2147483646 | general scalar/control-flow optimization candidate | sequential loops; branch/merge; 3 helper function(s); multi-block/helper returns | 1 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | 3 helper(s); multiple direct callees; direct calls | 3 while loop(s); max depth 1 |
| aggregate_loop_example | B03 | example/regression | 1 | 2000000 | 2000000 | memory forwarding/alias/SROA candidate | single loop; 1 helper function(s) | struct storage; struct field access | 1 helper(s); call(s) inside loop | 1 while loop(s); max depth 1 |
| aggregate_return_example | B03 | example/regression | 1 | 5 | 5 | memory forwarding/alias/SROA candidate | straight-line; 2 helper function(s) | struct storage; struct field access | 2 helper(s); multiple direct callees; direct calls | none |
| aggregate_scalar_example | B03 | example/regression | 1 | 3 | 3 | memory forwarding/alias/SROA candidate | single loop; branch/merge; 1 helper function(s); multi-block/helper returns | 2 array declaration(s); struct storage; constant index; array load+store; struct field access | 1 helper(s); direct calls | 1 while loop(s); max depth 1 |
| array_alias_version_example | B03 | example/regression | 1 | 32 | 32 | memory forwarding/alias/SROA candidate | sequential loops; 1 helper function(s); multi-block/helper returns | 2 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | 1 helper(s); direct calls | 2 while loop(s); max depth 1 |
| array_copy_vector_example | B03 | example/regression | 1 | 2000 4096 | 4096 | loop: vector copy candidate; unit stride | nested loops | 2 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 3 while loop(s); max depth 2; contiguous vector candidate |
| array_unaligned_fallback_example | B03 | example/regression | 1 | 20 | 20 | general scalar/control-flow optimization candidate | sequential loops; 1 helper function(s); multi-block/helper returns | 2 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | 1 helper(s); direct calls | 2 while loop(s); max depth 1 |
| block_memory_example | B03 | example/regression | 1 | 3 | 3 | memory forwarding/alias/SROA candidate | single loop; 1 helper function(s) | 1 array declaration(s); constant index; array load+store | 1 helper(s); direct calls | 1 while loop(s); max depth 1 |
| call_chain_example | B03 | example/regression | 1 | -4 | 4 | IPO: direct/multi-block call optimization candidate | straight-line; branch; 2 helper function(s); multi-block/helper returns | no user arrays/structs | 2 helper(s); multiple direct callees; direct calls | none |
| call_effects_example | B03 | example/regression | 1 | 3 | 3 | general scalar/control-flow optimization candidate | single loop; branch/merge; 3 helper function(s); multi-block/helper returns | 2 array declaration(s); constant index; array load+store | 3 helper(s); call(s) inside loop; multiple direct callees | 1 while loop(s); max depth 1 |
| cfg_cse_example | B03 | example/regression | 1 | 7 | 7 | general scalar/control-flow optimization candidate | straight-line; branch; 2 helper function(s); multi-block/helper returns | no user arrays/structs | 2 helper(s); multiple direct callees; direct calls | none |
| constant_remainder_example | B03 | example/regression | 1 | -2147483648 100002 | 2147483648 | scalar: algebraic/folding candidate | straight-line; 1 helper function(s) | no user arrays/structs | 1 helper(s); direct calls | none |
| constant_specialize_example | B03 | example/regression | 1 | 10 | 10 | IPO: direct/multi-block call optimization candidate | straight-line; branch; 1 helper function(s); multi-block/helper returns | no user arrays/structs | 1 helper(s); direct calls | none |
| counted_reduction_example | B03 | example/regression | 1 | 2 5 10 3 | 10 | scalar: algebraic/folding candidate | single loop; 1 helper function(s); multi-block/helper returns | no user arrays/structs | 1 helper(s); direct calls | 1 while loop(s); max depth 1; uniform trip count |
| cross_block_load_example | B03 | example/regression | 1 | 3 | 3 | memory forwarding/alias/SROA candidate | single loop; branch/merge; 1 helper function(s); multi-block/helper returns | 1 array declaration(s); constant index; array load+store | 1 helper(s); direct calls | 1 while loop(s); max depth 1 |
| dynamic_alias_example | B03 | example/regression | 1 | 5 | 5 | memory forwarding/alias/SROA candidate | single loop | 1 array declaration(s); constant index; dynamic/symbolic index; array load+store | no user calls | 1 while loop(s); max depth 1 |
| folding_example | B03 | example/regression | 1 | -3 4 | 4 | scalar: algebraic/folding candidate | straight-line; 1 helper function(s) | no user arrays/structs | 1 helper(s); direct calls | none |
| inlining_example | B03 | example/regression | 1 | 5 | 5 | general scalar/control-flow optimization candidate | straight-line; 2 helper function(s) | no user arrays/structs | 2 helper(s); multiple direct callees; direct calls | none |
| inlining_loop_example | B03 | example/regression | 1 | 10000000 | 10000000 | general scalar/control-flow optimization candidate | single loop; 1 helper function(s) | no user arrays/structs | 1 helper(s); call(s) inside loop | 1 while loop(s); max depth 1 |
| loop_alias_example | B03 | example/regression | 1 | 3 4 4 | 4 | memory forwarding/alias/SROA candidate | sequential loops; 5 helper function(s); multi-block/helper returns | 5 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | 5 helper(s); call(s) inside loop; multiple direct callees | 4 while loop(s); max depth 1 |
| loop_diagonal_example | B03 | example/regression | 1 | 3 | 3 | general scalar/control-flow optimization candidate | single loop | 1 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan | no user calls | 1 while loop(s); max depth 1 |
| loop_gep_chain_example | B03 | example/regression | 1 | 3 | 3 | general scalar/control-flow optimization candidate | nested loops | 1 array declaration(s); constant index; dynamic/symbolic index; array load+store | no user calls | 3 while loop(s); max depth 2 |
| loop_subobjects_example | B03 | example/regression | 1 | 3 | 3 | general scalar/control-flow optimization candidate | single loop | 1 array declaration(s); struct storage; constant index; array load+store; struct field access | no user calls | 1 while loop(s); max depth 1 |
| recursive_inline_example | B03 | example/regression | 1 | 5 | 5 | IPO: direct/multi-block call optimization candidate | straight-line; branch; 1 helper function(s); multi-block/helper returns; recursive cycle | no user arrays/structs | 1 helper(s); recursive call | none |
| short_circuit_example | B03 | example/regression | 1 | 0 | 0 | general scalar/control-flow optimization candidate | single loop; branch/merge; 2 helper function(s); multi-block/helper returns | no user arrays/structs | 2 helper(s); multiple direct callees; direct calls | 1 while loop(s); max depth 1 |
| ssa_example | B03 | example/regression | 1 | 3 | 3 | general scalar/control-flow optimization candidate | single loop; branch/merge; 1 helper function(s); multi-block/helper returns | no user arrays/structs | 1 helper(s); direct calls | 1 while loop(s); max depth 1 |
| ssa_selective_example | B03 | example/regression | 1 | 3 | 3 | general scalar/control-flow optimization candidate | nested loops; branch/merge; 1 helper function(s) | no user arrays/structs | 1 helper(s); call(s) inside loop | 2 while loop(s); max depth 2 |
| stage5_example | B03 | example/regression | 1 | 3 7 | 7 | general scalar/control-flow optimization candidate | single loop; branch/merge | no user arrays/structs | no user calls | 1 while loop(s); max depth 1 |
| tail_recursion_example | B03 | example/regression | 1 | 1000000 | 1000000 | general scalar/control-flow optimization candidate | straight-line; branch; 1 helper function(s); multi-block/helper returns; recursive cycle | no user arrays/structs | 1 helper(s); recursive call | none |
| vector_offset_example | B03 | example/regression | 1 | 1 17 | 17 | loop: vector/matrix transformation candidate | sequential loops | 2 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 3 while loop(s); max depth 1 |
| allocation | B03 | timed proxy benchmark | 1 | 2000000 | 2000000 | memory: scope alloca; memory: SROA/aggregate scalarization | single loop | 1 array declaration(s); struct storage; constant index; dynamic/symbolic index; array load+store; struct field access | no user calls | 1 while loop(s); max depth 1 |
| call_chain_loop_example | B03 | timed proxy benchmark | 3 | 5000000; 4000000; 0 | 5000000 | IPO: bounded call-chain inline; nested user calls; direct call in loop | single loop; branch/merge; 2 helper function(s); multi-block/helper returns | no user arrays/structs | 2 helper(s); call(s) inside loop; multiple direct callees | 1 while loop(s); max depth 1 |
| distinct | B03 | timed proxy benchmark | 2 | 1500 4096; 500000 7 | 500000 | memory: call-parameter forwarding; distinct-array alias | sequential loops; 1 helper function(s); multi-block/helper returns | 2 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | 1 helper(s); call(s) inside loop | 2 while loop(s); max depth 1 |
| join | B03 | timed proxy benchmark | 3 | 8000000 11; 8000000 -2147483648; 0 7 | 2147483648 | memory: cross-block/join forwarding; branch/merge | single loop; branch/merge | 1 array declaration(s); constant index; array load+store | no user calls | 1 while loop(s); max depth 1 |
| memory_alias | B03 | timed proxy benchmark | 3 | 500000; 2000000; 5000000 | 5000000 | dynamic-alias-conservatism | single loop | 2 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 1 while loop(s); max depth 1 |
| memory_dse | B03 | timed proxy benchmark | 3 | 1000000; 4000000; 8000000 | 8000000 | local-dead-store-elimination | single loop | 1 array declaration(s); constant index; array load+store | no user calls | 1 while loop(s); max depth 1 |
| memory_forward | B03 | timed proxy benchmark | 3 | 1000000; 4000000; 8000000 | 8000000 | same-iteration-store-forwarding | single loop | 1 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 1 while loop(s); max depth 1 |
| memory_join | B03 | timed proxy benchmark | 3 | 1000000; 4000000; 8000000 | 8000000 | cross-block-load-forwarding | single loop; branch/merge | 1 array declaration(s); constant index; array load+store | no user calls | 1 while loop(s); max depth 1 |
| overlap | B03 | timed proxy benchmark | 2 | 1500 4096; 500000 7 | 500000 | memory: call-parameter forwarding; partial overlap / alias | sequential loops; 1 helper function(s); multi-block/helper returns | 2 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | 1 helper(s); call(s) inside loop | 2 while loop(s); max depth 1 |
| raw | B03 | timed proxy benchmark | 2 | 1200 4093; 60000 63 | 60000 | memory: same-iteration load forwarding; memory: DSE candidate | nested loops | 5 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 3 while loop(s); max depth 2 |
| same | B03 | timed proxy benchmark | 2 | 1500 4096; 500000 7 | 500000 | memory: call-parameter forwarding; same-array alias | sequential loops; 1 helper function(s); multi-block/helper returns | 2 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | 1 helper(s); call(s) inside loop | 2 while loop(s); max depth 1 |
| streams | B03 | timed proxy benchmark | 2 | 1200 4093; 60000 63 | 60000 | memory: multiple array streams; affine addresses | nested loops | 5 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 3 while loop(s); max depth 2 |
| symbolic_calls | B03 | timed proxy benchmark | 4 | 1300000 0; 1600001 1; 0 0; ... (4 total) | 1600001 | memory: interprocedural effects; symbolic/dynamic indices; load forwarding / DSE candidates | sequential loops; branch/merge; 3 helper function(s); multi-block/helper returns | 1 array declaration(s); struct storage; constant index; dynamic/symbolic index; unit-stride scan; array load+store; struct field access | 3 helper(s); call(s) inside loop; multiple direct callees | 2 while loop(s); max depth 1 |
| war | B03 | timed proxy benchmark | 2 | 1200 4093; 60000 63 | 60000 | memory: write-after-read dependency; memory: DSE candidate | nested loops | 5 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 3 while loop(s); max depth 2 |
| waw | B03 | timed proxy benchmark | 2 | 1200 4093; 60000 63 | 60000 | memory: write-after-write dependency; memory: DSE candidate | nested loops | 5 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 3 while loop(s); max depth 2 |
| ipo_tail_parameter_swap | B04 | example/regression | 1 | 4 | 4 | general scalar/control-flow optimization candidate | straight-line; branch; 1 helper function(s); multi-block/helper returns; recursive cycle | no user arrays/structs | 1 helper(s); recursive call | none |
| licm_zero_trip | B04 | example/regression | 1 | 1073741824 0 | 1073741824 | general scalar/control-flow optimization candidate | single loop | 1 array declaration(s); constant index; dynamic/symbolic index | no user calls | 1 while loop(s); max depth 1 |
| matrix_multiply_blocked_example | B04 | example/regression | 1 | 20 | 20 | loop: vector/matrix transformation candidate | triple-nested loops | 3 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 7 while loop(s); max depth 3 |
| matrix_update_blocked_example | B04 | example/regression | 1 | 20 | 20 | loop: vector/matrix transformation candidate | nested loops | 3 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 6 while loop(s); max depth 2 |
| memory_dse_call_read | B04 | example/regression | 1 | 3 | 3 | memory forwarding/alias/SROA candidate | single loop; branch/merge; 1 helper function(s); multi-block/helper returns | 1 array declaration(s); constant index; array load+store | 1 helper(s); direct calls | 1 while loop(s); max depth 1 |
| memory_partial_overlap | B04 | example/regression | 1 | 3 | 3 | memory forwarding/alias/SROA candidate | straight-line; 1 helper function(s) | 1 array declaration(s); constant index; dynamic/symbolic index; array load+store | 1 helper(s); direct calls | none |
| offset_wrap | B04 | example/regression | 4 | 17 2147483644; 0 2147483647; 1 2147483647; ... (4 total) | 2147483648 | general scalar/control-flow optimization candidate | single loop | 1 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 1 while loop(s); max depth 1 |
| recurrence_index_wrap | B04 | example/regression | 1 | 3 | 3 | general scalar/control-flow optimization candidate | single loop | 1 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 1 while loop(s); max depth 1 |
| recurrence_nested_base | B04 | example/regression | 1 | 3 | 3 | general scalar/control-flow optimization candidate | single loop | 1 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan | no user calls | 1 while loop(s); max depth 1 |
| scope_edge | B04 | example/regression | 4 | 121 -1; 311 64; 0 -1; ... (4 total) | 311 | general scalar/control-flow optimization candidate | single loop; branch/merge; multi-block/helper returns | 2 array declaration(s); constant index; dynamic/symbolic index; array load+store | no user calls | 1 while loop(s); max depth 1 |
| scoped_entry_alloca | B04 | example/regression | 1 | 7 | 7 | memory forwarding/alias/SROA candidate | straight-line; branch; multi-block/helper returns | 2 array declaration(s); constant index; dynamic/symbolic index | no user calls | none |
| sroa_nested_dynamic | B04 | example/regression | 1 | 1 | 1 | memory forwarding/alias/SROA candidate | straight-line | 1 array declaration(s); struct storage; constant index; dynamic/symbolic index; struct field access | no user calls | none |
| termination_compare_value | B04 | example/regression | 1 | 4 2 | 4 | general scalar/control-flow optimization candidate | single loop | 1 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan | no user calls | 1 while loop(s); max depth 1 |
| array_transform_vector | B04 | timed proxy benchmark | 3 | 1500 4096; 800000 5; 2000 4096 | 800000 | loop: vector load/store candidate; unit stride | nested loops | 2 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 3 while loop(s); max depth 2; contiguous vector candidate |
| cube | B04 | timed proxy benchmark | 2 | 1200 4093; 60000 63 | 60000 | 3D strided array access; affine induction | nested loops | 5 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 3 while loop(s); max depth 2 |
| dot_product | B04 | timed proxy benchmark | 15 | 1300 4096; 700000 7; 300000 17; ... (15 total) | 700000 | loop: vector reduction candidate; contiguous arrays | nested loops | 2 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 3 while loop(s); max depth 2; contiguous vector candidate |
| fixed_unroll | B04 | timed proxy benchmark | 2 | 800000 9; 3 5 | 800000 | loop: constant-trip unrolling; pointer induction | nested loops | 1 array declaration(s); constant index; dynamic/symbolic index; array load+store | no user calls | 2 while loop(s); max depth 2; uniform trip count |
| loop_affine | B04 | timed proxy benchmark | 3 | 4000 500; 4000 1500; 4000 4000 | 4000 | affine-pointer-induction | nested loops | 1 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 3 while loop(s); max depth 2 |
| loop_blocking | B04 | timed proxy benchmark | 2 | 950000; 1000000 | 1000000 | loop: cache blocking candidate | single loop | 2 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 1 while loop(s); max depth 1 |
| loop_fusion | B04 | timed proxy benchmark | 2 | 950000; 1000000 | 1000000 | loop: fusion candidate; adjacent loops | sequential loops | 2 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan | no user calls | 2 while loop(s); max depth 1 |
| loop_matrix | B04 | timed proxy benchmark | 3 | 8 5000; 12 1500; 16 800 | 5000 | small-matrix-kernel | triple-nested loops | 3 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 6 while loop(s); max depth 4 |
| loop_offset | B04 | timed proxy benchmark | 3 | 4000 500; 4000 1500; 4000 4000 | 4000 | two-offset-loop-versioning | nested loops | 1 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 3 while loop(s); max depth 2 |
| loop_vector | B04 | timed proxy benchmark | 3 | 1500 4093; 500000 9; 2000 4096 | 500000 | loop: vector load/store candidate; unit stride | nested loops | 1 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 3 while loop(s); max depth 2; contiguous vector candidate |
| matrix_multiply_blocked | B04 | timed proxy benchmark | 2 | 192; 187 | 192 | loop: blocking; loop: matrix microkernel candidate; loop interchange/reordering candidate | triple-nested loops | 3 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 7 while loop(s); max depth 3; matrix multiplication/update |
| matrix_tiles-6 | B04 | timed proxy benchmark | 3 | 71875 4 5; 36800 5 5; 13411 7 5 | 71875 | loop: matrix kernel; affine induction; row padding | triple-nested loops | 3 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 6 while loop(s); max depth 4; matrix multiplication/update |
| matrix_tiles-7 | B04 | timed proxy benchmark | 3 | 71875 4 5; 36800 5 5; 13411 7 5 | 71875 | loop: matrix kernel; affine induction; row padding | triple-nested loops | 3 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 6 while loop(s); max depth 4; matrix multiplication/update |
| matrix_tiles-8 | B04 | timed proxy benchmark | 3 | 71875 4 5; 36800 5 5; 13411 7 5 | 71875 | loop: matrix kernel; affine induction; row padding | triple-nested loops | 3 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 6 while loop(s); max depth 4; matrix multiplication/update |
| matrix_update_blocked | B04 | timed proxy benchmark | 2 | 1024; 1019 | 1024 | loop: blocking; loop: vector store candidate | nested loops | 3 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 6 while loop(s); max depth 2; matrix multiplication/update |
| mixed | B04 | timed proxy benchmark | 1 | 127 | 127 | loop: matrix microkernel candidate; mixed scalar and array loop | triple-nested loops | 3 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 8 while loop(s); max depth 3; matrix multiplication/update |
| nested_loop | B04 | timed proxy benchmark | 3 | 220000 31 7; 800000 5 -2; 2000000 32 17 | 2000000 | nested loop dependences; affine induction | nested loops | 1 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 4 while loop(s); max depth 2 |
| offset | B04 | timed proxy benchmark | 2 | 1200 4093; 60000 63 | 60000 | loop: two-offset address versioning; affine induction | nested loops | 5 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 3 while loop(s); max depth 2 |
| padded-15 | B04 | timed proxy benchmark | 3 | 171428 14 5; 109090 22 5; 342857 7 5 | 342857 | loop: affine/offset addresses; row padding | nested loops | 2 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; reverse index; multiple offsets; array load+store | no user calls | 2 while loop(s); max depth 2 |
| padded-16 | B04 | timed proxy benchmark | 3 | 171428 14 5; 109090 22 5; 342857 7 5 | 342857 | loop: affine/offset addresses; row padding | nested loops | 2 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; reverse index; array load+store | no user calls | 2 while loop(s); max depth 2 |
| padded-17 | B04 | timed proxy benchmark | 3 | 171428 14 5; 109090 22 5; 342857 7 5 | 342857 | loop: affine/offset addresses; row padding | nested loops | 2 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; reverse index; array load+store | no user calls | 2 while loop(s); max depth 2 |
| padded_reverse-15 | B04 | timed proxy benchmark | 3 | 171428 14 5; 109090 22 5; 342857 7 5 | 342857 | loop: affine/offset addresses; reverse stream; row padding | nested loops | 2 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; reverse index; multiple offsets; array load+store | no user calls | 2 while loop(s); max depth 2 |
| padded_reverse-16 | B04 | timed proxy benchmark | 3 | 171428 14 5; 109090 22 5; 342857 7 5 | 342857 | loop: affine/offset addresses; reverse stream; row padding | nested loops | 2 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; reverse index; multiple offsets; array load+store | no user calls | 2 while loop(s); max depth 2 |
| padded_reverse-17 | B04 | timed proxy benchmark | 3 | 171428 14 5; 109090 22 5; 342857 7 5 | 342857 | loop: affine/offset addresses; reverse stream; row padding | nested loops | 2 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; reverse index; array load+store | no user calls | 2 while loop(s); max depth 2 |
| producer | B04 | timed proxy benchmark | 2 | 1200 4093; 60000 63 | 60000 | array write stream; sequential producer/consumer loops | nested loops | 5 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 4 while loop(s); max depth 2 |
| records_stride_call | B04 | timed proxy benchmark | 3 | 1000 7603 3; 170000 29 4; 0 1 1 | 170000 | struct-of-arrays stride; user call inside loop; memory forwarding candidate | nested loops; branch/merge; 1 helper function(s); multi-block/helper returns | 1 array declaration(s); struct storage; constant index; dynamic/symbolic index; array load+store | 1 helper(s); call(s) inside loop | 2 while loop(s); max depth 2 |
| stencil_rect | B04 | timed proxy benchmark | 4 | 200 120 123; 6000 116 7; 1700 8 127; ... (4 total) | 6000 | 2D stencil; mixed array shapes; branch in loop | triple-nested loops; branch/merge | 3 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 3 while loop(s); max depth 3 |
| tensor_triangular | B04 | timed proxy benchmark | 4 | 350 23 19 91; 12500 11 7 5; 1000 3 2 95; ... (4 total) | 12500 | 3D triangular loop; loop-carried recurrence | triple-nested loops | 2 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 4 while loop(s); max depth 4; triangular domain |
| transpose | B04 | timed proxy benchmark | 2 | 1024; 775 | 1024 | 2D strided write; loop interchange candidate | nested loops | 2 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 4 while loop(s); max depth 2 |
| update | B04 | timed proxy benchmark | 2 | 1200 4093; 60000 63 | 60000 | read-modify-write recurrence; multiple arrays | nested loops | 5 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls | 3 while loop(s); max depth 2 |
| power | B05 | timed proxy benchmark | 3 | 1000000 7; 1000000 -2147483648; 0 7 | 2147483648 | scalar: constant exponent; power budget | single loop | no user arrays/structs | no user calls | 1 while loop(s); max depth 1 |
| sample | B05 | timed proxy benchmark | 1 | 1000000 7 | 1000000 | scalar: constant exponent; power budget | single loop | no user arrays/structs | no user calls | 1 while loop(s); max depth 1 |
| scalar_arithmetic | B05 | timed proxy benchmark | 3 | 300000 -12345 13; 1000000 -12345 13; 2500000 -12345 13 | 2500000 | division-modulo-arithmetic | single loop | no user arrays/structs | no user calls | 1 while loop(s); max depth 1 |
| scalar_power | B05 | timed proxy benchmark | 3 | 250000 7; 750000 7; 1500000 7 | 1500000 | constant-exponent-expansion | single loop | no user arrays/structs | no user calls | 1 while loop(s); max depth 1 |
| signed_arithmetic | B05 | timed proxy benchmark | 4 | 2400000 -2147483648 13; 3100000 2147483647 -17; 1 -2147483648 5; ... (4 total) | 2147483648 | scalar: division/modulo; constant folding; signed i32 arithmetic | single loop | no user arrays/structs | no user calls | 1 while loop(s); max depth 1 |

A.2 lists the 36 additional unique validation/forensic fixtures. They are included in the inventory to satisfy the requirement to inspect all local SPL sources, but they are not used as performance scores.

| Fixture | Group | Primary path | CFG | Memory | Calls |
| --- | --- | --- | --- | --- | --- |
| aggregate | B03 | forensics/v6_b03/extra/cases/aggregate.spl | straight-line; branch; 1 helper function(s); multi-block/helper returns | 1 array declaration(s); struct storage; constant index; dynamic/symbolic index; array load+store; struct field access | 1 helper(s); direct calls |
| alias_write | B01 | forensics/v6_1_b01_ipo/lab/i4_cases/alias_write.spl | single loop; 1 helper function(s); multi-block/helper returns | no user arrays/structs | 1 helper(s); direct calls |
| aliases | B01 | forensics/v6_1_b01_ipo/lab/extra/cases/aliases.spl | straight-line; branch; 1 helper function(s); multi-block/helper returns | 2 array declaration(s); constant index; array load+store | 1 helper(s); direct calls |
| conditional | B05 | forensics/v5a2/extra/conditional.spl | sequential loops; branch/merge | 1 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; reverse index; array load+store | no user calls |
| constants | B01 | forensics/v6_1_b01_ipo/lab/extra/cases/constants.spl | straight-line; branch; 1 helper function(s); multi-block/helper returns | no user arrays/structs | 1 helper(s); direct calls |
| diamond | B01 | forensics/v6_1_b01_ipo/lab/extra/cases/diamond.spl | straight-line; branch; 2 helper function(s); multi-block/helper returns | no user arrays/structs | 2 helper(s); multiple direct callees; direct calls |
| dse_other | B01 | forensics/v6_1_b01_ipo/lab/i4_cases/dse_other.spl | single loop; 1 helper function(s); multi-block/helper returns | no user arrays/structs | 1 helper(s); direct calls |
| dse_read_same | B01 | forensics/v6_1_b01_ipo/lab/i4_cases/dse_read_same.spl | single loop; 1 helper function(s); multi-block/helper returns | no user arrays/structs | 1 helper(s); direct calls |
| indices | B03 | forensics/v6_b03/extra/cases/indices.spl | single loop; branch/merge | 1 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls |
| leaf | B05 | forensics/v5a2/extra/leaf.spl | single loop; 1 helper function(s); multi-block/helper returns | no user arrays/structs | 1 helper(s); direct calls |
| loop_phi | B01 | forensics/v6_1_b01_ipo/lab/extra/cases/loop_phi.spl | single loop; branch/merge; 1 helper function(s); multi-block/helper returns | no user arrays/structs | 1 helper(s); call(s) inside loop |
| matrix_guards | B04 | v5_experiments/loop-cases/matrix_guards.spl | triple-nested loops; 2 helper function(s); multi-block/helper returns | 3 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | 2 helper(s); call(s) inside loop; multiple direct callees |
| micro_chain | B01 | forensics/v6_1_b01_ipo/lab/extra/cases/micro_chain.spl | single loop; branch/merge; 2 helper function(s); multi-block/helper returns | no user arrays/structs | 2 helper(s); call(s) inside loop; multiple direct callees |
| micro_cross | B03 | forensics/v6_b03/extra/cases/micro_cross.spl | single loop; branch/merge | 1 array declaration(s); constant index | no user calls |
| micro_effects | B03 | forensics/v6_b03/extra/cases/micro_effects.spl | single loop; branch/merge; 1 helper function(s); multi-block/helper returns | 2 array declaration(s); constant index; array load+store | 1 helper(s); call(s) inside loop |
| micro_fields | B03 | forensics/v6_b03/extra/cases/micro_fields.spl | single loop | struct storage; struct field access | no user calls |
| micro_forward | B03 | forensics/v6_b03/extra/cases/micro_forward.spl | single loop; branch/merge | 1 array declaration(s); constant index; array load+store | no user calls |
| micro_leaf | B01 | forensics/v6_1_b01_ipo/lab/extra/cases/micro_leaf.spl | single loop; branch/merge; 1 helper function(s); multi-block/helper returns | no user arrays/structs | 1 helper(s); call(s) inside loop |
| micro_local | B03 | forensics/v6_b03/extra/cases/micro_local.spl | single loop | 1 array declaration(s); constant index | no user calls |
| micro_specialize | B01 | forensics/v6_1_b01_ipo/lab/extra/cases/micro_specialize.spl | single loop; branch/merge; 1 helper function(s); multi-block/helper returns | no user arrays/structs | 1 helper(s); call(s) inside loop |
| observable | B01 | forensics/v6_1_b01_ipo/lab/extra/cases/observable.spl | straight-line; branch; 1 helper function(s); multi-block/helper returns | no user arrays/structs | 1 helper(s); direct calls |
| observe | B03 | forensics/v6_b03/extra/cases/observe.spl | straight-line; branch; 2 helper function(s); multi-block/helper returns; recursive cycle | 2 array declaration(s); constant index; array load+store | 2 helper(s); recursive call; multiple direct callees |
| overwrite | B03 | forensics/v6_b03/extra/cases/overwrite.spl | straight-line; branch; 1 helper function(s); multi-block/helper returns | 1 array declaration(s); constant index; array load+store | 1 helper(s); direct calls |
| pair_signed_limit | B04 | v5_experiments/loop-cases/pair_signed_limit.spl | single loop; 1 helper function(s); multi-block/helper returns | no user arrays/structs | 1 helper(s); direct calls |
| partial_write | B01 | forensics/v6_1_b01_ipo/lab/i4_cases/partial_write.spl | single loop; 1 helper function(s); multi-block/helper returns | no user arrays/structs | 1 helper(s); direct calls |
| phi | B03 | forensics/v6_b03/extra/cases/phi.spl | single loop | 1 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls |
| pow | B05 | forensics/v5a2/extra/pow.spl | straight-line | no user arrays/structs | no user calls |
| recursion | B01 | forensics/v6_1_b01_ipo/lab/extra/cases/recursion.spl | straight-line; branch; 3 helper function(s); multi-block/helper returns; recursive cycle | no user arrays/structs | 3 helper(s); recursive call; multiple direct callees |
| recursion | B01 | forensics/v6_1_b01_ipo/lab/i4_cases/recursion.spl | straight-line; branch; 1 helper function(s); multi-block/helper returns; recursive cycle | no user arrays/structs | 1 helper(s); recursive call |
| returns | B01 | forensics/v6_1_b01_ipo/lab/extra/cases/returns.spl | straight-line; branch; 1 helper function(s); multi-block/helper returns | no user arrays/structs | 1 helper(s); direct calls |
| ro_forward | B01 | forensics/v6_1_b01_ipo/lab/i4_cases/ro_forward.spl | single loop; 1 helper function(s); multi-block/helper returns | no user arrays/structs | 1 helper(s); direct calls |
| short | B01 | forensics/v6_1_b01_ipo/lab/extra/cases/short.spl | straight-line; branch; 1 helper function(s); multi-block/helper returns | no user arrays/structs | 1 helper(s); direct calls |
| stress | B03 | forensics/v6_b03/extra/stress.spl | single loop; branch/merge; 2 helper function(s); multi-block/helper returns | 2 array declaration(s); struct storage; constant index; dynamic/symbolic index; unit-stride scan; array load+store; struct field access | 2 helper(s); call(s) inside loop; multiple direct callees |
| sync | B05 | forensics/v5a2/extra/sync.spl | sequential loops | 1 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; reverse index; array load+store | no user calls |
| vector_diagonal | B04 | v5_experiments/loop-cases/vector_diagonal.spl | sequential loops | 3 array declaration(s); constant index; dynamic/symbolic index; unit-stride scan; array load+store | no user calls |
| wrap | B01 | forensics/v6_1_b01_ipo/lab/extra/cases/wrap.spl | straight-line; branch; 1 helper function(s); multi-block/helper returns | no user arrays/structs | 1 helper(s); direct calls |

All numeric tables above are generated from the retained CSV/JSON artifacts; the raw timing file is the sole source for medians and dispersion, and the package hashes are recomputed from disk by the freeze script.
