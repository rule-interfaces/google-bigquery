public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cluster: Hashable, Sendable, JSON.Coded {
        @Named("centroidId")
        public var centroidId: Coder::Coder.Text<Int64>?
        public var count: Coder::Coder.Text<Int64>?
        @Named("featureValues")
        public var featureValues: [Google.Bigquery.FeatureValue]?

        public init(centroidId: Coder::Coder.Text<Int64>? = nil, count: Coder::Coder.Text<Int64>? = nil, featureValues: [Google.Bigquery.FeatureValue]? = nil) {
            self.centroidId = centroidId
            self.count = count
            self.featureValues = featureValues
        }
    }
}
