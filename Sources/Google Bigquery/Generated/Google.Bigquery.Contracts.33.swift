public import Coder
public import Google_Bigquery_Types

extension Google.Bigquery.Path.Project.Dataset {
    public struct Tables: Sendable {
        package let contract: GoogleBigqueryContracts.API
        package let projectId: String
        package let datasetId: String
    }
}

extension Google.Bigquery.Path.Project.Dataset {
    public var tables: Google.Bigquery.Path.Project.Dataset.Tables { .init(contract: contract, projectId: projectId, datasetId: datasetId) }
}

extension Google.Bigquery.Path.Project.Dataset.Tables {
    public func list(maxResults: UInt32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.Bigquery.Failure) -> Google.Bigquery.TableList {
        try await self.contract.projects.datasets.tables.list(
            projectId: self.projectId,
            datasetId: self.datasetId,
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.ListQuery(maxResults: maxResults, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        fields: String? = nil,
        biglakeConfiguration: Google.Bigquery.BigLakeConfiguration? = nil,
        cloneDefinition: Google.Bigquery.CloneDefinition? = nil,
        clustering: Google.Bigquery.Clustering? = nil,
        creationTime: Coder::Coder.Text<Int64>? = nil,
        defaultCollation: String? = nil,
        defaultRoundingMode: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Create.DefaultRoundingMode? = nil,
        description: String? = nil,
        encryptionConfiguration: Google.Bigquery.EncryptionConfiguration? = nil,
        etag: String? = nil,
        expirationTime: Coder::Coder.Text<Int64>? = nil,
        externalCatalogTableOptions: Google.Bigquery.ExternalCatalogTableOptions? = nil,
        externalDataConfiguration: Google.Bigquery.ExternalDataConfiguration? = nil,
        friendlyName: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        labels: [String: String]? = nil,
        lastModifiedTime: Coder::Coder.Text<UInt64>? = nil,
        location: String? = nil,
        managedTableType: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Create.ManagedTableType? = nil,
        materializedView: Google.Bigquery.MaterializedViewDefinition? = nil,
        materializedViewStatus: Google.Bigquery.MaterializedViewStatus? = nil,
        maxStaleness: String? = nil,
        model: Google.Bigquery.ModelDefinition? = nil,
        numActiveLogicalBytes: Coder::Coder.Text<Int64>? = nil,
        numActivePhysicalBytes: Coder::Coder.Text<Int64>? = nil,
        numBytes: Coder::Coder.Text<Int64>? = nil,
        numCurrentPhysicalBytes: Coder::Coder.Text<Int64>? = nil,
        numLongTermBytes: Coder::Coder.Text<Int64>? = nil,
        numLongTermLogicalBytes: Coder::Coder.Text<Int64>? = nil,
        numLongTermPhysicalBytes: Coder::Coder.Text<Int64>? = nil,
        numPartitions: Coder::Coder.Text<Int64>? = nil,
        numPhysicalBytes: Coder::Coder.Text<Int64>? = nil,
        numRows: Coder::Coder.Text<UInt64>? = nil,
        numTimeTravelPhysicalBytes: Coder::Coder.Text<Int64>? = nil,
        numTotalLogicalBytes: Coder::Coder.Text<Int64>? = nil,
        numTotalPhysicalBytes: Coder::Coder.Text<Int64>? = nil,
        partitionDefinition: Google.Bigquery.PartitioningDefinition? = nil,
        policyMember: Google.Bigquery.ResourcePolicyMember? = nil,
        rangePartitioning: Google.Bigquery.RangePartitioning? = nil,
        replicas: [Google.Bigquery.TableReference]? = nil,
        requirePartitionFilter: Bool? = nil,
        resourceTags: [String: String]? = nil,
        restrictions: Google.Bigquery.RestrictionConfig? = nil,
        schema: Google.Bigquery.TableSchema? = nil,
        selfLink: String? = nil,
        snapshotDefinition: Google.Bigquery.SnapshotDefinition? = nil,
        streamingBuffer: Google.Bigquery.Streamingbuffer? = nil,
        tableConstraints: Google.Bigquery.TableConstraints? = nil,
        tableReference: Google.Bigquery.TableReference? = nil,
        tableReplicationInfo: Google.Bigquery.TableReplicationInfo? = nil,
        timePartitioning: Google.Bigquery.TimePartitioning? = nil,
        type: String? = nil,
        view: Google.Bigquery.ViewDefinition? = nil
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Table {
        try await self.contract.projects.datasets.tables.create(
            projectId: self.projectId,
            datasetId: self.datasetId,
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.CreateQuery(fields: fields),
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Create(
                biglakeConfiguration: biglakeConfiguration,
                cloneDefinition: cloneDefinition,
                clustering: clustering,
                creationTime: creationTime,
                defaultCollation: defaultCollation,
                defaultRoundingMode: defaultRoundingMode,
                description: description,
                encryptionConfiguration: encryptionConfiguration,
                etag: etag,
                expirationTime: expirationTime,
                externalCatalogTableOptions: externalCatalogTableOptions,
                externalDataConfiguration: externalDataConfiguration,
                friendlyName: friendlyName,
                id: id,
                kind: kind,
                labels: labels,
                lastModifiedTime: lastModifiedTime,
                location: location,
                managedTableType: managedTableType,
                materializedView: materializedView,
                materializedViewStatus: materializedViewStatus,
                maxStaleness: maxStaleness,
                model: model,
                numActiveLogicalBytes: numActiveLogicalBytes,
                numActivePhysicalBytes: numActivePhysicalBytes,
                numBytes: numBytes,
                numCurrentPhysicalBytes: numCurrentPhysicalBytes,
                numLongTermBytes: numLongTermBytes,
                numLongTermLogicalBytes: numLongTermLogicalBytes,
                numLongTermPhysicalBytes: numLongTermPhysicalBytes,
                numPartitions: numPartitions,
                numPhysicalBytes: numPhysicalBytes,
                numRows: numRows,
                numTimeTravelPhysicalBytes: numTimeTravelPhysicalBytes,
                numTotalLogicalBytes: numTotalLogicalBytes,
                numTotalPhysicalBytes: numTotalPhysicalBytes,
                partitionDefinition: partitionDefinition,
                policyMember: policyMember,
                rangePartitioning: rangePartitioning,
                replicas: replicas,
                requirePartitionFilter: requirePartitionFilter,
                resourceTags: resourceTags,
                restrictions: restrictions,
                schema: schema,
                selfLink: selfLink,
                snapshotDefinition: snapshotDefinition,
                streamingBuffer: streamingBuffer,
                tableConstraints: tableConstraints,
                tableReference: tableReference,
                tableReplicationInfo: tableReplicationInfo,
                timePartitioning: timePartitioning,
                type: type,
                view: view
            )
        )
    }
}
