public import Google_Bigquery_Types

extension Google.Bigquery.Path.Project.Dataset {
    public struct Models: Sendable {
        package let contract: GoogleBigqueryContracts.API
        package let projectId: String
        package let datasetId: String
    }
}

extension Google.Bigquery.Path.Project.Dataset {
    public var models: Google.Bigquery.Path.Project.Dataset.Models { .init(contract: contract, projectId: projectId, datasetId: datasetId) }
}

extension Google.Bigquery.Path.Project.Dataset.Models {
    public func list(maxResults: UInt32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.Bigquery.Failure) -> Google.Bigquery.ListModelsResponse {
        try await self.contract.projects.datasets.models.list(
            projectId: self.projectId,
            datasetId: self.datasetId,
            GoogleBigqueryContracts.API.Projects.Datasets.Models.Request.ListQuery(maxResults: maxResults, pageToken: pageToken, fields: fields)
        )
    }
}
