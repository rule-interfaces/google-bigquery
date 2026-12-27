public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HighCardinalityJoin: Hashable, Sendable, JSON.Coded {
        @Named("leftRows")
        public var leftRows: Coder::Coder.Text<Int64>?
        @Named("outputRows")
        public var outputRows: Coder::Coder.Text<Int64>?
        @Named("rightRows")
        public var rightRows: Coder::Coder.Text<Int64>?
        @Named("stepIndex")
        public var stepIndex: Int32?

        public init(leftRows: Coder::Coder.Text<Int64>? = nil, outputRows: Coder::Coder.Text<Int64>? = nil, rightRows: Coder::Coder.Text<Int64>? = nil, stepIndex: Int32? = nil) {
            self.leftRows = leftRows
            self.outputRows = outputRows
            self.rightRows = rightRows
            self.stepIndex = stepIndex
        }
    }
}
