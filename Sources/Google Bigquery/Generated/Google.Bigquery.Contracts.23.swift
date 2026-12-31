public import Google_Bigquery_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Google.Bigquery.Path.Project.Jobs {
    public struct Upload: Sendable {
        package let contract: GoogleBigqueryContracts.API
        package let projectId: String
    }
}

extension Google.Bigquery.Path.Project.Jobs {
    public var upload: Google.Bigquery.Path.Project.Jobs.Upload { .init(contract: contract, projectId: projectId) }
}

extension Google.Bigquery.Path.Project.Jobs.Upload {
    public func multipart(
        _ query: GoogleBigqueryContracts.API.Projects.Jobs.Upload.Request.MultipartQuery,
        _ request: HTTP.Body.Multipart.Related<Google.Bigquery.Job>
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Job {
        try await self.contract.projects.jobs.upload.multipart(projectId: self.projectId, query, request)
    }

    public func create(_ query: GoogleBigqueryContracts.API.Projects.Jobs.Upload.Request.CreateQuery, _ request: HTTP.Body.Media) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Job {
        try await self.contract.projects.jobs.upload.create(projectId: self.projectId, query, request)
    }
}
