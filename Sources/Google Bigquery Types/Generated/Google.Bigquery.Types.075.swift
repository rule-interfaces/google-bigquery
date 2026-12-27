public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryResponse: Hashable, Sendable, JSON.Coded {
        @Named("arrowRecordBatch")
        public var arrowRecordBatch: Google.Bigquery.ArrowRecordBatch?
        @Named("arrowSchema")
        public var arrowSchema: Google.Bigquery.ArrowSchema?
        @Named("cacheHit")
        public var cacheHit: Bool?
        @Named("creationTime")
        public var creationTime: Coder::Coder.Text<Int64>?
        @Named("dmlStats")
        public var dmlStats: Google.Bigquery.DmlStatistics?
        @Named("endTime")
        public var endTime: Coder::Coder.Text<Int64>?
        public var errors: [Google.Bigquery.ErrorProto]?
        @Named("jobComplete")
        public var jobComplete: Bool?
        @Named("jobCreationReason")
        public var jobCreationReason: Google.Bigquery.JobCreationReason?
        @Named("jobReference")
        public var jobReference: Google.Bigquery.JobReference?
        public var kind: String?
        public var location: String?
        @Named("numDmlAffectedRows")
        public var numDmlAffectedRows: Coder::Coder.Text<Int64>?
        @Named("pageRowCount")
        public var pageRowCount: Coder::Coder.Text<Int64>?
        @Named("pageToken")
        public var pageToken: String?
        @Named("queryId")
        public var queryId: String?
        public var rows: [Google.Bigquery.TableRow]?
        public var schema: Google.Bigquery.TableSchema?
        @Named("sessionInfo")
        public var sessionInfo: Google.Bigquery.SessionInfo?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<Int64>?
        @Named("statementType")
        public var statementType: String?
        @Named("totalBytesBilled")
        public var totalBytesBilled: Coder::Coder.Text<Int64>?
        @Named("totalBytesProcessed")
        public var totalBytesProcessed: Coder::Coder.Text<Int64>?
        @Named("totalRows")
        public var totalRows: Coder::Coder.Text<UInt64>?
        @Named("totalSlotMs")
        public var totalSlotMs: Coder::Coder.Text<Int64>?

        public init(
            arrowRecordBatch: Google.Bigquery.ArrowRecordBatch? = nil,
            arrowSchema: Google.Bigquery.ArrowSchema? = nil,
            cacheHit: Bool? = nil,
            creationTime: Coder::Coder.Text<Int64>? = nil,
            dmlStats: Google.Bigquery.DmlStatistics? = nil,
            endTime: Coder::Coder.Text<Int64>? = nil,
            errors: [Google.Bigquery.ErrorProto]? = nil,
            jobComplete: Bool? = nil,
            jobCreationReason: Google.Bigquery.JobCreationReason? = nil,
            jobReference: Google.Bigquery.JobReference? = nil,
            kind: String? = nil,
            location: String? = nil,
            numDmlAffectedRows: Coder::Coder.Text<Int64>? = nil,
            pageRowCount: Coder::Coder.Text<Int64>? = nil,
            pageToken: String? = nil,
            queryId: String? = nil,
            rows: [Google.Bigquery.TableRow]? = nil,
            schema: Google.Bigquery.TableSchema? = nil,
            sessionInfo: Google.Bigquery.SessionInfo? = nil,
            startTime: Coder::Coder.Text<Int64>? = nil,
            statementType: String? = nil,
            totalBytesBilled: Coder::Coder.Text<Int64>? = nil,
            totalBytesProcessed: Coder::Coder.Text<Int64>? = nil,
            totalRows: Coder::Coder.Text<UInt64>? = nil,
            totalSlotMs: Coder::Coder.Text<Int64>? = nil
        ) {
            self.arrowRecordBatch = arrowRecordBatch
            self.arrowSchema = arrowSchema
            self.cacheHit = cacheHit
            self.creationTime = creationTime
            self.dmlStats = dmlStats
            self.endTime = endTime
            self.errors = errors
            self.jobComplete = jobComplete
            self.jobCreationReason = jobCreationReason
            self.jobReference = jobReference
            self.kind = kind
            self.location = location
            self.numDmlAffectedRows = numDmlAffectedRows
            self.pageRowCount = pageRowCount
            self.pageToken = pageToken
            self.queryId = queryId
            self.rows = rows
            self.schema = schema
            self.sessionInfo = sessionInfo
            self.startTime = startTime
            self.statementType = statementType
            self.totalBytesBilled = totalBytesBilled
            self.totalBytesProcessed = totalBytesProcessed
            self.totalRows = totalRows
            self.totalSlotMs = totalSlotMs
        }
    }
}
