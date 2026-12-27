public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartitionedColumn: Hashable, Sendable, JSON.Coded {
        public var field: String?

        public init(field: String? = nil) {
            self.field = field
        }
    }
}
