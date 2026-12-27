import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelDefinition: Hashable, Sendable, JSON.Coded {
        @Named("modelOptions")
        public var modelOptions: Google.Bigquery.ModelDefinition.ModelOptions?
        @Named("trainingRuns")
        public var trainingRuns: [Google.Bigquery.BqmlTrainingRun]?

        public init(modelOptions: Google.Bigquery.ModelDefinition.ModelOptions? = nil, trainingRuns: [Google.Bigquery.BqmlTrainingRun]? = nil) {
            self.modelOptions = modelOptions
            self.trainingRuns = trainingRuns
        }
    }
}

extension Google.Bigquery.ModelDefinition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelOptions: Hashable, Sendable, JSON.Coded {
        public var labels: [String]?
        @Named("lossType")
        public var lossType: String?
        @Named("modelType")
        public var modelType: String?

        public init(labels: [String]? = nil, lossType: String? = nil, modelType: String? = nil) {
            self.labels = labels
            self.lossType = lossType
            self.modelType = modelType
        }
    }
}
