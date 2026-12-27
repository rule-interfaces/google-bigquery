public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SystemVariables: Hashable, Sendable, JSON.Coded {
        public var types: [String: Google.Bigquery.StandardSqlDataType]?
        public var values: [String: JSON]?

        public init(types: [String: Google.Bigquery.StandardSqlDataType]? = nil, values: [String: JSON]? = nil) {
            self.types = types
            self.values = values
        }
    }
}
