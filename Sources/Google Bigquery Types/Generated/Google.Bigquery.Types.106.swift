public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForeignViewDefinition: Hashable, Sendable, JSON.Coded {
        public var dialect: String?
        public var query: String?

        public init(dialect: String? = nil, query: String? = nil) {
            self.dialect = dialect
            self.query = query
        }
    }
}
