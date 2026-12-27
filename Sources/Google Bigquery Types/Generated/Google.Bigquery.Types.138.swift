import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultiClassClassificationMetrics: Hashable, Sendable, JSON.Coded {
        @Named("aggregateClassificationMetrics")
        public var aggregateClassificationMetrics: Google.Bigquery.AggregateClassificationMetrics?
        @Named("confusionMatrixList")
        public var confusionMatrixList: [Google.Bigquery.ConfusionMatrix]?

        public init(aggregateClassificationMetrics: Google.Bigquery.AggregateClassificationMetrics? = nil, confusionMatrixList: [Google.Bigquery.ConfusionMatrix]? = nil) {
            self.aggregateClassificationMetrics = aggregateClassificationMetrics
            self.confusionMatrixList = confusionMatrixList
        }
    }
}
