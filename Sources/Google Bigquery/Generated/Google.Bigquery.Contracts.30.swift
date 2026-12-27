public import Coder
public import Google_Bigquery_Types
public import IETF_RFC_3339

extension Google.Bigquery.Path.Project {
    public struct Dataset: Sendable {
        package let contract: GoogleBigqueryContracts.API
        package let projectId: String
        package let datasetId: String
    }
}

extension Google.Bigquery.Path.Project {
    public func dataset(_ datasetId: String) -> Google.Bigquery.Path.Project.Dataset { .init(contract: contract, projectId: projectId, datasetId: datasetId) }
}

extension Google.Bigquery.Path.Project.Dataset {
    public func get(
        accessPolicyVersion: Int32? = nil,
        datasetView: GoogleBigqueryContracts.API.Projects.Datasets.Request.GetQuery.DatasetView? = nil
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Dataset {
        try await self.contract.projects.datasets.get(
            projectId: self.projectId,
            datasetId: self.datasetId,
            GoogleBigqueryContracts.API.Projects.Datasets.Request.GetQuery(accessPolicyVersion: accessPolicyVersion, datasetView: datasetView)
        )
    }

    public func replace(
        _ query: GoogleBigqueryContracts.API.Projects.Datasets.Request.ReplaceQuery,
        _ request: GoogleBigqueryContracts.API.Projects.Datasets.Request.Replace
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Dataset {
        try await self.contract.projects.datasets.replace(projectId: self.projectId, datasetId: self.datasetId, query, request)
    }

    public func update(
        _ query: GoogleBigqueryContracts.API.Projects.Datasets.Request.UpdateQuery,
        _ request: GoogleBigqueryContracts.API.Projects.Datasets.Request.Update
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Dataset {
        try await self.contract.projects.datasets.update(projectId: self.projectId, datasetId: self.datasetId, query, request)
    }

    public func delete(deleteContents: Bool? = nil) async throws(Google.Bigquery.Failure) {
        try await self.contract.projects.datasets.delete(
            projectId: self.projectId,
            datasetId: self.datasetId,
            GoogleBigqueryContracts.API.Projects.Datasets.Request.DeleteQuery(deleteContents: deleteContents)
        )
    }

    public func undelete(deletionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Dataset {
        try await self.contract.projects.datasets.undelete(
            projectId: self.projectId,
            datasetId: self.datasetId,
            GoogleBigqueryContracts.API.Projects.Datasets.Request.Undelete(deletionTime: deletionTime)
        )
    }
}
