import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArimaFittingMetrics: Hashable, Sendable, JSON.Coded {
        public var aic: Google.ProtocolBuffers.Floating?
        @Named("logLikelihood")
        public var logLikelihood: Google.ProtocolBuffers.Floating?
        public var variance: Google.ProtocolBuffers.Floating?

        public init(aic: Google.ProtocolBuffers.Floating? = nil, logLikelihood: Google.ProtocolBuffers.Floating? = nil, variance: Google.ProtocolBuffers.Floating? = nil) {
            self.aic = aic
            self.logLikelihood = logLikelihood
            self.variance = variance
        }
    }
}
