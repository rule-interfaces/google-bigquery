public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkewSource: Hashable, Sendable, JSON.Coded {
        @Named("outputBytesMax")
        public var outputBytesMax: Coder::Coder.Text<Int64>?
        @Named("outputBytesMedian")
        public var outputBytesMedian: Coder::Coder.Text<Int64>?
        @Named("outputBytesP95")
        public var outputBytesP95: Coder::Coder.Text<Int64>?
        @Named("stageId")
        public var stageId: Coder::Coder.Text<Int64>?

        public init(
            outputBytesMax: Coder::Coder.Text<Int64>? = nil,
            outputBytesMedian: Coder::Coder.Text<Int64>? = nil,
            outputBytesP95: Coder::Coder.Text<Int64>? = nil,
            stageId: Coder::Coder.Text<Int64>? = nil
        ) {
            self.outputBytesMax = outputBytesMax
            self.outputBytesMedian = outputBytesMedian
            self.outputBytesP95 = outputBytesP95
            self.stageId = stageId
        }
    }
}
