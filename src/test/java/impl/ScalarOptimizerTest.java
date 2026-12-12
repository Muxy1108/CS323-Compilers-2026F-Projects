package impl;

public final class ScalarOptimizerTest {
    private ScalarOptimizerTest() {}

    public static void main(String[] args) {
        extractValueCse();
        deadAddressAndExtractValueAreRemoved();
        aggregateSlotPromoted();
        aggregateArrayPromotionRespectsLimits();
        loopInvariantGepHoisted();
        loopLoadsRespectAliases();
        blockLoadsRespectAliases();
        smallFunctionInlined();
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
                "  %v1 = getelementptr [4 x [8 x i32]], ptr %v5, i32 0, i32 0",
                "  %v2 = getelementptr [8 x i32], ptr %v1, i32 0, i32 %v0",
                "  %v3 = load i32, ptr %v2",
                "  %v4 = add i32 %v0, 1",
                "  %v6 = icmp slt i32 %v4, 8",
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
                "  %v7 = icmp slt i32 %v6, 4",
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
                "  %v8 = icmp slt i32 %v7, 4",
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
