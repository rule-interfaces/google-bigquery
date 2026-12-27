public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RangeValue: Hashable, Sendable, JSON.Coded {
        public var end: Google.Bigquery.Indirect<Google.Bigquery.QueryParameterValue>?
        public var start: Google.Bigquery.Indirect<Google.Bigquery.QueryParameterValue>?

        public init(end: Google.Bigquery.Indirect<Google.Bigquery.QueryParameterValue>? = nil, start: Google.Bigquery.Indirect<Google.Bigquery.QueryParameterValue>? = nil) {
            self.end = end
            self.start = start
        }
    }
}
