public import Google_Bigquery_Types

extension Google.Bigquery.Path.Project.Job {
    public struct Metadata: Sendable {
        package let contract: GoogleBigqueryContracts.API
        package let projectId: String
        package let jobId: String
    }
}

extension Google.Bigquery.Path.Project.Job {
    public var metadata: Google.Bigquery.Path.Project.Job.Metadata { .init(contract: contract, projectId: projectId, jobId: jobId) }
}

extension Google.Bigquery.Path.Project.Job.Metadata {
    public func delete(location: String? = nil) async throws(Google.Bigquery.Failure) {
        try await self.contract.projects.jobs.metadata.delete(projectId: self.projectId, jobId: self.jobId, GoogleBigqueryContracts.API.Projects.Jobs.Metadata.Request.DeleteQuery(location: location))
    }
}
