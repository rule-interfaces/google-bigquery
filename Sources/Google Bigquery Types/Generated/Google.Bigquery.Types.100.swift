public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JsonOptions: Hashable, Sendable, JSON.Coded {
        public var encoding: String?

        public init(encoding: String? = nil) {
            self.encoding = encoding
        }
    }
}
