public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DoubleCandidates: Hashable, Sendable, JSON.Coded {
        public var candidates: [Double]?

        public init(candidates: [Double]? = nil) {
            self.candidates = candidates
        }
    }
}
