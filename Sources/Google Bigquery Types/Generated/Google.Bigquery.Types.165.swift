import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RankingMetrics: Hashable, Sendable, JSON.Coded {
        @Named("averageRank")
        public var averageRank: Google.ProtocolBuffers.Floating?
        @Named("meanAveragePrecision")
        public var meanAveragePrecision: Google.ProtocolBuffers.Floating?
        @Named("meanSquaredError")
        public var meanSquaredError: Google.ProtocolBuffers.Floating?
        @Named("normalizedDiscountedCumulativeGain")
        public var normalizedDiscountedCumulativeGain: Google.ProtocolBuffers.Floating?

        public init(
            averageRank: Google.ProtocolBuffers.Floating? = nil,
            meanAveragePrecision: Google.ProtocolBuffers.Floating? = nil,
            meanSquaredError: Google.ProtocolBuffers.Floating? = nil,
            normalizedDiscountedCumulativeGain: Google.ProtocolBuffers.Floating? = nil
        ) {
            self.averageRank = averageRank
            self.meanAveragePrecision = meanAveragePrecision
            self.meanSquaredError = meanSquaredError
            self.normalizedDiscountedCumulativeGain = normalizedDiscountedCumulativeGain
        }
    }
}
