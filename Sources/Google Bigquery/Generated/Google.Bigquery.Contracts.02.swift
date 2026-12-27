public import Form
public import Form_Macros
public import Google_Bigquery_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension GoogleBigqueryContracts.API.Projects.Jobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metadata: Metadata.Interface, Sendable {
        public protocol Interface {
            func delete(projectId: String, jobId: String, _ query: GoogleBigqueryContracts.API.Projects.Jobs.Metadata.Request.DeleteQuery) async throws(Google.Bigquery.Failure)
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Metadata: HTTP.Interface {}

extension GoogleBigqueryContracts.API.Projects.Jobs.Metadata.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "bigquery/v2/projects"
        \.projectId
        "jobs"
        \.jobId
        "delete"
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Jobs.Metadata.Request.DeleteQuery.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Metadata {
    public enum Request {}
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Metadata.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
