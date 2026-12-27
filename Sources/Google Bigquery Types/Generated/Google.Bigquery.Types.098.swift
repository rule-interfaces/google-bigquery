public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleSheetsOptions: Hashable, Sendable, JSON.Coded {
        public var range: String?
        @Named("skipLeadingRows")
        public var skipLeadingRows: Coder::Coder.Text<Int64>?

        public init(range: String? = nil, skipLeadingRows: Coder::Coder.Text<Int64>? = nil) {
            self.range = range
            self.skipLeadingRows = skipLeadingRows
        }
    }
}
