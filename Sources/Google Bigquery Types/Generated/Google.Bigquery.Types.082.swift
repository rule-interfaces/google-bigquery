public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobStatistics5: Hashable, Sendable, JSON.Coded {
        @Named("copiedLogicalBytes")
        public var copiedLogicalBytes: Coder::Coder.Text<Int64>?
        @Named("copiedRows")
        public var copiedRows: Coder::Coder.Text<Int64>?
        @Named("remoteDestinationRegion")
        public var remoteDestinationRegion: String?

        public init(copiedLogicalBytes: Coder::Coder.Text<Int64>? = nil, copiedRows: Coder::Coder.Text<Int64>? = nil, remoteDestinationRegion: String? = nil) {
            self.copiedLogicalBytes = copiedLogicalBytes
            self.copiedRows = copiedRows
            self.remoteDestinationRegion = remoteDestinationRegion
        }
    }
}
