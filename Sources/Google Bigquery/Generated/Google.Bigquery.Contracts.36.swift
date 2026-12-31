public import Coder
public import Google_Bigquery_Types
public import Google_Protocol_Buffers

extension Google.Bigquery.Path.Project.Dataset {
    public struct Table: Sendable {
        package let contract: GoogleBigqueryContracts.API
        package let projectId: String
        package let datasetId: String
        package let tableId: String
    }
}

extension Google.Bigquery.Path.Project.Dataset {
    public func table(_ tableId: String) -> Google.Bigquery.Path.Project.Dataset.Table { .init(contract: contract, projectId: projectId, datasetId: datasetId, tableId: tableId) }
}

extension Google.Bigquery.Path.Project.Dataset.Table {
    public func insertAll(
        fields: String? = nil,
        ignoreUnknownValues: Bool? = nil,
        kind: String? = nil,
        rows: [GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.InsertAll.Rows]? = nil,
        skipInvalidRows: Bool? = nil,
        templateSuffix: String? = nil,
        traceId: String? = nil
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.TableDataInsertAllResponse {
        try await self.contract.projects.datasets.tables.insertAll(
            projectId: self.projectId,
            datasetId: self.datasetId,
            tableId: self.tableId,
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.InsertAllQuery(fields: fields),
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.InsertAll(
                ignoreUnknownValues: ignoreUnknownValues,
                kind: kind,
                rows: rows,
                skipInvalidRows: skipInvalidRows,
                templateSuffix: templateSuffix,
                traceId: traceId
            )
        )
    }

    public func get(
        selectedFields: String? = nil,
        view: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.GetQuery.View? = nil,
        fields: String? = nil
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Table {
        try await self.contract.projects.datasets.tables.get(
            projectId: self.projectId,
            datasetId: self.datasetId,
            tableId: self.tableId,
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.GetQuery(selectedFields: selectedFields, view: view, fields: fields)
        )
    }

    public func replace(
        autodetectSchema: Bool? = nil,
        fields: String? = nil,
        biglakeConfiguration: Google.Bigquery.BigLakeConfiguration? = nil,
        cloneDefinition: Google.Bigquery.CloneDefinition? = nil,
        clustering: Google.Bigquery.Clustering? = nil,
        creationTime: Coder::Coder.Text<Int64>? = nil,
        defaultCollation: String? = nil,
        defaultRoundingMode: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Replace.DefaultRoundingMode? = nil,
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
        managedTableType: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Replace.ManagedTableType? = nil,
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
        try await self.contract.projects.datasets.tables.replace(
            projectId: self.projectId,
            datasetId: self.datasetId,
            tableId: self.tableId,
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.ReplaceQuery(autodetectSchema: autodetectSchema, fields: fields),
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Replace(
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

    public func update(
        autodetectSchema: Bool? = nil,
        fields: String? = nil,
        biglakeConfiguration: Google.Bigquery.BigLakeConfiguration? = nil,
        cloneDefinition: Google.Bigquery.CloneDefinition? = nil,
        clustering: Google.Bigquery.Clustering? = nil,
        creationTime: Coder::Coder.Text<Int64>? = nil,
        defaultCollation: String? = nil,
        defaultRoundingMode: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Update.DefaultRoundingMode? = nil,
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
        managedTableType: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Update.ManagedTableType? = nil,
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
        try await self.contract.projects.datasets.tables.update(
            projectId: self.projectId,
            datasetId: self.datasetId,
            tableId: self.tableId,
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.UpdateQuery(autodetectSchema: autodetectSchema, fields: fields),
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Update(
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

    public func delete() async throws(Google.Bigquery.Failure) { try await self.contract.projects.datasets.tables.delete(projectId: self.projectId, datasetId: self.datasetId, tableId: self.tableId) }

    public func getIamPolicy(fields: String? = nil, options: Google.Bigquery.GetPolicyOptions? = nil) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Policy {
        try await self.contract.projects.datasets.tables.getIamPolicy(
            projectId: self.projectId,
            datasetId: self.datasetId,
            tableId: self.tableId,
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.GetIamPolicyQuery(fields: fields),
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.GetIamPolicy(options: options)
        )
    }

    public func setIamPolicy(
        policy: Google.Bigquery.Policy,
        fields: String? = nil,
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Policy {
        try await self.contract.projects.datasets.tables.setIamPolicy(
            projectId: self.projectId,
            datasetId: self.datasetId,
            tableId: self.tableId,
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.SetIamPolicyQuery(fields: fields),
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.SetIamPolicy(policy: policy, updateMask: updateMask)
        )
    }

    public func testIamPermissions(fields: String? = nil, permissions: [String]? = nil) async throws(Google.Bigquery.Failure) -> Google.Bigquery.TestIamPermissionsResponse {
        try await self.contract.projects.datasets.tables.testIamPermissions(
            projectId: self.projectId,
            datasetId: self.datasetId,
            tableId: self.tableId,
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.TestIamPermissionsQuery(fields: fields),
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.TestIamPermissions(permissions: permissions)
        )
    }
}
