public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardSqlTableType: Hashable, Sendable, JSON.Coded {
        public var columns: [Google.Bigquery.StandardSqlField]?

        public init(columns: [Google.Bigquery.StandardSqlField]? = nil) {
            self.columns = columns
        }
    }
}
