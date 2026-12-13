package impl;

import generated.SplLexer;
import generated.Splc;
import org.antlr.v4.runtime.CharStreams;
import org.antlr.v4.runtime.CommonTokenStream;

public final class ScalarOptimizerTest {
    private ScalarOptimizerTest() {}

    public static void main(String[] args) {
        extractValueCse();
        deadAddressAndExtractValueAreRemoved();
        aggregateSlotPromoted();
        aggregateArrayPromotionRespectsLimits();
        loopInvariantGepHoisted();
        multilevelInductionRequiresNoWrap();
        loopLoadsRespectAliases();
        blockLoadsRespectAliases();
        unknownPointersAreNotIdentical();
        dynamicAliasesUseAffineOffsets();
        overwrittenDynamicStoresAreRemoved();
        dynamicRangesSeparateDisjointSubobjects();
        crossBlockDeadStoresAreRemoved();
        dynamicLoopPreservesPointerInduction();
        vectorReductionVersioned();
        dotProductVectorized();
        storeLoopVectorized();
        multipleSourceStoreVectorized();
        matrixLoopsTiledAndVectorized();
        outerLoopVersionGuard();
        guardedAffineAddressRecurrence();
        parameterMatrixAliasVersioned();
        fusionCostModelUsesAliasAndMachineCosts();
        memoryFusionCostModelKeepsStreamsSeparate();
        rangeAwareFusionUsesConstantSubobjects();
        crossBlockLoadsMeetAtJoins();
        differentStoresAtJoin();
        callsInvalidateOnlyTheirWrites();
        smallFunctionInlined();
        tailRecursionConverted();
        constantArgumentsSpecialized();
        boundedPowerExpansion();
        System.out.println("[PASS] aggregate SROA/CSE/DCE and loop address optimization");
    }

    private static void extractValueCse() {
        String input = String.join("\n",
                "entry:",
                "  %v0 = extractvalue %struct.Pair %arg0, 0",
                "  %v1 = extractvalue %struct.Pair %arg0, 0",
                "  ret i32 %v1");
        String output = ScalarOptimizer.optimize(input);
        require(count(output, "extractvalue") == 1,
                "duplicate extractvalue should be eliminated:\n" + output);
        require(output.contains("ret i32 %v0"),
                "extractvalue uses should be rewritten:\n" + output);
    }

    private static void deadAddressAndExtractValueAreRemoved() {
        String input = String.join("\n",
                "entry:",
                "  %v0 = getelementptr i32, ptr %arg0, i32 0",
                "  %v1 = icmp eq ptr %v0, null",
                "  %v2 = extractvalue %struct.Pair %arg1, 1",
                "  %v3 = add i32 %v2, 1",
                "  ret i32 0");
        String output = ScalarOptimizer.optimize(input);
        require(!output.contains("getelementptr"),
                "dead getelementptr should be removed:\n" + output);
        require(!output.contains("extractvalue"),
                "dead extractvalue should be removed:\n" + output);
        require(!output.contains("%v1") && !output.contains("%v3"),
                "dead pure users should be removed:\n" + output);
    }

    private static void aggregateSlotPromoted() {
        String input = String.join("\n",
                "entry:",
                "  %v0 = alloca %struct.Pair",
                "  %v1 = getelementptr %struct.Pair, ptr %v0, i32 0, i32 0",
                "  store i32 %arg0, ptr %v1",
                "  %v2 = getelementptr %struct.Pair, ptr %v0, i32 0, i32 1",
                "  store i32 %arg1, ptr %v2",
                "  %v3 = load %struct.Pair, ptr %v0",
                "  ret %struct.Pair %v3");
        String output = ScalarOptimizer.optimize(input);
        require(count(output, "insertvalue") == 2,
                "field stores should build one aggregate chain:\n" + output);
        require(!output.contains("alloca %struct") && !output.contains("store i32")
                        && !output.contains("load %struct"),
                "promoted aggregate slot should have no field memory traffic:\n" + output);
        require(output.contains("ret %struct.Pair %v"),
                "aggregate return should use the constructed SSA value:\n" + output);
    }

    private static void aggregateArrayPromotionRespectsLimits() {
        String input = String.join("\n",
                "entry:",
                "  %v0 = alloca [2 x i32]",
                "  %v1 = getelementptr [2 x i32], ptr %v0, i32 0, i32 1",
                "  br i1 %arg0, label %left, label %right",
                "left:",
                "  store i32 %arg1, ptr %v1",
                "  br label %end",
                "right:",
                "  store i32 %arg2, ptr %v1",
                "  br label %end",
                "end:",
                "  %v2 = load i32, ptr %v1",
                "  ret i32 %v2");
        String scalarized = ScalarOptimizer.optimize(input);
        require(scalarized.contains("phi i32") && !scalarized.contains("alloca"),
                "branch stores should join as scalar values:\n" + scalarized);
        String dynamic = input.replace("i32 0, i32 1", "i32 0, i32 %arg3");
        require(ScalarOptimizer.optimize(dynamic).contains("alloca [2 x i32]"),
                "a dynamic subscript should retain array storage");
        String escaping = input.replace("end:\n", "end:\n  call void @observe(ptr %v0)\n");
        require(ScalarOptimizer.optimize(escaping).contains("alloca [2 x i32]"),
                "an escaping array should retain array storage");
        String large = input.replace("[2 x i32]", "[17 x i32]");
        require(ScalarOptimizer.optimize(large).contains("alloca [17 x i32]"),
                "an array above the scalarization limit should retain storage");
    }

