public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HparamTuningTrial: Hashable, Sendable, JSON.Coded {
        @Named("endTimeMs")
        public var endTimeMs: Coder::Coder.Text<Int64>?
        @Named("errorMessage")
        public var errorMessage: String?
        @Named("evalLoss")
        public var evalLoss: Google.ProtocolBuffers.Floating?
        @Named("evaluationMetrics")
        public var evaluationMetrics: Google.Bigquery.EvaluationMetrics?
        @Named("hparamTuningEvaluationMetrics")
        public var hparamTuningEvaluationMetrics: Google.Bigquery.EvaluationMetrics?
        public var hparams: Google.Bigquery.TrainingOptions?
        @Named("startTimeMs")
        public var startTimeMs: Coder::Coder.Text<Int64>?
        public var status: Google.Bigquery.HparamTuningTrial.Status?
        @Named("trainingLoss")
        public var trainingLoss: Google.ProtocolBuffers.Floating?
        @Named("trialId")
        public var trialId: Coder::Coder.Text<Int64>?

        @inline(never)
        public init(
            endTimeMs: Coder::Coder.Text<Int64>? = nil,
            errorMessage: String? = nil,
            evalLoss: Google.ProtocolBuffers.Floating? = nil,
            evaluationMetrics: Google.Bigquery.EvaluationMetrics? = nil,
            hparamTuningEvaluationMetrics: Google.Bigquery.EvaluationMetrics? = nil,
            hparams: Google.Bigquery.TrainingOptions? = nil,
            startTimeMs: Coder::Coder.Text<Int64>? = nil,
            status: Google.Bigquery.HparamTuningTrial.Status? = nil,
            trainingLoss: Google.ProtocolBuffers.Floating? = nil,
            trialId: Coder::Coder.Text<Int64>? = nil
        ) {
            self.endTimeMs = endTimeMs
            self.errorMessage = errorMessage
            self.evalLoss = evalLoss
            self.evaluationMetrics = evaluationMetrics
            self.hparamTuningEvaluationMetrics = hparamTuningEvaluationMetrics
            self.hparams = hparams
            self.startTimeMs = startTimeMs
            self.status = status
            self.trainingLoss = trainingLoss
            self.trialId = trialId
        }
    }
}

extension Google.Bigquery.HparamTuningTrial.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TRIAL_STATUS_UNSPECIFIED": .trialStatusUnspecified
            case "NOT_STARTED": .notStarted
            case "RUNNING": .running
            case "SUCCEEDED": .succeeded
            case "FAILED": .failed
            case "INFEASIBLE": .infeasible
            case "STOPPED_EARLY": .stoppedEarly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trialStatusUnspecified: "TRIAL_STATUS_UNSPECIFIED"
        case .notStarted: "NOT_STARTED"
        case .running: "RUNNING"
        case .succeeded: "SUCCEEDED"
        case .failed: "FAILED"
        case .infeasible: "INFEASIBLE"
        case .stoppedEarly: "STOPPED_EARLY"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.HparamTuningTrial {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trialStatusUnspecified
        case notStarted
        case running
        case succeeded
        case failed
        case infeasible
        case stoppedEarly
        case other(String)
    }
}
