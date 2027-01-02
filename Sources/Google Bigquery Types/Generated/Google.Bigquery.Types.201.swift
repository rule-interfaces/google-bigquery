public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BinaryConfusionMatrix: Hashable, Sendable, JSON.Coded {
        public var accuracy: Google.ProtocolBuffers.Floating?
        @Named("f1Score")
        public var f1Score: Google.ProtocolBuffers.Floating?
        @Named("falseNegatives")
        public var falseNegatives: Coder::Coder.Text<Int64>?
        @Named("falsePositives")
        public var falsePositives: Coder::Coder.Text<Int64>?
        @Named("positiveClassThreshold")
        public var positiveClassThreshold: Google.ProtocolBuffers.Floating?
        public var precision: Google.ProtocolBuffers.Floating?
        public var recall: Google.ProtocolBuffers.Floating?
        @Named("trueNegatives")
        public var trueNegatives: Coder::Coder.Text<Int64>?
        @Named("truePositives")
        public var truePositives: Coder::Coder.Text<Int64>?

        public init(
            accuracy: Google.ProtocolBuffers.Floating? = nil,
            f1Score: Google.ProtocolBuffers.Floating? = nil,
            falseNegatives: Coder::Coder.Text<Int64>? = nil,
            falsePositives: Coder::Coder.Text<Int64>? = nil,
            positiveClassThreshold: Google.ProtocolBuffers.Floating? = nil,
            precision: Google.ProtocolBuffers.Floating? = nil,
            recall: Google.ProtocolBuffers.Floating? = nil,
            trueNegatives: Coder::Coder.Text<Int64>? = nil,
            truePositives: Coder::Coder.Text<Int64>? = nil
        ) {
            self.accuracy = accuracy
            self.f1Score = f1Score
            self.falseNegatives = falseNegatives
            self.falsePositives = falsePositives
            self.positiveClassThreshold = positiveClassThreshold
            self.precision = precision
            self.recall = recall
            self.trueNegatives = trueNegatives
            self.truePositives = truePositives
        }
    }
}
