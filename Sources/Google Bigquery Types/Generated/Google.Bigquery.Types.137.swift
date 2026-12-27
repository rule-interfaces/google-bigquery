import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DimensionalityReductionMetrics: Hashable, Sendable, JSON.Coded {
        @Named("totalExplainedVarianceRatio")
        public var totalExplainedVarianceRatio: Double?

        public init(totalExplainedVarianceRatio: Double? = nil) {
            self.totalExplainedVarianceRatio = totalExplainedVarianceRatio
        }
    }
}
