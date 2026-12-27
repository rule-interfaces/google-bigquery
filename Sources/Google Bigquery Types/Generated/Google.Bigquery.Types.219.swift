import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Row: Hashable, Sendable, JSON.Coded {
        @Named("actualLabel")
        public var actualLabel: String?
        public var entries: [Google.Bigquery.Entry]?

        public init(actualLabel: String? = nil, entries: [Google.Bigquery.Entry]? = nil) {
            self.actualLabel = actualLabel
            self.entries = entries
        }
    }
}
