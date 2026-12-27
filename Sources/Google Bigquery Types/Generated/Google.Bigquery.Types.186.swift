import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregateClassificationMetrics: Hashable, Sendable, JSON.Coded {
        public var accuracy: Double?
        @Named("f1Score")
        public var f1Score: Double?
        @Named("logLoss")
        public var logLoss: Double?
        public var precision: Double?
        public var recall: Double?
        @Named("rocAuc")
        public var rocAuc: Double?
        public var threshold: Double?

        public init(accuracy: Double? = nil, f1Score: Double? = nil, logLoss: Double? = nil, precision: Double? = nil, recall: Double? = nil, rocAuc: Double? = nil, threshold: Double? = nil) {
            self.accuracy = accuracy
            self.f1Score = f1Score
            self.logLoss = logLoss
            self.precision = precision
            self.recall = recall
            self.rocAuc = rocAuc
            self.threshold = threshold
        }
    }
}