    private static void loopInvariantGepHoisted() {
        String input = String.join("\n",
                "entry:",
                "  br label %loop",
                "loop:",
                "  %v0 = phi i32 [ 0, %entry ], [ %v4, %loop ]",
                "  %v1 = getelementptr [4 x [8 x i32]], ptr %arg0, i32 0, i32 0",
                "  %v2 = getelementptr [8 x i32], ptr %v1, i32 0, i32 %v0",
                "  %v3 = load i32, ptr %v2",
                "  %v4 = add i32 %v0, 1",
                "  %v6 = icmp slt i32 %v4, 9",
                "  br i1 %v6, label %loop, label %exit",
                "exit:",
                "  ret i32 %v3");
        String output = ScalarOptimizer.optimize(input);
        int entryBranch = output.indexOf("br label %loop", output.indexOf("entry:"));
        int hoistedGep = output.indexOf("getelementptr [4 x [8 x i32]]");
        int loopLabel = output.indexOf("loop:");
        require(hoistedGep >= 0 && hoistedGep < entryBranch && entryBranch < loopLabel,
                "loop-invariant row address should be moved to entry:\n" + output);
        require(output.contains(" = phi ptr ") && output.contains("getelementptr i32, ptr"),
                "changing array address should use a pointer recurrence:\n" + output);
    }

    private static void multilevelInductionRequiresNoWrap() {
        String source = String.join("\n",
                "entry:",
                "  br label %loop",
                "loop:",
                "  %v0 = phi i32 [ 0, %entry ], [ %v4, %loop ]",
                "  %v1 = getelementptr [4 x [8 x i32]], ptr %arg0, i32 0, i32 %v0",
                "  %v2 = getelementptr [8 x i32], ptr %v1, i32 0, i32 %v0",
                "  %v3 = load i32, ptr %v2",
                "  %v4 = add i32 %v0, 1",
                "  %v5 = icmp slt i32 %v4, 10",
                "  br i1 %v5, label %loop, label %exit",
                "exit:",
                "  ret i32 %v3");
        String optimized = ScalarOptimizer.optimize(source);
        require(optimized.contains("phi ptr") && optimized.contains(", i64 9"),
                "diagonal induction should advance by width plus one:\n" + optimized);
        String unsafe = source.replace("add i32 %v0, 1", "add i32 %v0, 2")
                .replace("icmp slt i32 %v4, 10", "icmp slt i32 %v4, %arg1");
        require(!ScalarOptimizer.optimize(unsafe).contains("phi ptr"),
                "a step that might wrap at a dynamic bound must retain integer indexing");
        String unsafeOffset = source.replace("icmp slt i32 %v4, 10", "icmp slt i32 %v4, %arg1")
                .replace("%v2 = getelementptr [8 x i32], ptr %v1, i32 0, i32 %v0",
                        "%v7 = add i32 %v0, 2\n  %v2 = getelementptr [8 x i32], ptr %v1, i32 0, i32 %v7");
        require(!ScalarOptimizer.optimize(unsafeOffset).contains("phi ptr"),
                "a dimension offset that might wrap must retain integer indexing");
        String varyingBase = source.replace(
                "%v1 = getelementptr [4 x [8 x i32]], ptr %arg0",
                "%v8 = call ptr @base()\n  %v1 = getelementptr [4 x [8 x i32]], ptr %v8");
        require(!ScalarOptimizer.optimize(varyingBase).contains("phi ptr"),
                "the initial address cannot depend on a pointer defined inside the loop");
    }

    private static void differentStoresAtJoin() {
        String input = """
                entry:
                  %v0 = icmp ne i32 %arg0, 0
                  br i1 %v0, label %left, label %right
                left:
                  store i32 4, ptr @a
                  br label %join
                right:
                  store i32 17, ptr @a
                  br label %join
                join:
                  %v1 = load i32, ptr @a
                  ret i32 %v1
                """;
        String output = ScalarOptimizer.optimize(input);
        if (OptimizationOptions.FORWARD_JOIN_VALUES) {
            require(output.contains("phi i32") && !output.contains("load i32"),
                    "known per-edge values should replace the join load:\n" + output);
        }
        String clobbered = ScalarOptimizer.optimize(input.replace("  %v1 = load",
                "  call void @unknown()\n  %v1 = load"));
        require(clobbered.contains("load i32"),
                "an unknown call at the join must keep the reload:\n" + clobbered);
    }

    private static void boundedPowerExpansion() {
        String output = generate("""
                int main0() {
                    int x = read();
                    write(x ^ 32);
                    write(x ^ 2147483647);
                    return 0;
                }
                """);
        require(output.contains(", i32 2147483647)"),
                "a dense exponent should stay within the code-growth budget:\n" + output);
        if (OptimizationOptions.COST_CONSTANT_POWER) {
            require(!output.contains(", i32 32)") && count(output, "mul i32") == 5,
                    "a sparse exponent of 32 needs five squares:\n" + output);
        }
    }

    private static void outerLoopVersionGuard() {
        String input = """
                int a[128];
                int b[128];
                int main0() {
                    int rounds = read();
                    int limit = read();
                    int r = 0;
                    int sum = 10;
                    while (r < rounds) {
                        int i = 0;
                        while (i < limit) {
                            sum = sum + a[i] * b[i];
                            i = i + 1;
                        }
                        r = r + 1;
                    }
                    write(sum + r);
                    return 0;
                }
                """;
        String ir = generate(input);
        if (Boolean.parseBoolean(System.getProperty("p6.loop.hoist-version-guard", "true"))
                && Boolean.parseBoolean(System.getProperty("p6.vector.short-dot", "true"))) {
            require(ir.contains("\nguard.dispatch.") && ir.contains("load <8 x i32>"),
                    "an invariant length should choose the outer loop version:\n" + ir);
        }
        require(!generate(input.replace("while (i < limit)", "while (i < limit + r)"))
                        .contains("\nguard.dispatch."),
                "the inner length depends on the outer induction variable");
        require(!generate(input.replace("r = r + 1;", "write(r); r = r + 1;"))
                        .contains("\nguard.dispatch."),
                "outer loops with calls are outside the versioning policy");
    }

