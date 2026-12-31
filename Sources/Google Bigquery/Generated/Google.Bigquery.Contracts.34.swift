public import Coder
public import Google_Bigquery_Types

extension Google.Bigquery.Path.Project.Dataset {
    public struct Model: Sendable {
        package let contract: GoogleBigqueryContracts.API
        package let projectId: String
        package let datasetId: String
        package let modelId: String
    }
}

extension Google.Bigquery.Path.Project.Dataset {
    public func model(_ modelId: String) -> Google.Bigquery.Path.Project.Dataset.Model { .init(contract: contract, projectId: projectId, datasetId: datasetId, modelId: modelId) }
}

extension Google.Bigquery.Path.Project.Dataset.Model {
    public func get(fields: String? = nil) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Model {
        try await self.contract.projects.datasets.models.get(
            projectId: self.projectId,
            datasetId: self.datasetId,
            modelId: self.modelId,
            GoogleBigqueryContracts.API.Projects.Datasets.Models.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        fields: String? = nil,
        bestTrialId: Coder::Coder.Text<Int64>? = nil,
        creationTime: Coder::Coder.Text<Int64>? = nil,
        defaultTrialId: Coder::Coder.Text<Int64>? = nil,
        description: String? = nil,
        encryptionConfiguration: Google.Bigquery.EncryptionConfiguration? = nil,
        etag: String? = nil,
        expirationTime: Coder::Coder.Text<Int64>? = nil,
        featureColumns: [Google.Bigquery.StandardSqlField]? = nil,
        friendlyName: String? = nil,
        hparamSearchSpaces: Google.Bigquery.HparamSearchSpaces? = nil,
        hparamTrials: [Google.Bigquery.HparamTuningTrial]? = nil,
        labelColumns: [Google.Bigquery.StandardSqlField]? = nil,
        labels: [String: String]? = nil,
        lastModifiedTime: Coder::Coder.Text<Int64>? = nil,
        location: String? = nil,
        modelReference: Google.Bigquery.ModelReference? = nil,
        modelType: GoogleBigqueryContracts.API.Projects.Datasets.Models.Request.Update.ModelType? = nil,
        optimalTrialIds: [Coder::Coder.Text<Int64>]? = nil,
        remoteModelInfo: Google.Bigquery.RemoteModelInfo? = nil,
        trainingRuns: [Google.Bigquery.TrainingRun]? = nil,
        transformColumns: [Google.Bigquery.TransformColumn]? = nil
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Model {
        try await self.contract.projects.datasets.models.update(
            projectId: self.projectId,
            datasetId: self.datasetId,
            modelId: self.modelId,
            GoogleBigqueryContracts.API.Projects.Datasets.Models.Request.UpdateQuery(fields: fields),
            GoogleBigqueryContracts.API.Projects.Datasets.Models.Request.Update(
                bestTrialId: bestTrialId,
                creationTime: creationTime,
                defaultTrialId: defaultTrialId,
                description: description,
                encryptionConfiguration: encryptionConfiguration,
                etag: etag,
                expirationTime: expirationTime,
                featureColumns: featureColumns,
                friendlyName: friendlyName,
                hparamSearchSpaces: hparamSearchSpaces,
                hparamTrials: hparamTrials,
                labelColumns: labelColumns,
                labels: labels,
                lastModifiedTime: lastModifiedTime,
                location: location,
                modelReference: modelReference,
                modelType: modelType,
                optimalTrialIds: optimalTrialIds,
                remoteModelInfo: remoteModelInfo,
                trainingRuns: trainingRuns,
                transformColumns: transformColumns
            )
        )
    }

    public func delete() async throws(Google.Bigquery.Failure) { try await self.contract.projects.datasets.models.delete(projectId: self.projectId, datasetId: self.datasetId, modelId: self.modelId) }
}
