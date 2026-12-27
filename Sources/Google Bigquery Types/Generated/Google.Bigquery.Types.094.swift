public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DoubleHparamSearchSpace: Hashable, Sendable, JSON.Coded {
        public var candidates: Google.Bigquery.DoubleCandidates?
        public var range: Google.Bigquery.DoubleRange?

        public init(candidates: Google.Bigquery.DoubleCandidates? = nil, range: Google.Bigquery.DoubleRange? = nil) {
            self.candidates = candidates
            self.range = range
        }
    }
}
