public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrainingRun: Hashable, Sendable, JSON.Coded {
        @Named("classLevelGlobalExplanations")
        public var classLevelGlobalExplanations: [Google.Bigquery.GlobalExplanation]?
        @Named("dataSplitResult")
        public var dataSplitResult: Google.Bigquery.DataSplitResult?
        @Named("evaluationMetrics")
        public var evaluationMetrics: Google.Bigquery.EvaluationMetrics?
        @Named("modelLevelGlobalExplanation")
        public var modelLevelGlobalExplanation: Google.Bigquery.GlobalExplanation?
        public var results: [Google.Bigquery.IterationResult]?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("trainingOptions")
        public var trainingOptions: Google.Bigquery.TrainingOptions?
        @Named("trainingStartTime")
        public var trainingStartTime: Coder::Coder.Text<Int64>?
        @Named("vertexAiModelId")
        public var vertexAiModelId: String?
        @Named("vertexAiModelVersion")
        public var vertexAiModelVersion: String?

        @inline(never)
        public init(
            classLevelGlobalExplanations: [Google.Bigquery.GlobalExplanation]? = nil,
            dataSplitResult: Google.Bigquery.DataSplitResult? = nil,
            evaluationMetrics: Google.Bigquery.EvaluationMetrics? = nil,
            modelLevelGlobalExplanation: Google.Bigquery.GlobalExplanation? = nil,
            results: [Google.Bigquery.IterationResult]? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            trainingOptions: Google.Bigquery.TrainingOptions? = nil,
            trainingStartTime: Coder::Coder.Text<Int64>? = nil,
            vertexAiModelId: String? = nil,
            vertexAiModelVersion: String? = nil
        ) {
            self.classLevelGlobalExplanations = classLevelGlobalExplanations
            self.dataSplitResult = dataSplitResult
            self.evaluationMetrics = evaluationMetrics
            self.modelLevelGlobalExplanation = modelLevelGlobalExplanation
            self.results = results
            self.startTime = startTime
            self.trainingOptions = trainingOptions
            self.trainingStartTime = trainingStartTime
            self.vertexAiModelId = vertexAiModelId
            self.vertexAiModelVersion = vertexAiModelVersion
        }
    }
}
