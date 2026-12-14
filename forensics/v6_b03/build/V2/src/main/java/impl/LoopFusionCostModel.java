package impl;

/**
 * Static cost model for fusing two adjacent 32-bit loops at Clang -O0.
 *
 * <p>The weights are normalized instruction costs calibrated with the local
 * loop-fusion fixtures. Arithmetic-only loops gain about 14%; memory loops
 * lose the following pair-unroll opportunity and regress by roughly 9-13%.
 * Keeping the constants here makes the policy visible and regression-testable.</p>
 */
final class LoopFusionCostModel {
    private static final int LOOP_CONTROL_SAVING = 6;
    private static final int EXTRA_STREAM_PENALTY = 4;
    private static final int MEMORY_OPERATION_PENALTY = 2;
    private static final int MAX_ARITHMETIC_SAVING = 4;

    record Decision(boolean fuse, int saving, int penalty, int memoryOperations,
                    int arithmeticOperations, int distinctRoots) {}

    private LoopFusionCostModel() {}

    static Decision estimate(int memoryOperations, int arithmeticOperations,
                             int distinctRoots, boolean aliasFree,
                             int carriedValues) {
        if (!aliasFree) {
            return new Decision(false, 0, Integer.MAX_VALUE, memoryOperations,
                    arithmeticOperations, distinctRoots);
        }
        int saving = LOOP_CONTROL_SAVING + Math.max(0, carriedValues - 1)
                + Math.min(MAX_ARITHMETIC_SAVING, arithmeticOperations / 3);
        int extraStreams = Math.max(0, distinctRoots - 1);
        int penalty = extraStreams * EXTRA_STREAM_PENALTY
                + memoryOperations * MEMORY_OPERATION_PENALTY;
        return new Decision(penalty < saving, saving, penalty, memoryOperations,
                arithmeticOperations, distinctRoots);
    }
}
