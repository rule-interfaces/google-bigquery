public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntArrayHparamSearchSpace: Hashable, Sendable, JSON.Coded {
        public var candidates: [Google.Bigquery.IntArray]?

        public init(candidates: [Google.Bigquery.IntArray]? = nil) {
            self.candidates = candidates
        }
    }
}
