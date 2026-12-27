import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SparkLoggingInfo: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String?
        @Named("resourceType")
        public var resourceType: String?

        public init(projectId: String? = nil, resourceType: String? = nil) {
            self.projectId = projectId
            self.resourceType = resourceType
        }
    }
}
