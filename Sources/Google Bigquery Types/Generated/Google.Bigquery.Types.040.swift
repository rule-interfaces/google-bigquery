public import Coder
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RangePartitioning: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var range: Google.Bigquery.RangePartitioning.Range?

        public init(field: String? = nil, range: Google.Bigquery.RangePartitioning.Range? = nil) {
            self.field = field
            self.range = range
        }
    }
}

extension Google.Bigquery.RangePartitioning {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Range: Hashable, Sendable, JSON.Coded {
        public var end: Coder::Coder.Text<Int64>?
        public var interval: Coder::Coder.Text<Int64>?
        public var start: Coder::Coder.Text<Int64>?

        public init(end: Coder::Coder.Text<Int64>? = nil, interval: Coder::Coder.Text<Int64>? = nil, start: Coder::Coder.Text<Int64>? = nil) {
            self.end = end
            self.interval = interval
            self.start = start
        }
    }
}
