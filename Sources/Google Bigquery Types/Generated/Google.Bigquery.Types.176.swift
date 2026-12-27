public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BqmlIterationResult: Hashable, Sendable, JSON.Coded {
        @Named("durationMs")
        public var durationMs: Coder::Coder.Text<Int64>?
        @Named("evalLoss")
        public var evalLoss: Double?
        public var index: Int32?
        @Named("learnRate")
        public var learnRate: Double?
        @Named("trainingLoss")
        public var trainingLoss: Double?

        public init(durationMs: Coder::Coder.Text<Int64>? = nil, evalLoss: Double? = nil, index: Int32? = nil, learnRate: Double? = nil, trainingLoss: Double? = nil) {
            self.durationMs = durationMs
            self.evalLoss = evalLoss
            self.index = index
            self.learnRate = learnRate
            self.trainingLoss = trainingLoss
        }
    }
}
