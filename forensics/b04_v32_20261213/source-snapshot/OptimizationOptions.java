package impl;

/** Independent JVM switches for local ablation. */
final class OptimizationOptions {
    static final boolean REOPTIMIZE_CHANGED_CALLERS = enabled("inline.changed-only", false);
    static final boolean EARLY_COUNTED_REDUCTION = enabled("loop.early-reduction", true);
    static final boolean FORWARD_JOIN_VALUES = enabled("memory.join-values", false);
    static final boolean VERSION_AFFINE_OFFSETS = enabled("loop.version-offsets", true);
    static final boolean COST_CONSTANT_POWER = enabled("arithmetic.power-budget", true);
    static final boolean DEFER_PARTIAL_UNROLL =
            enabledV31("pointer.defer-partial-unroll", true);
    /** Hoist invariant short-reduction addresses before the segmented fallback. */
    static final boolean SCALAR_SHORT_REDUCTION =
            enabledV31("reduction.short-scalar", true);
    static final boolean COST_SHORT_STORE =
            enabledV31("store.short-cost", true);

    private static boolean enabled(String option, boolean fallback) {
        return Boolean.parseBoolean(System.getProperty("p6.v3." + option, Boolean.toString(fallback)));
    }

    private static boolean enabledV31(String option, boolean fallback) {
        return Boolean.parseBoolean(System.getProperty("p6.v31." + option, Boolean.toString(fallback)));
    }

    private OptimizationOptions() {}
}
