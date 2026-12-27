public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableDataList: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var kind: String?
        @Named("pageToken")
        public var pageToken: String?
        public var rows: [Google.Bigquery.TableRow]?
        @Named("totalRows")
        public var totalRows: Coder::Coder.Text<Int64>?

        public init(etag: String? = nil, kind: String? = nil, pageToken: String? = nil, rows: [Google.Bigquery.TableRow]? = nil, totalRows: Coder::Coder.Text<Int64>? = nil) {
            self.etag = etag
            self.kind = kind
            self.pageToken = pageToken
            self.rows = rows
            self.totalRows = totalRows
        }
    }
}
