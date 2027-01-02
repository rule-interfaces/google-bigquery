import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArimaCoefficients: Hashable, Sendable, JSON.Coded {
        @Named("autoRegressiveCoefficients")
        public var autoRegressiveCoefficients: [Google.ProtocolBuffers.Floating]?
        @Named("interceptCoefficient")
        public var interceptCoefficient: Google.ProtocolBuffers.Floating?
        @Named("movingAverageCoefficients")
        public var movingAverageCoefficients: [Google.ProtocolBuffers.Floating]?

        public init(
            autoRegressiveCoefficients: [Google.ProtocolBuffers.Floating]? = nil,
            interceptCoefficient: Google.ProtocolBuffers.Floating? = nil,
            movingAverageCoefficients: [Google.ProtocolBuffers.Floating]? = nil
        ) {
            self.autoRegressiveCoefficients = autoRegressiveCoefficients
            self.interceptCoefficient = interceptCoefficient
            self.movingAverageCoefficients = movingAverageCoefficients
        }
    }
}
