public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Clustering: Hashable, Sendable, JSON.Coded {
        public var fields: [String]?

        public init(fields: [String]? = nil) {
            self.fields = fields
        }
    }
}
