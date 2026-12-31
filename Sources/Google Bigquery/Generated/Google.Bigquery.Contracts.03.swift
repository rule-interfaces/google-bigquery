import Coder_Macros
public import Form
public import Form_Macros
public import Google_Bigquery_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleBigqueryContracts.API.Projects.Jobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resumable: Resumable.Interface, Sendable {
        public protocol Interface {
            func create(
                projectId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Request.CreateQuery,
                _ headers: GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Request.CreateHeaders,
                _ request: GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Request.Create
            ) async throws(Google.Bigquery.Failure) -> HTTP.Reply.Message<GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Reply.CreateHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Resumable: HTTP.Interface {}

extension GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "resumable/upload/bigquery/v2/projects"
        \.projectId
        "jobs"
        HTTP.Query.Pair("uploadType", "resumable")
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Request.CreateQuery.self)
        HTTP.Header.record(GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Request.CreateHeaders.self)
        HTTP.Body.json(GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Reply.CreateHeaders>, HTTP.Reply.Nothing>,
            Google.Bigquery.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Reply.CreateHeaders.self), HTTP.Reply.Nothing()), or: Google.Bigquery.Failure.refusal)
    }
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Resumable {
    public enum Request {}
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xUploadContentType: String?
        public var xUploadContentLength: Int64?

        public init(xUploadContentType: String? = nil, xUploadContentLength: Int64? = nil) {
            self.xUploadContentType = xUploadContentType
            self.xUploadContentLength = xUploadContentLength
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var configuration: Google.Bigquery.JobConfiguration?
        public var etag: String?
        public var id: String?
        @Named("jobCreationReason")
        public var jobCreationReason: Google.Bigquery.JobCreationReason?
        @Named("jobReference")
        public var jobReference: Google.Bigquery.JobReference?
        public var kind: String?
        public var principalSubject: String?
        @Named("selfLink")
        public var selfLink: String?
        public var statistics: Google.Bigquery.JobStatistics?
        public var status: Google.Bigquery.JobStatus?
        public var userEmail: String?

        @inline(never)
        public init(
            configuration: Google.Bigquery.JobConfiguration? = nil,
            etag: String? = nil,
            id: String? = nil,
            jobCreationReason: Google.Bigquery.JobCreationReason? = nil,
            jobReference: Google.Bigquery.JobReference? = nil,
            kind: String? = nil,
            principalSubject: String? = nil,
            selfLink: String? = nil,
            statistics: Google.Bigquery.JobStatistics? = nil,
            status: Google.Bigquery.JobStatus? = nil,
            userEmail: String? = nil
        ) {
            self.configuration = configuration
            self.etag = etag
            self.id = id
            self.jobCreationReason = jobCreationReason
            self.jobReference = jobReference
            self.kind = kind
            self.principalSubject = principalSubject
            self.selfLink = selfLink
            self.statistics = statistics
            self.status = status
            self.userEmail = userEmail
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Resumable {
    public enum Reply {}
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var location: String

        public init(location: String) {
            self.location = location
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Request.CreateHeaders {
    public static var names: [String] { ["X-Upload-Content-Type", "X-Upload-Content-Length"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xUploadContentType: values.xUploadContentType, xUploadContentLength: values.xUploadContentLength)
    }

    public var values: Values { .init(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Upload-Content-Type")
        public var xUploadContentType: String?
        @Named("X-Upload-Content-Length")
        public var xUploadContentLength: Int64?

        public init(xUploadContentType: String? = nil, xUploadContentLength: Int64? = nil) {
            self.xUploadContentType = xUploadContentType
            self.xUploadContentLength = xUploadContentLength
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String

        public init(location: String) {
            self.location = location
        }
    }
}
