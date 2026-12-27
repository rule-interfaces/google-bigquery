public import Coder
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArimaOrder: Hashable, Sendable, JSON.Coded {
        public var d: Coder::Coder.Text<Int64>?
        public var p: Coder::Coder.Text<Int64>?
        public var q: Coder::Coder.Text<Int64>?

        public init(d: Coder::Coder.Text<Int64>? = nil, p: Coder::Coder.Text<Int64>? = nil, q: Coder::Coder.Text<Int64>? = nil) {
            self.d = d
            self.p = p
            self.q = q
        }
    }
}
