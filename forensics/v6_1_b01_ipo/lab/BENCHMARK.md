# v6.1 measurements

Use a copy of the experiment directory in the project under forensics, or the lab directory in the detached worktree with its original symlink. Do not rerun the same tags in the evidence copy because they replace prior measurements. JDK 21 targeting release 17, ANTLR 4.13.2 at /tmp/antlr.jar, Linux with logical CPUs 0–7, LLVM 19, Clang 19, GNU make and size, Python 3. Candidate folders hold Splc.g4 and src/main/java/impl/*.java. Run in order and stop incremental features on a failed gate.

```sh
python3 -B vbench.py validate V1 A
bash checkpublic A
python3 -B vbench.py time base A
bash stage B
bash stage C B
bash stage D C
bash stage E D
bash finals A B C D E
```

Adapt the list to the actual candidates and the direct parent of each ablation. I4 with B as best parent, for example, uses `bash stage E B`. The stage command builds an isolated project and runs the correctness/verifier suite and make test, times each proxy versus A, and produces a 41-round B01 repeat. The final command remeasures every timed input with all requested versions and repeats B01 for 41 rounds. For further investigation run `python3 -B retest.py slow A B -- 006 007 123 134 135` with any valid timed IDs or frozen IDs (prefix f-) to collect 61 fresh rounds. Stage checking enforces B02/B03/B05 vs A ≥ 0.98 and frozen B04 vs V1 ≥ 0.98. It also requires positive B01 gain vs A and previous on both runs. A stable decline over 5% merits separate inspection.

Build and standard correctness outputs are in build/NAME and native/NAME. vbench.py uses the existing v5_experiments/experiment.py and v5_experiments/evidence/{suite.json,selection-independent.csv}. The 176-case suite's SPL and expected outputs are hash-checked. All 27 frozen B04 cases also run with exact stdout checks, 128 MiB stack, opt-19 -passes=verify and clang-19 -O0. V1 runs the 27 frozen cases only. branch names are proxies rather than OJ score predictors. Use frozen as B04 gate.

The 76 historic timed inputs are grouped into five branch suites with equal input weights. The 27 additional frozen B04 inputs have per-input weights 8,4,3 for padded,padded_reverse,matrix_tiles. Speedups are geometric means of baseline/candidate median subprocess CPU microseconds, including launch and system time. Each session uses CPU 2, seed 3236, one discarded warmup and 21 interleaved randomized rounds unless indicated above. Every invocation checks output. Within one program and input, identical executable SHA-256 shares a measurement each round as recorded by measured_as. For quick gates, only unchanged bytes can reuse baseline raw data and are marked source=base. The final run does not use this cache.

The tag.raw.csv, tag.inputs.csv and tag.summary.csv files contain raw observations, per-input medians and ranges, and aggregate results. tag.diff/totals.csv aggregates static counts across distinct timed programs per branch. LLVM lines and assembly mnemonics estimate instruction counts; size -A gives linked .text bytes including runtime. The individual transition CSV files and unified diffs cover all changed programs. tag.preserve.csv compares exact IR, label/branch/return signatures, assembly, executables and counts against A. Exact IR equality also covers scalar epilogues; differing signatures require inspection of the detailed diffs.
