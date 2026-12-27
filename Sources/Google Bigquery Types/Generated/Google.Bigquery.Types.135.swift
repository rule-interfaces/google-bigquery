public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportDataStatistics: Hashable, Sendable, JSON.Coded {
        @Named("fileCount")
        public var fileCount: Coder::Coder.Text<Int64>?
        @Named("rowCount")
        public var rowCount: Coder::Coder.Text<Int64>?

        public init(fileCount: Coder::Coder.Text<Int64>? = nil, rowCount: Coder::Coder.Text<Int64>? = nil) {
            self.fileCount = fileCount
            self.rowCount = rowCount
        }
    }
}
