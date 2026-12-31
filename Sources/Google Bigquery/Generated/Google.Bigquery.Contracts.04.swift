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
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            var upload: GoogleBigqueryContracts.API.Projects.Jobs.Upload { get }
            var metadata: GoogleBigqueryContracts.API.Projects.Jobs.Metadata { get }
            var resumable: GoogleBigqueryContracts.API.Projects.Jobs.Resumable { get }
            func cancel(
                projectId: String,
                jobId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Jobs.Request.CancelQuery
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.JobCancelResponse
            func get(projectId: String, jobId: String, _ query: GoogleBigqueryContracts.API.Projects.Jobs.Request.GetQuery) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Job
            func list(projectId: String, _ query: GoogleBigqueryContracts.API.Projects.Jobs.Request.ListQuery) async throws(Google.Bigquery.Failure) -> Google.Bigquery.JobList
            func create(
                projectId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Jobs.Request.CreateQuery,
                _ request: GoogleBigqueryContracts.API.Projects.Jobs.Request.Create
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Job
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Jobs: HTTP.Interface {}

extension GoogleBigqueryContracts.API.Projects.Jobs.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bigquery/v2/projects"
        \.projectId
        "jobs"
        \.jobId
        "cancel"
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Jobs.Request.CancelQuery.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bigquery/v2/projects"
        \.projectId
        "jobs"
        \.jobId
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Jobs.Request.GetQuery.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Jobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bigquery/v2/projects"
        \.projectId
        "jobs"
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Jobs.Request.ListQuery.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bigquery/v2/projects"
        \.projectId
        "jobs"
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Jobs.Request.CreateQuery.self)
        HTTP.Body.json(GoogleBigqueryContracts.API.Projects.Jobs.Request.Create.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Jobs {
    public enum Request {}
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CancelQuery: Hashable, Sendable, Form.Coded {
        public var location: String?
        public var fields: String?

        public init(location: String? = nil, fields: String? = nil) {
            self.location = location
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var location: String?
        public var fields: String?

        public init(location: String? = nil, fields: String? = nil) {
            self.location = location
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("allUsers")
        public var allUsers: Bool?
        @Named("maxCreationTime")
        public var maxCreationTime: Coder::Coder.Text<UInt64>?
        @Named("maxResults")
        public var maxResults: UInt32?
        @Named("minCreationTime")
        public var minCreationTime: Coder::Coder.Text<UInt64>?
        @Named("pageToken")
        public var pageToken: String?
        @Named("parentJobId")
        public var parentJobId: String?
        public var projection: GoogleBigqueryContracts.API.Projects.Jobs.Request.ListQuery.Projection?
        @Named("stateFilter")
        public var stateFilter: [GoogleBigqueryContracts.API.Projects.Jobs.Request.ListQuery.StateFilter]?
        public var fields: String?

        public init(
            allUsers: Bool? = nil,
            maxCreationTime: Coder::Coder.Text<UInt64>? = nil,
            maxResults: UInt32? = nil,
            minCreationTime: Coder::Coder.Text<UInt64>? = nil,
            pageToken: String? = nil,
            parentJobId: String? = nil,
            projection: GoogleBigqueryContracts.API.Projects.Jobs.Request.ListQuery.Projection? = nil,
            stateFilter: [GoogleBigqueryContracts.API.Projects.Jobs.Request.ListQuery.StateFilter]? = nil,
            fields: String? = nil
        ) {
            self.allUsers = allUsers
            self.maxCreationTime = maxCreationTime
            self.maxResults = maxResults
            self.minCreationTime = minCreationTime
            self.pageToken = pageToken
            self.parentJobId = parentJobId
            self.projection = projection
            self.stateFilter = stateFilter
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Request {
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

extension GoogleBigqueryContracts.API.Projects.Jobs.Request.ListQuery.Projection {
    public var description: String { rawValue }
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Request.ListQuery.StateFilter {
    public var description: String { rawValue }
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Request.ListQuery {
    public enum Projection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case minimal
    }
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Request.ListQuery {
    public enum StateFilter: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case done
        case pending
        case running
    }
}
