public import Coder
public import Google_Bigquery_Types
public import IETF_RFC_3339

extension Google.Bigquery.Path.Project.Dataset.Table {
    public struct Policy: Sendable {
        package let contract: GoogleBigqueryContracts.API
        package let projectId: String
        package let datasetId: String
        package let tableId: String
        package let policyId: String
    }
}

extension Google.Bigquery.Path.Project.Dataset.Table {
    public func policy(_ policyId: String) -> Google.Bigquery.Path.Project.Dataset.Table.Policy {
        .init(contract: contract, projectId: projectId, datasetId: datasetId, tableId: tableId, policyId: policyId)
    }
}

extension Google.Bigquery.Path.Project.Dataset.Table.Policy {
    public func get(fields: String? = nil) async throws(Google.Bigquery.Failure) -> Google.Bigquery.RowAccessPolicy {
        try await self.contract.projects.datasets.tables.rowAccessPolicies.get(
            projectId: self.projectId,
            datasetId: self.datasetId,
            tableId: self.tableId,
            policyId: self.policyId,
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.GetQuery(fields: fields)
        )
    }

    public func replace(
        fields: String? = nil,
        creationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        etag: String? = nil,
        filterPredicate: String? = nil,
        grantees: [String]? = nil,
        lastModifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        rowAccessPolicyReference: Google.Bigquery.RowAccessPolicyReference? = nil
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.RowAccessPolicy {
        try await self.contract.projects.datasets.tables.rowAccessPolicies.replace(
            projectId: self.projectId,
            datasetId: self.datasetId,
            tableId: self.tableId,
            policyId: self.policyId,
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.ReplaceQuery(fields: fields),
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.Replace(
                creationTime: creationTime,
                etag: etag,
                filterPredicate: filterPredicate,
                grantees: grantees,
                lastModifiedTime: lastModifiedTime,
                rowAccessPolicyReference: rowAccessPolicyReference
            )
        )
    }

    public func delete(force: Bool? = nil) async throws(Google.Bigquery.Failure) {
        try await self.contract.projects.datasets.tables.rowAccessPolicies.delete(
            projectId: self.projectId,
            datasetId: self.datasetId,
            tableId: self.tableId,
            policyId: self.policyId,
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.DeleteQuery(force: force)
        )
    }

    public func getIamPolicy(fields: String? = nil, options: Google.Bigquery.GetPolicyOptions? = nil) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Policy {
        try await self.contract.projects.datasets.tables.rowAccessPolicies.getIamPolicy(
            projectId: self.projectId,
            datasetId: self.datasetId,
            tableId: self.tableId,
            policyId: self.policyId,
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.GetIamPolicyQuery(fields: fields),
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.GetIamPolicy(options: options)
        )
    }

    public func testIamPermissions(fields: String? = nil, permissions: [String]? = nil) async throws(Google.Bigquery.Failure) -> Google.Bigquery.TestIamPermissionsResponse {
        try await self.contract.projects.datasets.tables.rowAccessPolicies.testIamPermissions(
            projectId: self.projectId,
            datasetId: self.datasetId,
            tableId: self.tableId,
            policyId: self.policyId,
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.TestIamPermissionsQuery(fields: fields),
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.TestIamPermissions(permissions: permissions)
        )
    }
}
