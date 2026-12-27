public import Google_Bigquery_Types
public import HTTP
public import HTTP_Router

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
    public func create(_ request: HTTP.Body.Media) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Job {
        try await self.contract.projects.jobs.upload.create(projectId: self.projectId, request)
    }
}