    private static void guardedAffineAddressRecurrence() {
        String kernel = """
                int a[64];
                int scan(int n) {
                    if (62 <= n) {
                        return 0;
                    }
                    int i = 1;
                    int sum = 0;
                    while (i < n) {
                        sum = sum + a[i + 2] + a[i - 1];
                        i = i + 1;
                    }
                    return sum;
                }
                """;
        String guarded = generate(kernel);
        require(count(guarded, "phi ptr") == 1 && guarded.contains("icmp ne ptr")
                        && guarded.contains(", i64 -3"),
                "both offsets should share one checked recurrence:\n" + guarded);

        String bypass = generate(kernel.replace("62 <= n", "62 <= n && read()"));
        require(bypass.contains("add i32") && (!bypass.contains(", i64 -3")
                        || bypass.contains("2147483646") && bypass.contains("offset.dispatch.")),
                "bypassing the source guard must retain unchecked integer indexing:\n" + bypass);

        String reverse = generate("""
                int a[64];
                int scan(int n) {
                    if (n < 2) {
                        return 0;
                    }
                    int i = 60;
                    int sum = 0;
                    while (i >= n) {
                        sum = sum + a[i - 2] + a[i + 1];
                        i = i - 2;
                    }
                    return sum;
                }
                """);
        require(count(reverse, "phi ptr") == 1 && reverse.contains(", i64 -2")
                        && reverse.contains(", i64 3"),
                "a guarded lower bound should admit a reverse stride:\n" + reverse);
    }

    private static void loopLoadsRespectAliases() {
        String independent = String.join("\n",
                "entry:",
                "  %v2 = getelementptr [4 x i32], ptr @a, i32 0, i32 0",
                "  %v3 = getelementptr [4 x i32], ptr @b, i32 0, i32 0",
                "  br label %loop",
                "loop:",
                "  %v4 = phi i32 [ 0, %entry ], [ %v6, %loop ]",
                "  %v5 = load i32, ptr %v2",
                "  store i32 %v4, ptr %v3",
                "  %v6 = add i32 %v4, 1",
                "  %v7 = icmp slt i32 %v6, 9",
                "  br i1 %v7, label %loop, label %exit",
                "exit:",
                "  ret i32 %v5");
        String independentOutput = ScalarOptimizer.optimize(independent);
        int independentLoad = independentOutput.indexOf("load i32, ptr %v2");
        int independentLoop = independentOutput.indexOf("loop:");
        require(independentLoad >= 0 && independentLoad < independentLoop,
                "load from an independent object should be hoisted:\n" + independentOutput);

        String siblings = independent.replace("ptr @b, i32 0, i32 0",
                "ptr @a, i32 0, i32 1");
        String siblingsOutput = ScalarOptimizer.optimize(siblings);
        int siblingLoad = siblingsOutput.indexOf("load i32, ptr %v2");
        require(siblingLoad >= 0 && siblingLoad < siblingsOutput.indexOf("loop:"),
                "load from a distinct element of the same array should be hoisted:\n" + siblingsOutput);

        String overlapping = siblings.replace("store i32 %v4, ptr %v3",
                "store [4 x i32] zeroinitializer, ptr @a");
        String overlappingOutput = ScalarOptimizer.optimize(overlapping);
        require(overlappingOutput.indexOf("load i32, ptr %v2") > overlappingOutput.indexOf("loop:"),
                "a whole-object store must invalidate a load of an element:\n" + overlappingOutput);

        String aliased = String.join("\n",
                "entry:",
                "  %v0 = alloca [4 x i32]",
                "  %v1 = getelementptr [4 x i32], ptr %v0, i32 0, i32 0",
                "  br label %loop",
                "loop:",
                "  %v2 = phi i32 [ 0, %entry ], [ %v7, %loop ]",
                "  %v3 = getelementptr [4 x i32], ptr %v0, i32 0, i32 %v2",
                "  store i32 %v2, ptr %v3",
                "  %v4 = load i32, ptr %v1",
                "  %v7 = add i32 %v2, 1",
                "  %v8 = icmp slt i32 %v7, 9",
                "  br i1 %v8, label %loop, label %exit",
                "exit:",
                "  ret i32 %v4");
        String aliasedOutput = ScalarOptimizer.optimize(aliased);
        int aliasedLoop = aliasedOutput.indexOf("loop:");
        int aliasedLoad = aliasedOutput.indexOf("load i32, ptr %v1");
        require(aliasedLoad > aliasedLoop,
                "possible aliasing should keep the load inside the loop:\n" + aliasedOutput);
    }

