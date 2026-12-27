import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoredColumnsUsage: Hashable, Sendable, JSON.Coded {
        @Named("baseTable")
        public var baseTable: Google.Bigquery.TableReference?
        @Named("isQueryAccelerated")
        public var isQueryAccelerated: Bool?
        @Named("storedColumnsUnusedReasons")
        public var storedColumnsUnusedReasons: [Google.Bigquery.StoredColumnsUnusedReason]?

        public init(baseTable: Google.Bigquery.TableReference? = nil, isQueryAccelerated: Bool? = nil, storedColumnsUnusedReasons: [Google.Bigquery.StoredColumnsUnusedReason]? = nil) {
            self.baseTable = baseTable
            self.isQueryAccelerated = isQueryAccelerated
            self.storedColumnsUnusedReasons = storedColumnsUnusedReasons
        }
    }
}
