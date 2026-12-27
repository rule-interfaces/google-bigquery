import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegressionMetrics: Hashable, Sendable, JSON.Coded {
        @Named("meanAbsoluteError")
        public var meanAbsoluteError: Double?
        @Named("meanSquaredError")
        public var meanSquaredError: Double?
        @Named("meanSquaredLogError")
        public var meanSquaredLogError: Double?
        @Named("medianAbsoluteError")
        public var medianAbsoluteError: Double?
        @Named("rSquared")
        public var rSquared: Double?

        public init(meanAbsoluteError: Double? = nil, meanSquaredError: Double? = nil, meanSquaredLogError: Double? = nil, medianAbsoluteError: Double? = nil, rSquared: Double? = nil) {
            self.meanAbsoluteError = meanAbsoluteError
            self.meanSquaredError = meanSquaredError
            self.meanSquaredLogError = meanSquaredLogError
            self.medianAbsoluteError = medianAbsoluteError
            self.rSquared = rSquared
        }
    }
}
