public import Coder
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntRange: Hashable, Sendable, JSON.Coded {
        public var max: Coder::Coder.Text<Int64>?
        public var min: Coder::Coder.Text<Int64>?

        public init(max: Coder::Coder.Text<Int64>? = nil, min: Coder::Coder.Text<Int64>? = nil) {
            self.max = max
            self.min = min
        }
    }
}
