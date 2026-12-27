public import Coder
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CategoryCount: Hashable, Sendable, JSON.Coded {
        public var category: String?
        public var count: Coder::Coder.Text<Int64>?

        public init(category: String? = nil, count: Coder::Coder.Text<Int64>? = nil) {
            self.category = category
            self.count = count
        }
    }
}
