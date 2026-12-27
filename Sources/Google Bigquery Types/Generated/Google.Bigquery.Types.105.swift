public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Binding: Hashable, Sendable, JSON.Coded {
        public var condition: Google.Bigquery.Expr?
        public var members: [String]?
        public var role: String?

        public init(condition: Google.Bigquery.Expr? = nil, members: [String]? = nil, role: String? = nil) {
            self.condition = condition
            self.members = members
            self.role = role
        }
    }
}
