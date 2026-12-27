public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Streamingbuffer: Hashable, Sendable, JSON.Coded {
        @Named("estimatedBytes")
        public var estimatedBytes: Coder::Coder.Text<UInt64>?
        @Named("estimatedRows")
        public var estimatedRows: Coder::Coder.Text<UInt64>?
        @Named("oldestEntryTime")
        public var oldestEntryTime: Coder::Coder.Text<UInt64>?

        public init(estimatedBytes: Coder::Coder.Text<UInt64>? = nil, estimatedRows: Coder::Coder.Text<UInt64>? = nil, oldestEntryTime: Coder::Coder.Text<UInt64>? = nil) {
            self.estimatedBytes = estimatedBytes
            self.estimatedRows = estimatedRows
            self.oldestEntryTime = oldestEntryTime
        }
    }
}
