public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterInfo: Hashable, Sendable, JSON.Coded {
        @Named("centroidId")
        public var centroidId: Coder::Coder.Text<Int64>?
        @Named("clusterRadius")
        public var clusterRadius: Double?
        @Named("clusterSize")
        public var clusterSize: Coder::Coder.Text<Int64>?

        public init(centroidId: Coder::Coder.Text<Int64>? = nil, clusterRadius: Double? = nil, clusterSize: Coder::Coder.Text<Int64>? = nil) {
            self.centroidId = centroidId
            self.clusterRadius = clusterRadius
            self.clusterSize = clusterSize
        }
    }
}
