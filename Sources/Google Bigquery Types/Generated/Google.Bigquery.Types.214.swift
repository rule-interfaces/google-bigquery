public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenAiFunctionErrorStats: Hashable, Sendable, JSON.Coded {
        public var errors: [String]?
        @Named("numFailedRows")
        public var numFailedRows: Coder::Coder.Text<Int64>?

        public init(errors: [String]? = nil, numFailedRows: Coder::Coder.Text<Int64>? = nil) {
            self.errors = errors
            self.numFailedRows = numFailedRows
        }
    }
}
