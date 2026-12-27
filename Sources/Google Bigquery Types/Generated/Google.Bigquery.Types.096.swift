import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluationMetrics: Hashable, Sendable, JSON.Coded {
        @Named("arimaForecastingMetrics")
        public var arimaForecastingMetrics: Google.Bigquery.ArimaForecastingMetrics?
        @Named("binaryClassificationMetrics")
        public var binaryClassificationMetrics: Google.Bigquery.BinaryClassificationMetrics?
        @Named("clusteringMetrics")
        public var clusteringMetrics: Google.Bigquery.ClusteringMetrics?
        @Named("dimensionalityReductionMetrics")
        public var dimensionalityReductionMetrics: Google.Bigquery.DimensionalityReductionMetrics?
        @Named("multiClassClassificationMetrics")
        public var multiClassClassificationMetrics: Google.Bigquery.MultiClassClassificationMetrics?
        @Named("rankingMetrics")
        public var rankingMetrics: Google.Bigquery.RankingMetrics?
        @Named("regressionMetrics")
        public var regressionMetrics: Google.Bigquery.RegressionMetrics?

        public init(
            arimaForecastingMetrics: Google.Bigquery.ArimaForecastingMetrics? = nil,
            binaryClassificationMetrics: Google.Bigquery.BinaryClassificationMetrics? = nil,
            clusteringMetrics: Google.Bigquery.ClusteringMetrics? = nil,
            dimensionalityReductionMetrics: Google.Bigquery.DimensionalityReductionMetrics? = nil,
            multiClassClassificationMetrics: Google.Bigquery.MultiClassClassificationMetrics? = nil,
            rankingMetrics: Google.Bigquery.RankingMetrics? = nil,
            regressionMetrics: Google.Bigquery.RegressionMetrics? = nil
        ) {
            self.arimaForecastingMetrics = arimaForecastingMetrics
            self.binaryClassificationMetrics = binaryClassificationMetrics
            self.clusteringMetrics = clusteringMetrics
            self.dimensionalityReductionMetrics = dimensionalityReductionMetrics
            self.multiClassClassificationMetrics = multiClassClassificationMetrics
            self.rankingMetrics = rankingMetrics
            self.regressionMetrics = regressionMetrics
        }
    }
}
