import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RankingMetrics: Hashable, Sendable, JSON.Coded {
        @Named("averageRank")
        public var averageRank: Double?
        @Named("meanAveragePrecision")
        public var meanAveragePrecision: Double?
        @Named("meanSquaredError")
        public var meanSquaredError: Double?
        @Named("normalizedDiscountedCumulativeGain")
        public var normalizedDiscountedCumulativeGain: Double?

        public init(averageRank: Double? = nil, meanAveragePrecision: Double? = nil, meanSquaredError: Double? = nil, normalizedDiscountedCumulativeGain: Double? = nil) {
            self.averageRank = averageRank
            self.meanAveragePrecision = meanAveragePrecision
            self.meanSquaredError = meanSquaredError
            self.normalizedDiscountedCumulativeGain = normalizedDiscountedCumulativeGain
        }
    }
}