    private static void blockLoadsRespectAliases() {
        String body = String.join("\n",
                "entry:",
                "  %v0 = getelementptr [4 x i32], ptr @a, i32 0, i32 0",
                "  %v1 = getelementptr [4 x i32], ptr @a, i32 0, i32 1",
                "  %v2 = load i32, ptr %v0",
                "  store i32 %arg0, ptr %v1",
                "  %v3 = load i32, ptr %v0",
                "  %v4 = load i32, ptr %v1",
                "  call void @mutate(ptr @a)",
                "  %v5 = load i32, ptr %v0",
                "  %v6 = add i32 %v2, %v3",
                "  %v7 = add i32 %v6, %v4",
                "  %v8 = add i32 %v7, %v5",
                "  ret i32 %v8");
        String optimized = ScalarOptimizer.optimize(body);
        require(optimized.contains("add i32 %v2, %v2")
                        && optimized.contains("add i32 %v6, %arg0")
                        && optimized.contains("%v5 = load i32, ptr %v0")
                        && !optimized.contains("%v3 = load") && !optimized.contains("%v4 = load"),
                "reuse disjoint loads and stores, then reload after a call:\n" + optimized);
    }

    private static void dynamicAliasesUseAffineOffsets() {
        String forwarding = String.join("\n",
                "entry:",
                "  %v0 = getelementptr [8 x i32], ptr @a, i32 0, i32 %arg0",
                "  %v1 = getelementptr [8 x i32], ptr @a, i32 0, i32 %arg0",
                "  %v2 = load i32, ptr %v0",
                "  %v3 = load i32, ptr %v1",
                "  %v4 = add i32 %v2, %v3",
                "  ret i32 %v4");
        String forwarded = ScalarOptimizer.optimize(forwarding);
        require(count(forwarded, "load i32") == 1,
                "equal dynamic indices should share one load:\n" + forwarded);

        String loop = String.join("\n",
                "entry:",
                "  br label %loop",
                "loop:",
                "  %v0 = phi i32 [ 0, %entry ], [ %v7, %loop ]",
                "  %v1 = add i32 %v0, 1",
                "  %v2 = getelementptr [8 x i32], ptr @a, i32 0, i32 %v0",
                "  %v3 = getelementptr [8 x i32], ptr @a, i32 0, i32 %v1",
                "  store i32 %v0, ptr %v3",
                "  %v4 = load i32, ptr %v2",
                "  %v7 = add i32 %v0, 1",
                "  %v8 = icmp slt i32 %v7, 8",
                "  br i1 %v8, label %loop, label %exit",
                "exit:",
                "  ret i32 %v4");
        String conservative = ScalarOptimizer.optimize(loop);
        require(conservative.indexOf("load i32, ptr %v2") > conservative.indexOf("loop:"),
                "shifted loop indices may alias on another iteration:\n" + conservative);
    }

    private static void overwrittenDynamicStoresAreRemoved() {
        String input = String.join("\n",
                "entry:",
                "  %v0 = getelementptr [8 x i32], ptr @a, i32 0, i32 %arg0",
                "  store i32 1, ptr %v0",
                "  store i32 2, ptr %v0",
                "  ret i32 0");
        String output = ScalarOptimizer.optimize(input);
        require(count(output, "store i32") == 1,
                "overwritten dynamic store should be removed:\n" + output);
        require(output.contains("store i32 2"), "later store must remain:\n" + output);
    }

    private static void dynamicRangesSeparateDisjointSubobjects() {
        String input = String.join("\n",
                "entry:",
                "  br label %loop",
                "loop:",
                "  %v0 = phi i32 [ 0, %entry ], [ %v8, %loop ]",
                "  %v1 = getelementptr [32 x i32], ptr @a, i32 0, i32 %v0",
                "  store i32 1, ptr %v1",
                "  %v2 = getelementptr [32 x i32], ptr @a, i32 0, i32 20",
                "  store i32 2, ptr %v2",
                "  %v3 = getelementptr [32 x i32], ptr @a, i32 0, i32 %v0",
                "  store i32 3, ptr %v3",
                "  %v8 = add i32 %v0, 1",
                "  %v9 = icmp slt i32 %v8, 10",
                "  br i1 %v9, label %loop, label %exit",
                "exit:",
                "  ret i32 0");
        String output = ScalarOptimizer.optimize(input);
        require(!output.contains("store i32 1, ptr"),
                "a bounded dynamic index disjoint from index 20 should allow DSE:\n" + output);
    }

    private static void crossBlockDeadStoresAreRemoved() {
        String input = String.join("\n",
                "entry:",
                "  store i32 1, ptr @a",
                "  br i1 %arg0, label %left, label %right",
                "left:",
                "  store i32 2, ptr @a",
                "  br label %merge",
                "right:",
                "  store i32 3, ptr @a",
                "  br label %merge",
                "merge:",
                "  ret i32 0");
        String output = ScalarOptimizer.optimize(input);
        require(!output.contains("store i32 1, ptr @a"),
                "a store overwritten on every successor path is dead:\n" + output);
        require(count(output, "store i32") == 2,
                "both branch overwrites must remain:\n" + output);
    }

    private static void unknownPointersAreNotIdentical() {
        String output = ScalarOptimizer.optimize("""
                entry:
                  store i32 11, ptr %arg0
                  %v0 = load i32, ptr %arg1
                  store i32 22, ptr %arg2
                  ret i32 %v0
                """);
        require(output.contains("load i32, ptr %arg1") && output.contains("store i32 11"),
                "different pointer parameters may alias but need not be identical:\n" + output);
    }

