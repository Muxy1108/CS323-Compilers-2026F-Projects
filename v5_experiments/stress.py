#!/usr/bin/env python3
"""Deterministic differential inputs with in-bounds indices and defined division."""
import argparse
import random

from experiment import SUITE, RUNTIME, PROFILE_FLAGS, run, stack_cap, write_csv
from prepare import ANTLR, HERE, JAVA, WORK


def generate():
    rand = random.Random(323606)
    for n in (0, 1, 2, 3, 7, 8, 9, 15, 16, 17, 31, 63, 127):
        for name in ("same", "distinct", "overlap", "dot_product", "offset"):
            # Offset requires a positive n because its reporting accesses a[n-1].
            if n == 0 and name in {"same", "distinct", "overlap", "offset"}:
                continue
            yield name, (rand.randint(1, 30), n)
        yield "matrix_multiply_blocked", (max(2, n),)
        yield "symbolic_calls", (n, rand.randrange(2))
        yield "offset_wrap", (n, rand.choice((2147483647, -2147483648, 0, -5)))
        yield "signed_arithmetic", (n, rand.randint(-2147483648, 2147483647),
                                     rand.choice((13, 7, -17, 3, -3)))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("profiles", nargs="+")
    args = parser.parse_args()
    stack_cap()
    cases = []
    for program, numbers in generate():
        data = (" ".join(map(str, numbers)) + "\n").encode()
        expected = run([SUITE / f"{program}.ref"], input=data)
        cases.append((program, data, expected))
    result = []
    for label in args.profiles:
        folder = WORK / "native" / label
        for program, data, expected in cases:
            actual = run([folder / f"{program}.exe"], input=data)
            result.append({"config": label, "program": program, "input": data.decode().strip(),
                           "status": "PASS" if actual == expected else "OUTPUT",
                           "expected": expected.hex(), "actual": actual.hex()})
        profile, flags = PROFILE_FLAGS.get(label, (label, []))
        for fixture in (HERE / "loop-cases").glob("*.spl"):
            source = folder / (fixture.stem + ".extra.ll")
            source.write_bytes(run([JAVA, *flags, "-cp",
                                    f"{WORK / profile / 'target/project.jar'}:{ANTLR}",
                                    "Main", "--emit-ir", fixture]))
            run(["opt-19", "-passes=verify", "-disable-output", source])
            binary = source.with_suffix(".exe")
            run(["clang-19", "-O0", source, RUNTIME, "-o", binary])
            data = fixture.with_suffix(".stdin").read_bytes()
            expected = fixture.with_suffix(".stdout").read_bytes()
            actual = run([binary], input=data)
            result.append({"config": label, "program": fixture.stem, "input": data.decode().strip(),
                           "status": "PASS" if actual == expected else "OUTPUT",
                           "expected": expected.hex(), "actual": actual.hex()})
    write_csv(WORK / "stress.csv", result)
    errors = [row for row in result if row["status"] != "PASS"]
    print(len(result), "outputs,", len(errors), "failures")
    if errors:
        print(errors)
        raise SystemExit(1)


if __name__ == "__main__":
    main()
