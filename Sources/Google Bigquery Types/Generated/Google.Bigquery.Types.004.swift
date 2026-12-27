import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobReference: Hashable, Sendable, JSON.Coded {
        @Named("jobId")
        public var jobId: String?
        public var location: String?
        @Named("projectId")
        public var projectId: String?

        public init(jobId: String? = nil, location: String? = nil, projectId: String? = nil) {
            self.jobId = jobId
            self.location = location
            self.projectId = projectId
        }
    }
}
