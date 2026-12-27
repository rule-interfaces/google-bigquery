public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BinaryConfusionMatrix: Hashable, Sendable, JSON.Coded {
        public var accuracy: Double?
        @Named("f1Score")
        public var f1Score: Double?
        @Named("falseNegatives")
        public var falseNegatives: Coder::Coder.Text<Int64>?
        @Named("falsePositives")
        public var falsePositives: Coder::Coder.Text<Int64>?
        @Named("positiveClassThreshold")
        public var positiveClassThreshold: Double?
        public var precision: Double?
        public var recall: Double?
        @Named("trueNegatives")
        public var trueNegatives: Coder::Coder.Text<Int64>?
        @Named("truePositives")
        public var truePositives: Coder::Coder.Text<Int64>?

        public init(
            accuracy: Double? = nil,
            f1Score: Double? = nil,
            falseNegatives: Coder::Coder.Text<Int64>? = nil,
            falsePositives: Coder::Coder.Text<Int64>? = nil,
            positiveClassThreshold: Double? = nil,
            precision: Double? = nil,
            recall: Double? = nil,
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
