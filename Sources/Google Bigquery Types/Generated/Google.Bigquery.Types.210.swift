import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArimaCoefficients: Hashable, Sendable, JSON.Coded {
        @Named("autoRegressiveCoefficients")
        public var autoRegressiveCoefficients: [Double]?
        @Named("interceptCoefficient")
        public var interceptCoefficient: Double?
        @Named("movingAverageCoefficients")
        public var movingAverageCoefficients: [Double]?

        public init(autoRegressiveCoefficients: [Double]? = nil, interceptCoefficient: Double? = nil, movingAverageCoefficients: [Double]? = nil) {
            self.autoRegressiveCoefficients = autoRegressiveCoefficients
            self.interceptCoefficient = interceptCoefficient
            self.movingAverageCoefficients = movingAverageCoefficients
        }
    }
}
