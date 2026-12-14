# Supplemental IPO checks

Run from the lab directory after each candidate is built. Use only the implemented names. A candidate flags file, if present, supplies Java options.

```bash
taskset -c 0 python3 extra/run.py verify A B
python3 extra/stress.py A B
EXTRA_CPU=3 python3 extra/run.py time ablation A B
```

The 12 SPL/stdin/stdout triples include three timing probes. Verification emits LLVM IR, runs LLVM 19 verification, produces assembly and executables using Clang 19 -O0, and compares exact stdout with a 30-second process timeout. See each candidate's results.csv for static counts. Calls count direct i32 user calls, excluding runtime functions.

The additional 128 Python-oracle input/output checks reuse the verified binaries. Cases include opposite branches, repeated aliases, constant and runtime dispatch, multiple returns, short-circuit side effects, caller and callee PHI joins, zero trips, tail parameter swaps and non-tail recursion.

The micro probes use two million iterations with independently derived sums. Leaf alternates 7 and 2. Chain repeats 3, 3, 1, 3. Specialization uses two constant modes to sum residues modulo 8 and modulo 2. These probes are separate from the historical B01 suite. Timings pin CPU 3 by default, randomize candidate order, check output on each execution and report the ratio of median native CPU times over 21 rounds. Round -1 is warmup. Identical binaries may differ slightly due to noise.
