import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelReference: Hashable, Sendable, JSON.Coded {
        @Named("datasetId")
        public var datasetId: String?
        @Named("modelId")
        public var modelId: String?
        @Named("projectId")
        public var projectId: String?

        public init(datasetId: String? = nil, modelId: String? = nil, projectId: String? = nil) {
            self.datasetId = datasetId
            self.modelId = modelId
            self.projectId = projectId
        }
    }
}
