public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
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
        public var l1Reg: Google.ProtocolBuffers.Floating?
        @Named("l2Reg")
        public var l2Reg: Google.ProtocolBuffers.Floating?
        @Named("learnRate")
        public var learnRate: Google.ProtocolBuffers.Floating?
        @Named("learnRateStrategy")
        public var learnRateStrategy: String?
        @Named("lineSearchInitLearnRate")
        public var lineSearchInitLearnRate: Google.ProtocolBuffers.Floating?
        @Named("maxIteration")
        public var maxIteration: Coder::Coder.Text<Int64>?
        @Named("minRelProgress")
        public var minRelProgress: Google.ProtocolBuffers.Floating?
        @Named("warmStart")
        public var warmStart: Bool?

        public init(
            earlyStop: Bool? = nil,
            l1Reg: Google.ProtocolBuffers.Floating? = nil,
            l2Reg: Google.ProtocolBuffers.Floating? = nil,
            learnRate: Google.ProtocolBuffers.Floating? = nil,
            learnRateStrategy: String? = nil,
            lineSearchInitLearnRate: Google.ProtocolBuffers.Floating? = nil,
            maxIteration: Coder::Coder.Text<Int64>? = nil,
            minRelProgress: Google.ProtocolBuffers.Floating? = nil,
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
