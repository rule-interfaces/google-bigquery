import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegressionMetrics: Hashable, Sendable, JSON.Coded {
        @Named("meanAbsoluteError")
        public var meanAbsoluteError: Google.ProtocolBuffers.Floating?
        @Named("meanSquaredError")
        public var meanSquaredError: Google.ProtocolBuffers.Floating?
        @Named("meanSquaredLogError")
        public var meanSquaredLogError: Google.ProtocolBuffers.Floating?
        @Named("medianAbsoluteError")
        public var medianAbsoluteError: Google.ProtocolBuffers.Floating?
        @Named("rSquared")
        public var rSquared: Google.ProtocolBuffers.Floating?

        public init(
            meanAbsoluteError: Google.ProtocolBuffers.Floating? = nil,
            meanSquaredError: Google.ProtocolBuffers.Floating? = nil,
            meanSquaredLogError: Google.ProtocolBuffers.Floating? = nil,
            medianAbsoluteError: Google.ProtocolBuffers.Floating? = nil,
            rSquared: Google.ProtocolBuffers.Floating? = nil
        ) {
            self.meanAbsoluteError = meanAbsoluteError
            self.meanSquaredError = meanSquaredError
            self.meanSquaredLogError = meanSquaredLogError
            self.medianAbsoluteError = medianAbsoluteError
            self.rSquared = rSquared
        }
    }
}
