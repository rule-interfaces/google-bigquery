public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BqmlIterationResult: Hashable, Sendable, JSON.Coded {
        @Named("durationMs")
        public var durationMs: Coder::Coder.Text<Int64>?
        @Named("evalLoss")
        public var evalLoss: Google.ProtocolBuffers.Floating?
        public var index: Int32?
        @Named("learnRate")
        public var learnRate: Google.ProtocolBuffers.Floating?
        @Named("trainingLoss")
        public var trainingLoss: Google.ProtocolBuffers.Floating?

        public init(
            durationMs: Coder::Coder.Text<Int64>? = nil,
            evalLoss: Google.ProtocolBuffers.Floating? = nil,
            index: Int32? = nil,
            learnRate: Google.ProtocolBuffers.Floating? = nil,
            trainingLoss: Google.ProtocolBuffers.Floating? = nil
        ) {
            self.durationMs = durationMs
            self.evalLoss = evalLoss
            self.index = index
            self.learnRate = learnRate
            self.trainingLoss = trainingLoss
        }
    }
}
