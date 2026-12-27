public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardSqlStructType: Hashable, Sendable, JSON.Coded {
        public var fields: [Google.Bigquery.StandardSqlField]?

        public init(fields: [Google.Bigquery.StandardSqlField]? = nil) {
            self.fields = fields
        }
    }
}
