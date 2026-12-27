import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetadataCacheStatistics: Hashable, Sendable, JSON.Coded {
        @Named("tableMetadataCacheUsage")
        public var tableMetadataCacheUsage: [Google.Bigquery.TableMetadataCacheUsage]?

        public init(tableMetadataCacheUsage: [Google.Bigquery.TableMetadataCacheUsage]? = nil) {
            self.tableMetadataCacheUsage = tableMetadataCacheUsage
        }
    }
}
