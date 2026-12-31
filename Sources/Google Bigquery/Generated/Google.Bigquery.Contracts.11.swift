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
public import JSON
public import JSON_Macros

extension GoogleBigqueryContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Queries: Queries.Interface, Sendable {
        public protocol Interface {
            func get(
                projectId: String,
                jobId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Queries.Request.GetQuery
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.GetQueryResultsResponse
            func create(
                projectId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Queries.Request.CreateQuery,
                _ request: GoogleBigqueryContracts.API.Projects.Queries.Request.Create
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.QueryResponse
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Queries: HTTP.Interface {}

extension GoogleBigqueryContracts.API.Projects.Queries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bigquery/v2/projects"
        \.projectId
        "queries"
        \.jobId
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Queries.Request.GetQuery.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Queries.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bigquery/v2/projects"
        \.projectId
        "queries"
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Queries.Request.CreateQuery.self)
        HTTP.Body.json(GoogleBigqueryContracts.API.Projects.Queries.Request.Create.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Queries {
    public enum Request {}
}

extension GoogleBigqueryContracts.API.Projects.Queries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("formatOptions.timestampOutputFormat")
        public var formatOptionsTimestampOutputFormat: GoogleBigqueryContracts.API.Projects.Queries.Request.GetQuery.FormatOptionsTimestampOutputFormat?
        @Named("formatOptions.useInt64Timestamp")
        public var formatOptionsUseInt64Timestamp: Bool?
        public var location: String?
        @Named("maxResults")
        public var maxResults: UInt32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("startIndex")
        public var startIndex: Coder::Coder.Text<UInt64>?
        @Named("timeoutMs")
        public var timeoutMs: UInt32?
        public var fields: String?

        public init(
            formatOptionsTimestampOutputFormat: GoogleBigqueryContracts.API.Projects.Queries.Request.GetQuery.FormatOptionsTimestampOutputFormat? = nil,
            formatOptionsUseInt64Timestamp: Bool? = nil,
            location: String? = nil,
            maxResults: UInt32? = nil,
            pageToken: String? = nil,
            startIndex: Coder::Coder.Text<UInt64>? = nil,
            timeoutMs: UInt32? = nil,
            fields: String? = nil
        ) {
            self.formatOptionsTimestampOutputFormat = formatOptionsTimestampOutputFormat
            self.formatOptionsUseInt64Timestamp = formatOptionsUseInt64Timestamp
            self.location = location
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.startIndex = startIndex
            self.timeoutMs = timeoutMs
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Queries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Queries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var query: String
        @Named("arrowSerializationOptions")
        public var arrowSerializationOptions: Google.Bigquery.ArrowSerializationOptions?
        @Named("connectionProperties")
        public var connectionProperties: [Google.Bigquery.ConnectionProperty]?
        public var continuous: Bool?
        @Named("createSession")
        public var createSession: Bool?
        @Named("defaultDataset")
        public var defaultDataset: Google.Bigquery.DatasetReference?
        @Named("destinationEncryptionConfiguration")
        public var destinationEncryptionConfiguration: Google.Bigquery.EncryptionConfiguration?
        @Named("dryRun")
        public var dryRun: Bool?
        @Named("formatOptions")
        public var formatOptions: Google.Bigquery.DataFormatOptions?
        @Named("jobCreationMode")
        public var jobCreationMode: GoogleBigqueryContracts.API.Projects.Queries.Request.Create.JobCreationMode?
        @Named("jobTimeoutMs")
        public var jobTimeoutMs: Coder::Coder.Text<Int64>?
        public var kind: String?
        public var labels: [String: String]?
        public var location: String?
        @Named("maxResults")
        public var maxResults: UInt32?
        @Named("maxSlots")
        public var maxSlots: Int32?
        @Named("maximumBytesBilled")
        public var maximumBytesBilled: Coder::Coder.Text<Int64>?
        @Named("parameterMode")
        public var parameterMode: String?
        @Named("preserveNulls")
        public var preserveNulls: Bool?
        @Named("queryParameters")
        public var queryParameters: [Google.Bigquery.QueryParameter]?
        @Named("queryResultsFormat")
        public var queryResultsFormat: GoogleBigqueryContracts.API.Projects.Queries.Request.Create.QueryResultsFormat?
        @Named("requestId")
        public var requestId: String?
        public var reservation: String?
        @Named("secureContext")
        public var secureContext: Google.Bigquery.SecureContext?
        @Named("timeoutMs")
        public var timeoutMs: UInt32?
        @Named("useLegacySql")
        public var useLegacySql: Bool?
        @Named("useQueryCache")
        public var useQueryCache: Bool?
        @Named("writeIncrementalResults")
        public var writeIncrementalResults: Bool?

        public init(
            query: String,
            arrowSerializationOptions: Google.Bigquery.ArrowSerializationOptions? = nil,
            connectionProperties: [Google.Bigquery.ConnectionProperty]? = nil,
            continuous: Bool? = nil,
            createSession: Bool? = nil,
            defaultDataset: Google.Bigquery.DatasetReference? = nil,
            destinationEncryptionConfiguration: Google.Bigquery.EncryptionConfiguration? = nil,
            dryRun: Bool? = nil,
            formatOptions: Google.Bigquery.DataFormatOptions? = nil,
            jobCreationMode: GoogleBigqueryContracts.API.Projects.Queries.Request.Create.JobCreationMode? = nil,
            jobTimeoutMs: Coder::Coder.Text<Int64>? = nil,
            kind: String? = nil,
            labels: [String: String]? = nil,
            location: String? = nil,
            maxResults: UInt32? = nil,
            maxSlots: Int32? = nil,
            maximumBytesBilled: Coder::Coder.Text<Int64>? = nil,
            parameterMode: String? = nil,
            preserveNulls: Bool? = nil,
            queryParameters: [Google.Bigquery.QueryParameter]? = nil,
            queryResultsFormat: GoogleBigqueryContracts.API.Projects.Queries.Request.Create.QueryResultsFormat? = nil,
            requestId: String? = nil,
            reservation: String? = nil,
            secureContext: Google.Bigquery.SecureContext? = nil,
            timeoutMs: UInt32? = nil,
            useLegacySql: Bool? = nil,
            useQueryCache: Bool? = nil,
            writeIncrementalResults: Bool? = nil
        ) {
            self.query = query
            self.arrowSerializationOptions = arrowSerializationOptions
            self.connectionProperties = connectionProperties
            self.continuous = continuous
            self.createSession = createSession
            self.defaultDataset = defaultDataset
            self.destinationEncryptionConfiguration = destinationEncryptionConfiguration
            self.dryRun = dryRun
            self.formatOptions = formatOptions
            self.jobCreationMode = jobCreationMode
            self.jobTimeoutMs = jobTimeoutMs
            self.kind = kind
            self.labels = labels
            self.location = location
            self.maxResults = maxResults
            self.maxSlots = maxSlots
            self.maximumBytesBilled = maximumBytesBilled
            self.parameterMode = parameterMode
            self.preserveNulls = preserveNulls
            self.queryParameters = queryParameters
            self.queryResultsFormat = queryResultsFormat
            self.requestId = requestId
            self.reservation = reservation
            self.secureContext = secureContext
            self.timeoutMs = timeoutMs
            self.useLegacySql = useLegacySql
            self.useQueryCache = useQueryCache
            self.writeIncrementalResults = writeIncrementalResults
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Queries.Request.GetQuery.FormatOptionsTimestampOutputFormat {
    public var description: String { rawValue }
}

extension GoogleBigqueryContracts.API.Projects.Queries.Request.GetQuery {
    public enum FormatOptionsTimestampOutputFormat: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case timestampOutputFormatUnspecified = "TIMESTAMP_OUTPUT_FORMAT_UNSPECIFIED"
        case float64 = "FLOAT64"
        case int64 = "INT64"
        case iso8601String = "ISO8601_STRING"
    }
}

extension GoogleBigqueryContracts.API.Projects.Queries.Request.Create.JobCreationMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "JOB_CREATION_MODE_UNSPECIFIED": .jobCreationModeUnspecified
            case "JOB_CREATION_REQUIRED": .jobCreationRequired
            case "JOB_CREATION_OPTIONAL": .jobCreationOptional
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .jobCreationModeUnspecified: "JOB_CREATION_MODE_UNSPECIFIED"
        case .jobCreationRequired: "JOB_CREATION_REQUIRED"
        case .jobCreationOptional: "JOB_CREATION_OPTIONAL"
        case .other(let value): value
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Queries.Request.Create.QueryResultsFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "QUERY_RESULTS_FORMAT_UNSPECIFIED": .queryResultsFormatUnspecified
            case "STRUCT_ENCODING": .structEncoding
            case "ARROW": .arrow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queryResultsFormatUnspecified: "QUERY_RESULTS_FORMAT_UNSPECIFIED"
        case .structEncoding: "STRUCT_ENCODING"
        case .arrow: "ARROW"
        case .other(let value): value
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Queries.Request.Create {
    public enum JobCreationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case jobCreationModeUnspecified
        case jobCreationRequired
        case jobCreationOptional
        case other(String)
    }
}

extension GoogleBigqueryContracts.API.Projects.Queries.Request.Create {
    public enum QueryResultsFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queryResultsFormatUnspecified
        case structEncoding
        case arrow
        case other(String)
    }
}
