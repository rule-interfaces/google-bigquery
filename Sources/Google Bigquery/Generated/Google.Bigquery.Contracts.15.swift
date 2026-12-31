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

extension GoogleBigqueryContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var jobs: GoogleBigqueryContracts.API.Projects.Jobs { get }
            var datasets: GoogleBigqueryContracts.API.Projects.Datasets { get }
            var queries: GoogleBigqueryContracts.API.Projects.Queries { get }
            var resumable: GoogleBigqueryContracts.API.Projects.Resumable { get }
            var serviceAccount: GoogleBigqueryContracts.API.Projects.ServiceAccount { get }
            func list(_ query: GoogleBigqueryContracts.API.Projects.Request.ListQuery) async throws(Google.Bigquery.Failure) -> Google.Bigquery.ProjectList
        }
    }
}

extension GoogleBigqueryContracts.API.Projects: HTTP.Interface {}

extension GoogleBigqueryContracts.API.Projects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bigquery/v2/projects"
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Request.ListQuery.self)
    }
}

extension GoogleBigqueryContracts.API.Projects {
    public enum Request {}
}

extension GoogleBigqueryContracts.API.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("maxResults")
        public var maxResults: UInt32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(maxResults: UInt32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}