    private static void dynamicLoopPreservesPointerInduction() {
        String input = String.join("\n",
                "entry:",
                "  %v0 = icmp slt i32 0, %arg0",
                "  br i1 %v0, label %loop, label %exit",
                "loop:",
                "  %v1 = phi i32 [ 0, %entry ], [ %v6, %loop ]",
                "  %v2 = phi i32 [ 0, %entry ], [ %v5, %loop ]",
                "  %v3 = getelementptr [8 x i32], ptr @a, i32 0, i32 %v1",
                "  %v4 = load i32, ptr %v3",
                "  %v5 = add i32 %v2, %v4",
                "  %v6 = add i32 %v1, 1",
                "  %v7 = icmp slt i32 %v6, %arg0",
                "  br i1 %v7, label %loop, label %exit",
                "exit:",
                "  %v8 = phi i32 [ 0, %entry ], [ %v5, %loop ]",
                "  ret i32 %v8");
        String output = ScalarOptimizer.optimize(input);
        require(output.contains("phi ptr") && output.contains("icmp ne ptr"),
                "read-only indexed loop should keep pointer induction before pair unroll:\n" + output);
        require(!output.contains("partial.") && count(output, "load i32") == 1,
                "pair unroll must not replace a proven pointer recurrence:\n" + output);
    }

    private static void vectorReductionVersioned() {
        String input = String.join("\n",
                "entry:",
                "  %v0 = icmp slt i32 0, %arg0",
                "  br i1 %v0, label %loop, label %exit",
                "loop:",
                "  %v1 = phi i32 [ 0, %entry ], [ %v7, %loop ]",
                "  %v2 = phi i32 [ 0, %entry ], [ %v6, %loop ]",
                "  %v3 = getelementptr [64 x i32], ptr @a, i32 0, i32 %v1",
                "  %v4 = load i32, ptr %v3",
                "  %v5 = mul i32 %v4, 3",
                "  %v6 = add i32 %v2, %v5",
                "  %v7 = add i32 %v1, 1",
                "  %v8 = icmp slt i32 %v7, %arg0",
                "  br i1 %v8, label %loop, label %exit",
                "exit:",
                "  %v9 = phi i32 [ 0, %entry ], [ %v6, %loop ]",
                "  ret i32 %v9");
        String output = ScalarOptimizer.optimize(input);
        require(output.contains("load <8 x i32>"),
                "eligible reduction should use an 8-lane vector load:\n" + output);
        require(output.contains("align 4") && !output.contains("align 16"),
                "a base address alone cannot prove vector alignment:\n" + output);
        require(output.contains("extractelement <8 x i32>"),
                "vector accumulator should reduce through horizontal extracts:\n" + output);
        String repeated = ScalarOptimizer.optimize(output);
        require(repeated.contains("label %simd.init.") && repeated.contains(", %simd.init."),
                "CFG cleanup must keep vector accumulator initialization behind the guard:\n" + repeated);
        require(output.contains("load i32"),
                "scalar remainder loop must remain for non-multiple trip counts:\n" + output);

        // Make the body too large for the full-unroll budget. The constant
        // bound still rules out SIMD before any vector CFG is emitted.
        var arithmetic = new StringBuilder();
        String value = "%v4";
        for (int i = 10; i < 18; i++) {
            arithmetic.append("  %v").append(i).append(" = mul i32 ")
                    .append(value).append(", 3\n");
            value = "%v" + i;
        }
        String shortLoop = input.replace("%arg0", "7").replace("  %v5 = mul i32 %v4, 3",
                arithmetic + "  %v5 = mul i32 " + value + ", 3");
        require(!ScalarOptimizer.optimize(shortLoop).contains("<8 x i32>"),
                "a trip count below the SIMD width must keep scalar execution");
    }

    private static void dotProductVectorized() {
        String input = String.join("\n",
                "entry:",
                "  %v0 = icmp slt i32 0, %arg0",
                "  br i1 %v0, label %loop, label %exit",
                "loop:",
                "  %v1 = phi i32 [ 0, %entry ], [ %v10, %loop ]",
                "  %v2 = phi i32 [ 0, %entry ], [ %v9, %loop ]",
                "  %v3 = getelementptr [64 x i32], ptr @a, i32 0, i32 %v1",
                "  %v4 = load i32, ptr %v3",
                "  %v5 = getelementptr [64 x i32], ptr @b, i32 0, i32 %v1",
                "  %v6 = load i32, ptr %v5",
                "  %v7 = mul i32 %v4, %v6",
                "  %v9 = add i32 %v2, %v7",
                "  %v10 = add i32 %v1, 1",
                "  %v11 = icmp slt i32 %v10, %arg0",
                "  br i1 %v11, label %loop, label %exit",
                "exit:",
                "  %v12 = phi i32 [ 0, %entry ], [ %v9, %loop ]",
                "  ret i32 %v12");
        String output = ScalarOptimizer.optimize(input);
        require(count(output, "load <8 x i32>") == 2,
                "dot product should issue two vector loads:\n" + output);
        require(output.contains("mul <8 x i32>"),
                "dot product should multiply vector lanes:\n" + output);
        if (Boolean.parseBoolean(System.getProperty("p6.vector.short-dot", "true"))) {
            int expectedSteps = OptimizationOptions.SCALAR_SHORT_REDUCTION ? 15 : 7;
            require(count(output, "\nsimd.short.") == expectedSteps
                            && output.contains("\nsimd.tail."),
                    "short dot products should have guarded scalar steps and a separate vector tail:\n" + output);
            if (OptimizationOptions.SCALAR_SHORT_REDUCTION) {
                require(output.contains("icmp sge i32 %arg0, 16"),
                        "two-load short reductions should use the measured cost threshold:\n" + output);
            }
            String repeated = ScalarOptimizer.optimize(output);
            require(count(repeated, "load <8 x i32>") == 2,
                    "reoptimization must not vectorize the bounded scalar tail:\n" + repeated);
        }
    }

