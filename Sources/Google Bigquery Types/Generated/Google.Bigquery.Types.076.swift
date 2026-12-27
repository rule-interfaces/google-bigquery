public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetServiceAccountResponse: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var kind: String?

        public init(email: String? = nil, kind: String? = nil) {
            self.email = email
            self.kind = kind
        }
    }
}
