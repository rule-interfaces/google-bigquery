public import Google_Bigquery_Types

extension Google.Bigquery.Path.Project {
    public struct Job: Sendable {
        package let contract: GoogleBigqueryContracts.API
        package let projectId: String
        package let jobId: String
    }
}

extension Google.Bigquery.Path.Project {
    public func job(_ jobId: String) -> Google.Bigquery.Path.Project.Job { .init(contract: contract, projectId: projectId, jobId: jobId) }
}

extension Google.Bigquery.Path.Project.Job {
    public func cancel(location: String? = nil, fields: String? = nil) async throws(Google.Bigquery.Failure) -> Google.Bigquery.JobCancelResponse {
        try await self.contract.projects.jobs.cancel(projectId: self.projectId, jobId: self.jobId, GoogleBigqueryContracts.API.Projects.Jobs.Request.CancelQuery(location: location, fields: fields))
    }

    public func get(location: String? = nil, fields: String? = nil) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Job {
        try await self.contract.projects.jobs.get(projectId: self.projectId, jobId: self.jobId, GoogleBigqueryContracts.API.Projects.Jobs.Request.GetQuery(location: location, fields: fields))
    }
}
