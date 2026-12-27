import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BinaryClassificationMetrics: Hashable, Sendable, JSON.Coded {
        @Named("aggregateClassificationMetrics")
        public var aggregateClassificationMetrics: Google.Bigquery.AggregateClassificationMetrics?
        @Named("binaryConfusionMatrixList")
        public var binaryConfusionMatrixList: [Google.Bigquery.BinaryConfusionMatrix]?
        @Named("negativeLabel")
        public var negativeLabel: String?
        @Named("positiveLabel")
        public var positiveLabel: String?

        public init(
            aggregateClassificationMetrics: Google.Bigquery.AggregateClassificationMetrics? = nil,
            binaryConfusionMatrixList: [Google.Bigquery.BinaryConfusionMatrix]? = nil,
            negativeLabel: String? = nil,
            positiveLabel: String? = nil
        ) {
            self.aggregateClassificationMetrics = aggregateClassificationMetrics
            self.binaryConfusionMatrixList = binaryConfusionMatrixList
            self.negativeLabel = negativeLabel
            self.positiveLabel = positiveLabel
        }
    }
}
