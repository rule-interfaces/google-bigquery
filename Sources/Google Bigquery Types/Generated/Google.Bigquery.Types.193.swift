public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExplainQueryStep: Hashable, Sendable, JSON.Coded {
        public var kind: String?
        public var substeps: [String]?

        public init(kind: String? = nil, substeps: [String]? = nil) {
            self.kind = kind
            self.substeps = substeps
        }
    }
}
