public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrincipalComponentInfo: Hashable, Sendable, JSON.Coded {
        @Named("cumulativeExplainedVarianceRatio")
        public var cumulativeExplainedVarianceRatio: Google.ProtocolBuffers.Floating?
        @Named("explainedVariance")
        public var explainedVariance: Google.ProtocolBuffers.Floating?
        @Named("explainedVarianceRatio")
        public var explainedVarianceRatio: Google.ProtocolBuffers.Floating?
        @Named("principalComponentId")
        public var principalComponentId: Coder::Coder.Text<Int64>?

        public init(
            cumulativeExplainedVarianceRatio: Google.ProtocolBuffers.Floating? = nil,
            explainedVariance: Google.ProtocolBuffers.Floating? = nil,
            explainedVarianceRatio: Google.ProtocolBuffers.Floating? = nil,
            principalComponentId: Coder::Coder.Text<Int64>? = nil
        ) {
            self.cumulativeExplainedVarianceRatio = cumulativeExplainedVarianceRatio
            self.explainedVariance = explainedVariance
            self.explainedVarianceRatio = explainedVarianceRatio
            self.principalComponentId = principalComponentId
        }
    }
}
