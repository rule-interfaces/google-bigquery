public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQueryResultsResponse: Hashable, Sendable, JSON.Coded {
        @Named("cacheHit")
        public var cacheHit: Bool?
        public var errors: [Google.Bigquery.ErrorProto]?
        public var etag: String?
        @Named("jobComplete")
        public var jobComplete: Bool?
        @Named("jobReference")
        public var jobReference: Google.Bigquery.JobReference?
        public var kind: String?
        @Named("numDmlAffectedRows")
        public var numDmlAffectedRows: Coder::Coder.Text<Int64>?
        @Named("pageToken")
        public var pageToken: String?
        public var rows: [Google.Bigquery.TableRow]?
        public var schema: Google.Bigquery.TableSchema?
        @Named("totalBytesProcessed")
        public var totalBytesProcessed: Coder::Coder.Text<Int64>?
        @Named("totalRows")
        public var totalRows: Coder::Coder.Text<UInt64>?

        public init(
            cacheHit: Bool? = nil,
            errors: [Google.Bigquery.ErrorProto]? = nil,
            etag: String? = nil,
            jobComplete: Bool? = nil,
            jobReference: Google.Bigquery.JobReference? = nil,
            kind: String? = nil,
            numDmlAffectedRows: Coder::Coder.Text<Int64>? = nil,
            pageToken: String? = nil,
            rows: [Google.Bigquery.TableRow]? = nil,
            schema: Google.Bigquery.TableSchema? = nil,
            totalBytesProcessed: Coder::Coder.Text<Int64>? = nil,
            totalRows: Coder::Coder.Text<UInt64>? = nil
        ) {
            self.cacheHit = cacheHit
            self.errors = errors
            self.etag = etag
            self.jobComplete = jobComplete
            self.jobReference = jobReference
            self.kind = kind
            self.numDmlAffectedRows = numDmlAffectedRows
            self.pageToken = pageToken
            self.rows = rows
            self.schema = schema
            self.totalBytesProcessed = totalBytesProcessed
            self.totalRows = totalRows
        }
    }
}
