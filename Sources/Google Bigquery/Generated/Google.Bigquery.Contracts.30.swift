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
        datasetView: GoogleBigqueryContracts.API.Projects.Datasets.Request.GetQuery.DatasetView? = nil,
        fields: String? = nil
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Dataset {
        try await self.contract.projects.datasets.get(
            projectId: self.projectId,
            datasetId: self.datasetId,
            GoogleBigqueryContracts.API.Projects.Datasets.Request.GetQuery(accessPolicyVersion: accessPolicyVersion, datasetView: datasetView, fields: fields)
        )
    }

    public func replace(
        accessPolicyVersion: Int32? = nil,
        updateMode: GoogleBigqueryContracts.API.Projects.Datasets.Request.ReplaceQuery.UpdateMode? = nil,
        fields: String? = nil,
        access: [GoogleBigqueryContracts.API.Projects.Datasets.Request.Replace.Access]? = nil,
        catalogSource: String? = nil,
        creationTime: Coder::Coder.Text<Int64>? = nil,
        datasetReference: Google.Bigquery.DatasetReference? = nil,
        defaultCollation: String? = nil,
        defaultEncryptionConfiguration: Google.Bigquery.EncryptionConfiguration? = nil,
        defaultPartitionExpirationMs: Coder::Coder.Text<Int64>? = nil,
        defaultRoundingMode: GoogleBigqueryContracts.API.Projects.Datasets.Request.Replace.DefaultRoundingMode? = nil,
        defaultTableExpirationMs: Coder::Coder.Text<Int64>? = nil,
        description: String? = nil,
        etag: String? = nil,
        externalCatalogDatasetOptions: Google.Bigquery.ExternalCatalogDatasetOptions? = nil,
        externalDatasetReference: Google.Bigquery.ExternalDatasetReference? = nil,
        failoverReservationId: String? = nil,
        friendlyName: String? = nil,
        id: String? = nil,
        isCaseInsensitive: Bool? = nil,
        kind: String? = nil,
        labels: [String: String]? = nil,
        lastModifiedTime: Coder::Coder.Text<Int64>? = nil,
        linkedDatasetMetadata: Google.Bigquery.LinkedDatasetMetadata? = nil,
        linkedDatasetSource: Google.Bigquery.LinkedDatasetSource? = nil,
        location: String? = nil,
        maxTimeTravelHours: Coder::Coder.Text<Int64>? = nil,
        replicas: [Google.Bigquery.Replica]? = nil,
        resourceTags: [String: String]? = nil,
        restrictions: Google.Bigquery.RestrictionConfig? = nil,
        satisfiesPzi: Bool? = nil,
        satisfiesPzs: Bool? = nil,
        selfLink: String? = nil,
        storageBillingModel: GoogleBigqueryContracts.API.Projects.Datasets.Request.Replace.StorageBillingModel? = nil,
        tags: [GoogleBigqueryContracts.API.Projects.Datasets.Request.Replace.Tags]? = nil,
        type: String? = nil
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Dataset {
        try await self.contract.projects.datasets.replace(
            projectId: self.projectId,
            datasetId: self.datasetId,
            GoogleBigqueryContracts.API.Projects.Datasets.Request.ReplaceQuery(accessPolicyVersion: accessPolicyVersion, updateMode: updateMode, fields: fields),
            GoogleBigqueryContracts.API.Projects.Datasets.Request.Replace(
                access: access,
                catalogSource: catalogSource,
                creationTime: creationTime,
                datasetReference: datasetReference,
                defaultCollation: defaultCollation,
                defaultEncryptionConfiguration: defaultEncryptionConfiguration,
                defaultPartitionExpirationMs: defaultPartitionExpirationMs,
                defaultRoundingMode: defaultRoundingMode,
                defaultTableExpirationMs: defaultTableExpirationMs,
                description: description,
                etag: etag,
                externalCatalogDatasetOptions: externalCatalogDatasetOptions,
                externalDatasetReference: externalDatasetReference,
                failoverReservationId: failoverReservationId,
                friendlyName: friendlyName,
                id: id,
                isCaseInsensitive: isCaseInsensitive,
                kind: kind,
                labels: labels,
                lastModifiedTime: lastModifiedTime,
                linkedDatasetMetadata: linkedDatasetMetadata,
                linkedDatasetSource: linkedDatasetSource,
                location: location,
                maxTimeTravelHours: maxTimeTravelHours,
                replicas: replicas,
                resourceTags: resourceTags,
                restrictions: restrictions,
                satisfiesPzi: satisfiesPzi,
                satisfiesPzs: satisfiesPzs,
                selfLink: selfLink,
                storageBillingModel: storageBillingModel,
                tags: tags,
                type: type
            )
        )
    }

    public func update(
        accessPolicyVersion: Int32? = nil,
        updateMode: GoogleBigqueryContracts.API.Projects.Datasets.Request.UpdateQuery.UpdateMode? = nil,
        fields: String? = nil,
        access: [GoogleBigqueryContracts.API.Projects.Datasets.Request.Update.Access]? = nil,
        catalogSource: String? = nil,
        creationTime: Coder::Coder.Text<Int64>? = nil,
        datasetReference: Google.Bigquery.DatasetReference? = nil,
        defaultCollation: String? = nil,
        defaultEncryptionConfiguration: Google.Bigquery.EncryptionConfiguration? = nil,
        defaultPartitionExpirationMs: Coder::Coder.Text<Int64>? = nil,
        defaultRoundingMode: GoogleBigqueryContracts.API.Projects.Datasets.Request.Update.DefaultRoundingMode? = nil,
        defaultTableExpirationMs: Coder::Coder.Text<Int64>? = nil,
        description: String? = nil,
        etag: String? = nil,
        externalCatalogDatasetOptions: Google.Bigquery.ExternalCatalogDatasetOptions? = nil,
        externalDatasetReference: Google.Bigquery.ExternalDatasetReference? = nil,
        failoverReservationId: String? = nil,
        friendlyName: String? = nil,
        id: String? = nil,
        isCaseInsensitive: Bool? = nil,
        kind: String? = nil,
        labels: [String: String]? = nil,
        lastModifiedTime: Coder::Coder.Text<Int64>? = nil,
        linkedDatasetMetadata: Google.Bigquery.LinkedDatasetMetadata? = nil,
        linkedDatasetSource: Google.Bigquery.LinkedDatasetSource? = nil,
        location: String? = nil,
        maxTimeTravelHours: Coder::Coder.Text<Int64>? = nil,
        replicas: [Google.Bigquery.Replica]? = nil,
        resourceTags: [String: String]? = nil,
        restrictions: Google.Bigquery.RestrictionConfig? = nil,
        satisfiesPzi: Bool? = nil,
        satisfiesPzs: Bool? = nil,
        selfLink: String? = nil,
        storageBillingModel: GoogleBigqueryContracts.API.Projects.Datasets.Request.Update.StorageBillingModel? = nil,
        tags: [GoogleBigqueryContracts.API.Projects.Datasets.Request.Update.Tags]? = nil,
        type: String? = nil
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Dataset {
        try await self.contract.projects.datasets.update(
            projectId: self.projectId,
            datasetId: self.datasetId,
            GoogleBigqueryContracts.API.Projects.Datasets.Request.UpdateQuery(accessPolicyVersion: accessPolicyVersion, updateMode: updateMode, fields: fields),
            GoogleBigqueryContracts.API.Projects.Datasets.Request.Update(
                access: access,
                catalogSource: catalogSource,
                creationTime: creationTime,
                datasetReference: datasetReference,
                defaultCollation: defaultCollation,
                defaultEncryptionConfiguration: defaultEncryptionConfiguration,
                defaultPartitionExpirationMs: defaultPartitionExpirationMs,
                defaultRoundingMode: defaultRoundingMode,
                defaultTableExpirationMs: defaultTableExpirationMs,
                description: description,
                etag: etag,
                externalCatalogDatasetOptions: externalCatalogDatasetOptions,
                externalDatasetReference: externalDatasetReference,
                failoverReservationId: failoverReservationId,
                friendlyName: friendlyName,
                id: id,
                isCaseInsensitive: isCaseInsensitive,
                kind: kind,
                labels: labels,
                lastModifiedTime: lastModifiedTime,
                linkedDatasetMetadata: linkedDatasetMetadata,
                linkedDatasetSource: linkedDatasetSource,
                location: location,
                maxTimeTravelHours: maxTimeTravelHours,
                replicas: replicas,
                resourceTags: resourceTags,
                restrictions: restrictions,
                satisfiesPzi: satisfiesPzi,
                satisfiesPzs: satisfiesPzs,
                selfLink: selfLink,
                storageBillingModel: storageBillingModel,
                tags: tags,
                type: type
            )
        )
    }

    public func delete(deleteContents: Bool? = nil) async throws(Google.Bigquery.Failure) {
        try await self.contract.projects.datasets.delete(
            projectId: self.projectId,
            datasetId: self.datasetId,
            GoogleBigqueryContracts.API.Projects.Datasets.Request.DeleteQuery(deleteContents: deleteContents)
        )
    }

    public func undelete(fields: String? = nil, deletionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Dataset {
        try await self.contract.projects.datasets.undelete(
            projectId: self.projectId,
            datasetId: self.datasetId,
            GoogleBigqueryContracts.API.Projects.Datasets.Request.UndeleteQuery(fields: fields),
            GoogleBigqueryContracts.API.Projects.Datasets.Request.Undelete(deletionTime: deletionTime)
        )
    }
}
