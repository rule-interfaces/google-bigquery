import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DimensionalityReductionMetrics: Hashable, Sendable, JSON.Coded {
        @Named("totalExplainedVarianceRatio")
        public var totalExplainedVarianceRatio: Google.ProtocolBuffers.Floating?

        public init(totalExplainedVarianceRatio: Google.ProtocolBuffers.Floating? = nil) {
            self.totalExplainedVarianceRatio = totalExplainedVarianceRatio
        }
    }
}
