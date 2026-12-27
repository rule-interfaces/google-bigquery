import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HivePartitioningOptions: Hashable, Sendable, JSON.Coded {
        public var fields: [String]?
        public var mode: String?
        @Named("requirePartitionFilter")
        public var requirePartitionFilter: Bool?
        @Named("sourceUriPrefix")
        public var sourceUriPrefix: String?

        public init(fields: [String]? = nil, mode: String? = nil, requirePartitionFilter: Bool? = nil, sourceUriPrefix: String? = nil) {
            self.fields = fields
            self.mode = mode
            self.requirePartitionFilter = requirePartitionFilter
            self.sourceUriPrefix = sourceUriPrefix
        }
    }
}
