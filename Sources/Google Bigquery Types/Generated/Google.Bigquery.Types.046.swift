import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartitioningDefinition: Hashable, Sendable, JSON.Coded {
        @Named("partitionedColumn")
        public var partitionedColumn: [Google.Bigquery.PartitionedColumn]?

        public init(partitionedColumn: [Google.Bigquery.PartitionedColumn]? = nil) {
            self.partitionedColumn = partitionedColumn
        }
    }
}
