import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoutineReference: Hashable, Sendable, JSON.Coded {
        @Named("datasetId")
        public var datasetId: String?
        @Named("projectId")
        public var projectId: String?
        @Named("routineId")
        public var routineId: String?

        public init(datasetId: String? = nil, projectId: String? = nil, routineId: String? = nil) {
            self.datasetId = datasetId
            self.projectId = projectId
            self.routineId = routineId
        }
    }
}
