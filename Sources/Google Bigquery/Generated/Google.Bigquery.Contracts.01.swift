public import Form
public import Form_Macros
public import Google_Bigquery_Types
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleBigqueryContracts.API.Projects.Jobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func multipart(
                projectId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Jobs.Upload.Request.MultipartQuery,
                _ request: HTTP.Body.Multipart.Related<Google.Bigquery.Job>
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Job
            func create(
                projectId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Jobs.Upload.Request.CreateQuery,
                _ request: HTTP.Body.Media
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Job
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Upload: HTTP.Interface {}

extension GoogleBigqueryContracts.API.Projects.Jobs.Upload.Multipart: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/bigquery/v2/projects"
        \.projectId
        "jobs"
        HTTP.Query.Pair("uploadType", "multipart")
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Jobs.Upload.Request.MultipartQuery.self)
        HTTP.Body.related(HTTP.Body.JSON(Google.Bigquery.Job.coder))
    }
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/bigquery/v2/projects"
        \.projectId
        "jobs"
        HTTP.Query.Pair("uploadType", "media")
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Jobs.Upload.Request.CreateQuery.self)
        HTTP.Body.Media.Coder()
    }
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Upload {
    public enum Request {}
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MultipartQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}
