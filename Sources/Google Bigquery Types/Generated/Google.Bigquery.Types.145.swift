public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrincipalComponentInfo: Hashable, Sendable, JSON.Coded {
        @Named("cumulativeExplainedVarianceRatio")
        public var cumulativeExplainedVarianceRatio: Double?
        @Named("explainedVariance")
        public var explainedVariance: Double?
        @Named("explainedVarianceRatio")
        public var explainedVarianceRatio: Double?
        @Named("principalComponentId")
        public var principalComponentId: Coder::Coder.Text<Int64>?

        public init(cumulativeExplainedVarianceRatio: Double? = nil, explainedVariance: Double? = nil, explainedVarianceRatio: Double? = nil, principalComponentId: Coder::Coder.Text<Int64>? = nil) {
            self.cumulativeExplainedVarianceRatio = cumulativeExplainedVarianceRatio
            self.explainedVariance = explainedVariance
            self.explainedVarianceRatio = explainedVarianceRatio
            self.principalComponentId = principalComponentId
        }
    }
}
