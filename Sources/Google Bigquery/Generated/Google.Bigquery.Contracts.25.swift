public import Coder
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
    public func list(
        all: Bool? = nil,
        filter: String? = nil,
        maxResults: UInt32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.DatasetList {
        try await self.contract.projects.datasets.list(
            projectId: self.projectId,
            GoogleBigqueryContracts.API.Projects.Datasets.Request.ListQuery(all: all, filter: filter, maxResults: maxResults, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        accessPolicyVersion: Int32? = nil,
        fields: String? = nil,
        access: [GoogleBigqueryContracts.API.Projects.Datasets.Request.Create.Access]? = nil,
        catalogSource: String? = nil,
        creationTime: Coder::Coder.Text<Int64>? = nil,
        datasetReference: Google.Bigquery.DatasetReference? = nil,
        defaultCollation: String? = nil,
        defaultEncryptionConfiguration: Google.Bigquery.EncryptionConfiguration? = nil,
        defaultPartitionExpirationMs: Coder::Coder.Text<Int64>? = nil,
        defaultRoundingMode: GoogleBigqueryContracts.API.Projects.Datasets.Request.Create.DefaultRoundingMode? = nil,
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
        storageBillingModel: GoogleBigqueryContracts.API.Projects.Datasets.Request.Create.StorageBillingModel? = nil,
        tags: [GoogleBigqueryContracts.API.Projects.Datasets.Request.Create.Tags]? = nil,
        type: String? = nil
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Dataset {
        try await self.contract.projects.datasets.create(
            projectId: self.projectId,
            GoogleBigqueryContracts.API.Projects.Datasets.Request.CreateQuery(accessPolicyVersion: accessPolicyVersion, fields: fields),
            GoogleBigqueryContracts.API.Projects.Datasets.Request.Create(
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
}
