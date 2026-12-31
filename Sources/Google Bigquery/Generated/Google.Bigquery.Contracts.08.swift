public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import Google_Bigquery_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Data: Data.Interface, Sendable {
        public protocol Interface {
            func list(
                projectId: String,
                datasetId: String,
                tableId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Data.Request.ListQuery
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.TableDataList
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Data: HTTP.Interface {}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Data.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "tables"
        \.tableId
        "data"
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Tables.Data.Request.ListQuery.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Data {
    public enum Request {}
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Data.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("formatOptions.timestampOutputFormat")
        public var formatOptionsTimestampOutputFormat: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Data.Request.ListQuery.FormatOptionsTimestampOutputFormat?
        @Named("formatOptions.useInt64Timestamp")
        public var formatOptionsUseInt64Timestamp: Bool?
        @Named("maxResults")
        public var maxResults: UInt32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("selectedFields")
        public var selectedFields: String?
        @Named("startIndex")
        public var startIndex: Coder::Coder.Text<UInt64>?
        public var fields: String?

        public init(
            formatOptionsTimestampOutputFormat: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Data.Request.ListQuery.FormatOptionsTimestampOutputFormat? = nil,
            formatOptionsUseInt64Timestamp: Bool? = nil,
            maxResults: UInt32? = nil,
            pageToken: String? = nil,
            selectedFields: String? = nil,
            startIndex: Coder::Coder.Text<UInt64>? = nil,
            fields: String? = nil
        ) {
            self.formatOptionsTimestampOutputFormat = formatOptionsTimestampOutputFormat
            self.formatOptionsUseInt64Timestamp = formatOptionsUseInt64Timestamp
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.selectedFields = selectedFields
            self.startIndex = startIndex
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Data.Request.ListQuery.FormatOptionsTimestampOutputFormat {
    public var description: String { rawValue }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Data.Request.ListQuery {
    public enum FormatOptionsTimestampOutputFormat: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case timestampOutputFormatUnspecified = "TIMESTAMP_OUTPUT_FORMAT_UNSPECIFIED"
        case float64 = "FLOAT64"
        case int64 = "INT64"
        case iso8601String = "ISO8601_STRING"
    }
}
