import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableChangeInsight: Hashable, Sendable, JSON.Coded {
        @Named("metadataCacheNotUsedButUsedPreviously")
        public var metadataCacheNotUsedButUsedPreviously: Bool?
        @Named("metadataCacheStalenessInsight")
        public var metadataCacheStalenessInsight: Google.Bigquery.MetadataCacheStalenessInsight?
        @Named("tableReference")
        public var tableReference: Google.Bigquery.TableReference?

        public init(
            metadataCacheNotUsedButUsedPreviously: Bool? = nil,
            metadataCacheStalenessInsight: Google.Bigquery.MetadataCacheStalenessInsight? = nil,
            tableReference: Google.Bigquery.TableReference? = nil
        ) {
            self.metadataCacheNotUsedButUsedPreviously = metadataCacheNotUsedButUsedPreviously
            self.metadataCacheStalenessInsight = metadataCacheStalenessInsight
            self.tableReference = tableReference
        }
    }
}
