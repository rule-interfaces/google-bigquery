import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobStatus: Hashable, Sendable, JSON.Coded {
        @Named("errorResult")
        public var errorResult: Google.Bigquery.ErrorProto?
        public var errors: [Google.Bigquery.ErrorProto]?
        public var state: String?

        public init(errorResult: Google.Bigquery.ErrorProto? = nil, errors: [Google.Bigquery.ErrorProto]? = nil, state: String? = nil) {
            self.errorResult = errorResult
            self.errors = errors
            self.state = state
        }
    }
}
