import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartitionSkew: Hashable, Sendable, JSON.Coded {
        @Named("skewSources")
        public var skewSources: [Google.Bigquery.SkewSource]?

        public init(skewSources: [Google.Bigquery.SkewSource]? = nil) {
            self.skewSources = skewSources
        }
    }
}
