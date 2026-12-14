# Supplemental memory tests

Run from the lab directory, after building the snapshots. The harness accepts a candidate directory or its short name and reads its own target/project.jar or the isolated build/<name>/target/project.jar.

```sh
taskset -c 0 python3 extra/run.py verify V5 M1 M2 M3L M3 M4 M5
python3 extra/run.py time ablation V5 M1 M2 M3L M3 M4 M5
(cd extra && javac --release 17 -d analysis Locations.java && java -cp analysis:../build/M1/target/project.jar:/tmp/antlr.jar impl.Locations)
```

The ten SPL programs each have independent stdin and stdout files. The opaque IR module tests equal and unequal pointer arguments, an overlapping i64/i32 access on little-endian x86-64, a call that reads and overwrites its argument, and a selected pointer PHI. Its external implementation is in opaque.c. The reordered module tests a dominated load forwarded via another forwarded load with non-topological block layout. The original failing result is retained in analysis/reordered-M2-original.ll. These synthetic modules are passed directly to the late optimizer by Probe.java. For V5 the modules are unchanged. Each resulting module must pass LLVM 19 verification, Clang 19 -O0 compilation and an exact native stdout comparison. Locations.java additionally checks analysis-only M1 internals.

Each microbenchmark uses 2,000,000 iterations. Forward repeats a load after distinct branch writes, local overwrites each address four times, cross overwrites across both arms, effects calls a conditional writer to another array, and fields carries struct fields through a loop. These are mechanism probes. Other passes can also affect each probe. Compare adjacent snapshots and inspect per-candidate IR and assembly before inferring the cause. The separate time command pins CPU 3 (override with EXTRA_CPU), records a warm-up round numbered -1, then 21 interleaved process CPU measurements with exact output comparison. Results use the ratio of medians. These probes are excluded from the historical branch scores.