    private static void storeLoopVectorized() {
        String input = String.join("\n",
                "entry:",
                "  %v0 = icmp slt i32 0, %arg0",
                "  br i1 %v0, label %loop, label %exit",
                "loop:",
                "  %v1 = phi i32 [ 0, %entry ], [ %v7, %loop ]",
                "  %v2 = getelementptr [64 x i32], ptr %arg1, i32 0, i32 %v1",
                "  %v3 = load i32, ptr %v2",
                "  %v4 = mul i32 %v3, 3",
                "  %v5 = add i32 %v4, 1",
                "  %v6 = getelementptr [64 x i32], ptr %arg2, i32 0, i32 %v1",
                "  store i32 %v5, ptr %v6",
                "  %v7 = add i32 %v1, 1",
                "  %v8 = icmp slt i32 %v7, %arg0",
                "  br i1 %v8, label %loop, label %exit",
                "exit:",
                "  ret i32 0");
        String output = ScalarOptimizer.optimize(input);
        require(output.contains("load <8 x i32>") && output.contains("store <8 x i32>"),
                "store loop should use vector load/store:\n" + output);
        require(output.contains("mul <8 x i32>") && output.contains("add <8 x i32>"),
                "store-loop expression should be vectorized:\n" + output);
        require(output.contains("store i32"),
                "scalar remainder loop must retain scalar stores:\n" + output);
        require(output.contains("ptrtoint") && output.contains("select i1"),
                "pointer arrays must retain runtime alias guards:\n" + output);
        require(output.contains("phi ptr") && output.contains("icmp ne ptr"),
                "overlapping arrays should use scalar pointer recurrence:\n" + output);
        if (OptimizationOptions.COST_SHORT_STORE) {
            require(output.contains("store.scalar.pair."),
                    "alias-versioned store loops should retain a cheap scalar pair fallback:\n"
                            + output);
        }
    }

    private static void multipleSourceStoreVectorized() {
        String input = String.join("\n",
                "entry:",
                "  %v0 = icmp slt i32 0, %arg0",
                "  br i1 %v0, label %loop, label %exit",
                "loop:",
                "  %v1 = phi i32 [ 0, %entry ], [ %v9, %loop ]",
                "  %v2 = getelementptr [64 x i32], ptr %arg1, i32 0, i32 %v1",
                "  %v3 = load i32, ptr %v2",
                "  %v4 = mul i32 %v3, 3",
                "  %v5 = getelementptr [64 x i32], ptr %arg2, i32 0, i32 %v1",
                "  %v6 = load i32, ptr %v5",
                "  %v7 = add i32 %v4, %v6",
                "  %v8 = getelementptr [64 x i32], ptr %arg3, i32 0, i32 %v1",
                "  store i32 %v7, ptr %v8",
                "  %v9 = add i32 %v1, 1",
                "  %v10 = icmp slt i32 %v9, %arg0",
                "  br i1 %v10, label %loop, label %exit",
                "exit:",
                "  ret i32 0");
        String output = ScalarOptimizer.optimize(input);
        require(count(output, "load <8 x i32>") == 2
                        && output.contains("store <8 x i32>"),
                "same-index in-place update should vectorize all source arrays:\n" + output);
    }

    private static void matrixLoopsTiledAndVectorized() {
        String previousUpdateOption = System.setProperty(
                "p6.matrix.update.optimize", "true");
        String module;
        try {
            module = generate(String.join("\n",
                "int a[32][32];",
                "int b[32][32];",
                "int c[32][32];",
                "int scratch[64];",
                "int main0() {",
                "  int n = read();",
                "  int i = 0;",
                "  while (i < n) {",
                "    scratch[i] = i * 7;",
                "    i = i + 1;",
                "  }",
                "  i = 0;",
                "  while (i < n) {",
                "    int j = 0;",
                "    while (j < n) {",
                "      c[i][j] = a[i][j] * 3 + b[i][j];",
                "      j = j + 1;",
                "    }",
                "    i = i + 1;",
                "  }",
                "  i = 0;",
                "  while (i < n) {",
                "    int j = 0;",
                "    while (j < n) {",
                "      int k = 0;",
                "      int sum = 0;",
                "      while (k < n) {",
                "        sum = sum + a[i][k] * b[k][j];",
                "        k = k + 1;",
                "      }",
                "      c[i][j] = sum;",
                "      j = j + 1;",
                "    }",
                "    i = i + 1;",
                "  }",
                "  write(c[n - 1][n - 1]);",
                "  write(scratch[n - 1]);",
                "  return 0;",
                "}"));
        } finally {
            if (previousUpdateOption == null) {
                System.clearProperty("p6.matrix.update.optimize");
            } else {
                System.setProperty("p6.matrix.update.optimize", previousUpdateOption);
            }
        }
        require(module.contains("matrix.update.i.")
                        && module.contains("matrix.vector.4x8.k"),
                "streaming update and vector matrix multiplication should both be recognized:\n"
                        + module);
        require(module.contains("load <8 x i32>") && module.contains("store <8 x i32>"),
                "tiled pointwise update should retain guarded vectorization:\n" + module);
        require(module.contains("matrix.vector.4x8.k") && module.contains("shufflevector"),
                "matrix multiply should retain its 4x8 vector microkernel:\n"
                        + module);
        require(module.contains("while.body.0:") && module.contains("partial."),
                "ordinary loops in the same function must keep scalar/partial optimization:\n"
                        + module);

    }

