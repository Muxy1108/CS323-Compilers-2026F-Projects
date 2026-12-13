package impl;

/** Shared profitability rules for scalar, unrolled, and vector loop forms. */
final class LoopProfitabilityPolicy {
    static int minimumReductionVectorTrips(int vectorLanes) {
        // Two full vector iterations amortize horizontal reduction, scalar
        // remainder handling, and the cold vector setup at Clang -O0.
        return Math.multiplyExact(2, vectorLanes);
    }

    static int minimumStoreVectorTrips(int vectorLanes) {
        return Math.multiplyExact(2, vectorLanes);
    }

    static boolean provenShorterThan(Integer start,
                                     Integer end,
                                     ScalarOptimizer.IndexRange range,
                                     int minimumTrips) {
        if (start == null) return false;
        long trips;
        if (end != null) {
            trips = (long) end - start;
        } else if (range != null && range.min() >= start
                && range.max() < Integer.MAX_VALUE) {
            trips = range.max() - start + 1L;
        } else {
            return false;
        }
        return trips < minimumTrips;
    }

    private LoopProfitabilityPolicy() {}
}
