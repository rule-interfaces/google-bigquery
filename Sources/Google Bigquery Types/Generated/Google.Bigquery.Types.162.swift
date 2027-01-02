import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusteringMetrics: Hashable, Sendable, JSON.Coded {
        public var clusters: [Google.Bigquery.Cluster]?
        @Named("daviesBouldinIndex")
        public var daviesBouldinIndex: Google.ProtocolBuffers.Floating?
        @Named("meanSquaredDistance")
        public var meanSquaredDistance: Google.ProtocolBuffers.Floating?

        public init(clusters: [Google.Bigquery.Cluster]? = nil, daviesBouldinIndex: Google.ProtocolBuffers.Floating? = nil, meanSquaredDistance: Google.ProtocolBuffers.Floating? = nil) {
            self.clusters = clusters
            self.daviesBouldinIndex = daviesBouldinIndex
            self.meanSquaredDistance = meanSquaredDistance
        }
    }
}
