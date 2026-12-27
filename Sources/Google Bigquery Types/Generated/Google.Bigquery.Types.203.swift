import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfusionMatrix: Hashable, Sendable, JSON.Coded {
        @Named("confidenceThreshold")
        public var confidenceThreshold: Double?
        public var rows: [Google.Bigquery.Row]?

        public init(confidenceThreshold: Double? = nil, rows: [Google.Bigquery.Row]? = nil) {
            self.confidenceThreshold = confidenceThreshold
            self.rows = rows
        }
    }
}
