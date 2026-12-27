import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformColumn: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("transformSql")
        public var transformSql: String?
        public var type: Google.Bigquery.StandardSqlDataType?

        public init(name: String? = nil, transformSql: String? = nil, type: Google.Bigquery.StandardSqlDataType? = nil) {
            self.name = name
            self.transformSql = transformSql
            self.type = type
        }
    }
}
