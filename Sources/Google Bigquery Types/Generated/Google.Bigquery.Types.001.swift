import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Job: Hashable, Sendable, JSON.Coded {
        public var configuration: Google.Bigquery.JobConfiguration?
        public var etag: String?
        public var id: String?
        @Named("jobCreationReason")
        public var jobCreationReason: Google.Bigquery.JobCreationReason?
        @Named("jobReference")
        public var jobReference: Google.Bigquery.JobReference?
        public var kind: String?
        public var principalSubject: String?
        @Named("selfLink")
        public var selfLink: String?
        public var statistics: Google.Bigquery.JobStatistics?
        public var status: Google.Bigquery.JobStatus?
        public var userEmail: String?

        @inline(never)
        public init(
            configuration: Google.Bigquery.JobConfiguration? = nil,
            etag: String? = nil,
            id: String? = nil,
            jobCreationReason: Google.Bigquery.JobCreationReason? = nil,
            jobReference: Google.Bigquery.JobReference? = nil,
            kind: String? = nil,
            principalSubject: String? = nil,
            selfLink: String? = nil,
            statistics: Google.Bigquery.JobStatistics? = nil,
            status: Google.Bigquery.JobStatus? = nil,
            userEmail: String? = nil
        ) {
            self.configuration = configuration
            self.etag = etag
            self.id = id
            self.jobCreationReason = jobCreationReason
            self.jobReference = jobReference
            self.kind = kind
            self.principalSubject = principalSubject
            self.selfLink = selfLink
            self.statistics = statistics
            self.status = status
            self.userEmail = userEmail
        }
    }
}
