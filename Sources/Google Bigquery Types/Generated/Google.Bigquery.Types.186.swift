public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenAiErrorStats: Hashable, Sendable, JSON.Coded {
        public var errors: [String]?

        public init(errors: [String]? = nil) {
            self.errors = errors
        }
    }
}
