import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusteringMetrics: Hashable, Sendable, JSON.Coded {
        public var clusters: [Google.Bigquery.Cluster]?
        @Named("daviesBouldinIndex")
        public var daviesBouldinIndex: Double?
        @Named("meanSquaredDistance")
        public var meanSquaredDistance: Double?

        public init(clusters: [Google.Bigquery.Cluster]? = nil, daviesBouldinIndex: Double? = nil, meanSquaredDistance: Double? = nil) {
            self.clusters = clusters
            self.daviesBouldinIndex = daviesBouldinIndex
            self.meanSquaredDistance = meanSquaredDistance
        }
    }
}
