public import Coder
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntCandidates: Hashable, Sendable, JSON.Coded {
        public var candidates: [Coder::Coder.Text<Int64>]?

        public init(candidates: [Coder::Coder.Text<Int64>]? = nil) {
            self.candidates = candidates
        }
    }
}