    private static void fusionCostModelUsesAliasAndMachineCosts() {
        var scalar = LoopFusionCostModel.estimate(0, 4, 0, true, 3);
        require(scalar.fuse(), "arithmetic-only loops should still fuse");
        var streams = LoopFusionCostModel.estimate(2, 2, 2, true, 2);
        require(!streams.fuse(),
                "memory fusion must include its lost pair-unroll and stream costs");
        var readWriteStreams = LoopFusionCostModel.estimate(4, 2, 2, true, 2);
        require(!readWriteStreams.fuse(),
                "read/write stream pairs must not fuse without a measured win");
        var alias = LoopFusionCostModel.estimate(1, 8, 1, false, 2);
        require(!alias.fuse(), "possible alias must override a favorable cost estimate");
    }

    private static void parameterMatrixAliasVersioned() {
        String module = generate(String.join("\n",
                "int multiply(int a[64][64], int b[64][64], int c[64][64], int n) {",
                "  int i = 0;",
                "  while (i < n) {",
                "    int j = 0;",
                "    while (j < n) {",
                "      int k = 0; int sum = 0;",
                "      while (k < n) { sum = sum + a[i][k] * b[k][j]; k = k + 1; }",
                "      c[i][j] = sum; j = j + 1;",
                "    }",
                "    i = i + 1;",
                "  }",
                "  return 0;",
                "}",
                "int main0() { return read(); }"));
        require(module.contains("matrix.alias.optimized")
                        && module.contains("matrix.alias.fallback")
                        && module.contains("matrix.fallback.i"),
                "parameter matrices should receive runtime alias versioning and scalar fallback:\n"
                        + module);
    }

    private static void memoryFusionCostModelKeepsStreamsSeparate() {
        String module = generate(String.join("\n",
                "int a[64];",
                "int b[64];",
                "int main0() {",
                "  int n = read();",
                "  int i = 0;",
                "  while (i < n) { a[i] = i + 1; i = i + 1; }",
                "  i = 0;",
                "  while (i < n) { b[i] = i + 2; i = i + 1; }",
                "  write(b[n - 1]);",
                "  return 0;",
                "}"));
        require(module.contains("while.body.0:") && module.contains("while.body.2:"),
                "cost model must retain both memory streams when pair-unrolling pays more:\n"
                        + module);
    }

    private static void rangeAwareFusionUsesConstantSubobjects() {
        String disjoint = generate(String.join("\n",
                "int data[64];",
                "int main0() {",
                "  int n = read(); int i = 0;",
                "  while (i < n) { data[0] = i; i = i + 1; }",
                "  i = 0;",
                "  while (i < n) { data[20] = i + 1; i = i + 1; }",
                "  write(data[20]); return 0;",
                "}"));
        require(disjoint.contains("while.body.0:")
                        && !disjoint.contains("while.body.2:"),
                "constant-disjoint subobjects should share one fused loop:\n" + disjoint);
        String alias = generate(String.join("\n",
                "int data[64];",
                "int main0() {",
                "  int n = read(); int i = 0;",
                "  while (i < n) { data[0] = i; i = i + 1; }",
                "  i = 0;",
                "  while (i < n) { data[0] = i + 1; i = i + 1; }",
                "  write(data[0]); return 0;",
                "}"));
        require(alias.contains("while.body.0:") && alias.contains("while.body.2:"),
                "overlapping subobjects must retain both loops and their exits:\n" + alias);
    }

    private static String generate(String source) {
        var lexer = new SplLexer(CharStreams.fromString(source));
        var parser = new Splc(new CommonTokenStream(lexer));
        return new IRGenerator().generate(parser.program());
    }

    private static void crossBlockLoadsMeetAtJoins() {
        String body = String.join("\n",
                "entry:",
                "  %v0 = load i32, ptr @a",
                "  br i1 %arg0, label %left, label %right",
                "left:",
                "  store i32 %arg1, ptr @b",
                "  br label %join",
                "right:",
                "  store i32 %arg2, ptr @b",
                "  br label %join",
                "join:",
                "  %v1 = load i32, ptr @a",
                "  %v2 = add i32 %v0, %v1",
                "  ret i32 %v2");
        String optimized = ScalarOptimizer.optimize(body);
        require(!optimized.contains("%v1 = load") && optimized.contains("add i32 %v0, %v0"),
                "both incoming edges should preserve the load:\n" + optimized);
        String conflicting = ScalarOptimizer.optimize(body.replace(
                "store i32 %arg2, ptr @b", "store i32 %arg2, ptr @a"));
        if (OptimizationOptions.FORWARD_JOIN_VALUES) {
            require(conflicting.contains("phi i32") && !conflicting.contains("%v1 = load"),
                    "a known overwrite on one edge must select the edge value");
        } else {
            require(conflicting.contains("%v1 = load"), "a conflicting edge must retain the join load");
        }
    }

    private static void callsInvalidateOnlyTheirWrites() {
        var effects = FunctionEffects.analyze(java.util.Map.of(
                "@reader", "entry:\n  %v0 = load i32, ptr @a\n  ret i32 %v0",
                "@writer", "entry:\n  store i32 9, ptr %arg1\n  ret void",
                "@globalWriter", "entry:\n  store i32 9, ptr @b\n  ret void",
                "@relay", "entry:\n  call void @writer(ptr %arg0, ptr %arg1)\n  ret void"));
        String body = String.join("\n",
                "entry:",
                "  %v0 = load i32, ptr @a",
                "  call i32 @reader()",
                "  call void @globalWriter()",
                "  call void @relay(ptr @a, ptr @b)",
                "  %v1 = load i32, ptr @a",
                "  call void @relay(ptr @a, ptr @a)",
                "  %v2 = load i32, ptr @a",
                "  call void @unknown()",
                "  %v3 = load i32, ptr @a",
                "  %v4 = add i32 %v0, %v1",
                "  %v5 = add i32 %v2, %v3",
                "  %v6 = add i32 %v4, %v5",
                "  ret i32 %v6");
        String optimized = ScalarOptimizer.optimize(body, effects);
        require(!optimized.contains("%v1 = load") && optimized.contains("add i32 %v0, %v0")
                        && optimized.contains("%v2 = load") && optimized.contains("%v3 = load"),
                "unchanged objects should be reused, while aliases and unknown calls must reload:\n"
                        + optimized);
    }

