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

extension GoogleBigqueryContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServiceAccount: ServiceAccount.Interface, Sendable {
        public protocol Interface {
            func get(
                projectId: String,
                _ query: GoogleBigqueryContracts.API.Projects.ServiceAccount.Request.GetQuery
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.GetServiceAccountResponse
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.ServiceAccount: HTTP.Interface {}

extension GoogleBigqueryContracts.API.Projects.ServiceAccount.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bigquery/v2/projects"
        \.projectId
        "serviceAccount"
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.ServiceAccount.Request.GetQuery.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.ServiceAccount {
    public enum Request {}
}

extension GoogleBigqueryContracts.API.Projects.ServiceAccount.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}
