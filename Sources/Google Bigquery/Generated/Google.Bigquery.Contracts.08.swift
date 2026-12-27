public import Google_Bigquery_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleBigqueryContracts.API.Projects.Jobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func create(projectId: String, _ request: HTTP.Body.Media) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Job
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Jobs.Upload: HTTP.Interface {}

extension GoogleBigqueryContracts.API.Projects.Jobs.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/bigquery/v2/projects"
        \.projectId
        "jobs"
        HTTP.Query.Pair("uploadType", "media")
        HTTP.Body.Media.Coder()
    }
}
