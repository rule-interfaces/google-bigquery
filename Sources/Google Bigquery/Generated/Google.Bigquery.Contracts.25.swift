public import Google_Bigquery_Types
public import HTTP
public import HTTP_Router_Reply

extension Google.Bigquery.Path.Project.Jobs {
    public struct Resumable: Sendable {
        package let contract: GoogleBigqueryContracts.API
        package let projectId: String
    }
}

extension Google.Bigquery.Path.Project.Jobs {
    public var resumable: Google.Bigquery.Path.Project.Jobs.Resumable { .init(contract: contract, projectId: projectId) }
}

extension Google.Bigquery.Path.Project.Jobs.Resumable {
    public func create(
        _ headers: GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Request.CreateHeaders,
        _ request: GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Request.Create
    ) async throws(Google.Bigquery.Failure) {
        _ = try await self.contract.projects.jobs.resumable.create(projectId: self.projectId, headers, request)
    }

    public func createReply(
        _ headers: GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Request.CreateHeaders,
        _ request: GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Request.Create
    ) async throws(Google.Bigquery.Failure) -> HTTP.Reply.Message<GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Reply.CreateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.projects.jobs.resumable.create(projectId: self.projectId, headers, request)
    }
}
