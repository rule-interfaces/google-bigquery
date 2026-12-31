import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobList: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var jobs: [Google.Bigquery.JobList.Jobs]?
        public var kind: String?
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var unreachable: [String]?

        public init(etag: String? = nil, jobs: [Google.Bigquery.JobList.Jobs]? = nil, kind: String? = nil, nextPageToken: String? = nil, unreachable: [String]? = nil) {
            self.etag = etag
            self.jobs = jobs
            self.kind = kind
            self.nextPageToken = nextPageToken
            self.unreachable = unreachable
        }
    }
}

extension Google.Bigquery.JobList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Jobs: Hashable, Sendable, JSON.Coded {
        public var configuration: Google.Bigquery.JobConfiguration?
        @Named("errorResult")
        public var errorResult: Google.Bigquery.ErrorProto?
        public var id: String?
        @Named("jobReference")
        public var jobReference: Google.Bigquery.JobReference?
        public var kind: String?
        public var principalSubject: String?
        public var state: String?
        public var statistics: Google.Bigquery.JobStatistics?
        public var status: Google.Bigquery.JobStatus?
        public var userEmail: String?

        @inline(never)
        public init(
            configuration: Google.Bigquery.JobConfiguration? = nil,
            errorResult: Google.Bigquery.ErrorProto? = nil,
            id: String? = nil,
            jobReference: Google.Bigquery.JobReference? = nil,
            kind: String? = nil,
            principalSubject: String? = nil,
            state: String? = nil,
            statistics: Google.Bigquery.JobStatistics? = nil,
            status: Google.Bigquery.JobStatus? = nil,
            userEmail: String? = nil
        ) {
            self.configuration = configuration
            self.errorResult = errorResult
            self.id = id
            self.jobReference = jobReference
            self.kind = kind
            self.principalSubject = principalSubject
            self.state = state
            self.statistics = statistics
            self.status = status
            self.userEmail = userEmail
        }
    }
}
