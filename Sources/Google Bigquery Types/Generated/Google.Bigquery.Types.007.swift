public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobCancelResponse: Hashable, Sendable, JSON.Coded {
        public var job: Google.Bigquery.Indirect<Google.Bigquery.Job>?
        public var kind: String?

        public init(job: Google.Bigquery.Indirect<Google.Bigquery.Job>? = nil, kind: String? = nil) {
            self.job = job
            self.kind = kind
        }
    }
}