    private static void smallFunctionInlined() {
        String module = String.join("\n",
                "declare i32 @write(i32)",
                "define i32 @spl.fn.extra(i32 %arg0) {",
                "entry:",
                "  %v0 = mul i32 %arg0, 3",
                "  %v1 = add i32 %v0, 1",
                "  ret i32 %v1",
                "}",
                "define i32 @main0() {",
                "entry:",
                "  %v0 = call i32 @spl.fn.extra(i32 4)",
                "  %v1 = call i32 @write(i32 %v0)",
                "  ret i32 0",
                "}");
        String output = FunctionInliner.optimize(module);
        require(!output.contains("call i32 @spl.fn.extra"),
                "small function call should be inlined:\n" + output);
        require(output.contains("call i32 @write(i32 13)"),
                "inlining should expose constant folding:\n" + output);

        String chain = String.join("\n",
                "define i32 @spl.fn.leaf(i32 %arg0) {",
                "entry:",
                "  %v0 = add i32 %arg0, 1",
                "  ret i32 %v0",
                "}",
                "define i32 @spl.fn.middle(i32 %arg0) {",
                "entry:",
                "  %v0 = call i32 @spl.fn.leaf(i32 %arg0)",
                "  ret i32 %v0",
                "}",
                "define i32 @main0() {",
                "entry:",
                "  %v0 = call i32 @spl.fn.middle(i32 4)",
                "  ret i32 %v0",
                "}");
        String chainOutput = FunctionInliner.optimize(chain);
        String main = chainOutput.substring(chainOutput.indexOf("define i32 @main0()"));
        require(!main.contains("call i32 @spl.fn."),
                "acyclic call chains should inline to the caller:\n" + chainOutput);

        String recursive = String.join("\n",
                "define i32 @spl.fn.recurse(i32 %arg0) {",
                "entry:",
                "  %v0 = icmp eq i32 %arg0, 0",
                "  br i1 %v0, label %base, label %again",
                "base:",
                "  ret i32 0",
                "again:",
                "  %v1 = sub i32 %arg0, 1",
                "  %v2 = call i32 @spl.fn.recurse(i32 %v1)",
                "  ret i32 %v2",
                "}",
                "define i32 @main0() {",
                "entry:",
                "  %v0 = call i32 @spl.fn.recurse(i32 3)",
                "  ret i32 %v0",
                "}");
        String recursiveOutput = FunctionInliner.optimize(recursive);
        require(recursiveOutput.contains("call i32 @spl.fn.recurse"),
                "recursive functions must not be inlined:\n" + recursiveOutput);
    }

    private static void tailRecursionConverted() {
        String module = String.join("\n",
                "define i32 @spl.fn.sumTail(i32 %arg0, i32 %arg1) {",
                "entry:",
                "  %v0 = icmp eq i32 %arg0, 0",
                "  br i1 %v0, label %base, label %next",
                "base:",
                "  ret i32 %arg1",
                "next:",
                "  %v1 = sub i32 %arg0, 1",
                "  %v2 = add i32 %arg1, %arg0",
                "  %v3 = call i32 @spl.fn.sumTail(i32 %v1, i32 %v2)",
                "  ret i32 %v3",
                "}",
                "define i32 @main0() {",
                "entry:",
                "  %v0 = call i32 @spl.fn.sumTail(i32 10, i32 0)",
                "  ret i32 %v0",
                "}");
        String output = FunctionInliner.optimize(module);
        String function = output.substring(output.indexOf("define i32 @spl.fn.sumTail"),
                output.indexOf("define i32 @main0"));
        require(function.contains("tail.loop") && !function.contains("call i32 @spl.fn.sumTail"),
                "direct tail recursion should become a parameter loop:\n" + output);
    }

    private static void constantArgumentsSpecialized() {
        String module = String.join("\n",
                "define i32 @spl.fn.choose(i32 %arg0, i32 %arg1) {",
                "entry:",
                "  %v0 = icmp eq i32 %arg1, 1",
                "  br i1 %v0, label %one, label %other",
                "one:",
                "  %v1 = add i32 %arg0, 7",
                "  ret i32 %v1",
                "other:",
                "  ret i32 %arg0",
                "}",
                "define i32 @main0() {",
                "entry:",
                "  %v0 = call i32 @spl.fn.choose(i32 10, i32 1)",
                "  ret i32 %v0",
                "}");
        String output = FunctionInliner.optimize(module);
        String main = output.substring(output.indexOf("define i32 @main0"));
        require(!main.contains("call i32 @spl.fn.choose"),
                "constant call should target a specialized, inlined clone:\n" + output);
        require(output.contains(".const."),
                "specialized clone should remain in the module when created:\n" + output);
    }

    private static int count(String text, String needle) {
        int count = 0;
        int start = 0;
        while ((start = text.indexOf(needle, start)) >= 0) {
            count++;
            start += needle.length();
        }
        return count;
    }

    private static void require(boolean condition, String message) {
        if (!condition) throw new AssertionError(message);
    }
}
