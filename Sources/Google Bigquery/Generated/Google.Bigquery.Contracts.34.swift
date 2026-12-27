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
        view: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.GetQuery.View? = nil
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Table {
        try await self.contract.projects.datasets.tables.get(
            projectId: self.projectId,
            datasetId: self.datasetId,
            tableId: self.tableId,
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.GetQuery(selectedFields: selectedFields, view: view)
        )
    }

    public func replace(
        _ query: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.ReplaceQuery,
        _ request: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Replace
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Table {
        try await self.contract.projects.datasets.tables.replace(projectId: self.projectId, datasetId: self.datasetId, tableId: self.tableId, query, request)
    }

    public func update(
        _ query: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.UpdateQuery,
        _ request: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Update
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Table {
        try await self.contract.projects.datasets.tables.update(projectId: self.projectId, datasetId: self.datasetId, tableId: self.tableId, query, request)
    }

    public func delete() async throws(Google.Bigquery.Failure) { try await self.contract.projects.datasets.tables.delete(projectId: self.projectId, datasetId: self.datasetId, tableId: self.tableId) }

    public func getIamPolicy(options: Google.Bigquery.GetPolicyOptions? = nil) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Policy {
        try await self.contract.projects.datasets.tables.getIamPolicy(
            projectId: self.projectId,
            datasetId: self.datasetId,
            tableId: self.tableId,
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.GetIamPolicy(options: options)
        )
    }

    public func setIamPolicy(policy: Google.Bigquery.Policy, updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Policy {
        try await self.contract.projects.datasets.tables.setIamPolicy(
            projectId: self.projectId,
            datasetId: self.datasetId,
            tableId: self.tableId,
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.SetIamPolicy(policy: policy, updateMask: updateMask)
        )
    }

    public func testIamPermissions(permissions: [String]? = nil) async throws(Google.Bigquery.Failure) -> Google.Bigquery.TestIamPermissionsResponse {
        try await self.contract.projects.datasets.tables.testIamPermissions(
            projectId: self.projectId,
            datasetId: self.datasetId,
            tableId: self.tableId,
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.TestIamPermissions(permissions: permissions)
        )
    }
}
