public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StringHparamSearchSpace: Hashable, Sendable, JSON.Coded {
        public var candidates: [String]?

        public init(candidates: [String]? = nil) {
            self.candidates = candidates
        }
    }
}
