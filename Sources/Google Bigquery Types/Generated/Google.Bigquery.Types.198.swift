import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArimaFittingMetrics: Hashable, Sendable, JSON.Coded {
        public var aic: Double?
        @Named("logLikelihood")
        public var logLikelihood: Double?
        public var variance: Double?

        public init(aic: Double? = nil, logLikelihood: Double? = nil, variance: Double? = nil) {
            self.aic = aic
            self.logLikelihood = logLikelihood
            self.variance = variance
        }
    }
}
