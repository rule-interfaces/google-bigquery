public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadQueryStatistics: Hashable, Sendable, JSON.Coded {
        @Named("badRecords")
        public var badRecords: Coder::Coder.Text<Int64>?
        @Named("bytesTransferred")
        public var bytesTransferred: Coder::Coder.Text<Int64>?
        @Named("inputFileBytes")
        public var inputFileBytes: Coder::Coder.Text<Int64>?
        @Named("inputFiles")
        public var inputFiles: Coder::Coder.Text<Int64>?
        @Named("outputBytes")
        public var outputBytes: Coder::Coder.Text<Int64>?
        @Named("outputRows")
        public var outputRows: Coder::Coder.Text<Int64>?

        public init(
            badRecords: Coder::Coder.Text<Int64>? = nil,
            bytesTransferred: Coder::Coder.Text<Int64>? = nil,
            inputFileBytes: Coder::Coder.Text<Int64>? = nil,
            inputFiles: Coder::Coder.Text<Int64>? = nil,
            outputBytes: Coder::Coder.Text<Int64>? = nil,
            outputRows: Coder::Coder.Text<Int64>? = nil
        ) {
            self.badRecords = badRecords
            self.bytesTransferred = bytesTransferred
            self.inputFileBytes = inputFileBytes
            self.inputFiles = inputFiles
            self.outputBytes = outputBytes
            self.outputRows = outputRows
        }
    }
}
