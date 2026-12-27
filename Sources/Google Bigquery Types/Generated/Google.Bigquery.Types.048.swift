public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimePartitioning: Hashable, Sendable, JSON.Coded {
        @Named("expirationMs")
        public var expirationMs: Coder::Coder.Text<Int64>?
        public var field: String?
        @Named("requirePartitionFilter")
        public var requirePartitionFilter: Bool?
        public var type: String?

        public init(expirationMs: Coder::Coder.Text<Int64>? = nil, field: String? = nil, requirePartitionFilter: Bool? = nil, type: String? = nil) {
            self.expirationMs = expirationMs
            self.field = field
            self.requirePartitionFilter = requirePartitionFilter
            self.type = type
        }
    }
}
