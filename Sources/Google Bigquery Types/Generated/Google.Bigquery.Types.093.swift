public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntHparamSearchSpace: Hashable, Sendable, JSON.Coded {
        public var candidates: Google.Bigquery.IntCandidates?
        public var range: Google.Bigquery.IntRange?

        public init(candidates: Google.Bigquery.IntCandidates? = nil, range: Google.Bigquery.IntRange? = nil) {
            self.candidates = candidates
            self.range = range
        }
    }
}
