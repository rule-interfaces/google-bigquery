import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorSearchIndexingStats: Hashable, Sendable, JSON.Coded {
        @Named("baseTable")
        public var baseTable: Google.Bigquery.TableReference?
        @Named("indexName")
        public var indexName: String?

        public init(baseTable: Google.Bigquery.TableReference? = nil, indexName: String? = nil) {
            self.baseTable = baseTable
            self.indexName = indexName
        }
    }
}
