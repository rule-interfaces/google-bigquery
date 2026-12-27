public import Coder
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntArray: Hashable, Sendable, JSON.Coded {
        public var elements: [Coder::Coder.Text<Int64>]?

        public init(elements: [Coder::Coder.Text<Int64>]? = nil) {
            self.elements = elements
        }
    }
}
