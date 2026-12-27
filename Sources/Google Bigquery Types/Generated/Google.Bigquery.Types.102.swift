public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BqmlTrainingRun: Hashable, Sendable, JSON.Coded {
        @Named("iterationResults")
        public var iterationResults: [Google.Bigquery.BqmlIterationResult]?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: String?
        @Named("trainingOptions")
        public var trainingOptions: Google.Bigquery.BqmlTrainingRun.TrainingOptions?

        public init(
            iterationResults: [Google.Bigquery.BqmlIterationResult]? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: String? = nil,
            trainingOptions: Google.Bigquery.BqmlTrainingRun.TrainingOptions? = nil
        ) {
            self.iterationResults = iterationResults
            self.startTime = startTime
            self.state = state
            self.trainingOptions = trainingOptions
        }
    }
}

extension Google.Bigquery.BqmlTrainingRun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrainingOptions: Hashable, Sendable, JSON.Coded {
        @Named("earlyStop")
        public var earlyStop: Bool?
        @Named("l1Reg")
        public var l1Reg: Double?
        @Named("l2Reg")
        public var l2Reg: Double?
        @Named("learnRate")
        public var learnRate: Double?
        @Named("learnRateStrategy")
        public var learnRateStrategy: String?
        @Named("lineSearchInitLearnRate")
        public var lineSearchInitLearnRate: Double?
        @Named("maxIteration")
        public var maxIteration: Coder::Coder.Text<Int64>?
        @Named("minRelProgress")
        public var minRelProgress: Double?
        @Named("warmStart")
        public var warmStart: Bool?

        public init(
            earlyStop: Bool? = nil,
            l1Reg: Double? = nil,
            l2Reg: Double? = nil,
            learnRate: Double? = nil,
            learnRateStrategy: String? = nil,
            lineSearchInitLearnRate: Double? = nil,
            maxIteration: Coder::Coder.Text<Int64>? = nil,
            minRelProgress: Double? = nil,
            warmStart: Bool? = nil
        ) {
            self.earlyStop = earlyStop
            self.l1Reg = l1Reg
            self.l2Reg = l2Reg
            self.learnRate = learnRate
            self.learnRateStrategy = learnRateStrategy
            self.lineSearchInitLearnRate = lineSearchInitLearnRate
            self.maxIteration = maxIteration
            self.minRelProgress = minRelProgress
            self.warmStart = warmStart
        }
    }
}
