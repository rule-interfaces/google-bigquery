public import Google_Bigquery_Types

extension Google.Bigquery.Path.Project {
    public struct Datasets: Sendable {
        package let contract: GoogleBigqueryContracts.API
        package let projectId: String
    }
}

extension Google.Bigquery.Path.Project {
    public var datasets: Google.Bigquery.Path.Project.Datasets { .init(contract: contract, projectId: projectId) }
}

extension Google.Bigquery.Path.Project.Datasets {
    public func list(all: Bool? = nil, filter: String? = nil, maxResults: UInt32? = nil, pageToken: String? = nil) async throws(Google.Bigquery.Failure) -> Google.Bigquery.DatasetList {
        try await self.contract.projects.datasets.list(
            projectId: self.projectId,
            GoogleBigqueryContracts.API.Projects.Datasets.Request.ListQuery(all: all, filter: filter, maxResults: maxResults, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleBigqueryContracts.API.Projects.Datasets.Request.CreateQuery,
        _ request: GoogleBigqueryContracts.API.Projects.Datasets.Request.Create
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Dataset {
        try await self.contract.projects.datasets.create(projectId: self.projectId, query, request)
    }
}
