public import Coder
public import Google_Bigquery_Types
public import IETF_RFC_3339

extension Google.Bigquery.Path.Project.Dataset.Table {
    public struct RowAccessPolicies: Sendable {
        package let contract: GoogleBigqueryContracts.API
        package let projectId: String
        package let datasetId: String
        package let tableId: String
    }
}

extension Google.Bigquery.Path.Project.Dataset.Table {
    public var rowAccessPolicies: Google.Bigquery.Path.Project.Dataset.Table.RowAccessPolicies { .init(contract: contract, projectId: projectId, datasetId: datasetId, tableId: tableId) }
}

extension Google.Bigquery.Path.Project.Dataset.Table.RowAccessPolicies {
    public func batchDelete(policyIds: [String], force: Bool? = nil) async throws(Google.Bigquery.Failure) {
        try await self.contract.projects.datasets.tables.rowAccessPolicies.batchDelete(
            projectId: self.projectId,
            datasetId: self.datasetId,
            tableId: self.tableId,
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.BatchDelete(policyIds: policyIds, force: force)
        )
    }

    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.Bigquery.Failure) -> Google.Bigquery.ListRowAccessPoliciesResponse {
        try await self.contract.projects.datasets.tables.rowAccessPolicies.list(
            projectId: self.projectId,
            datasetId: self.datasetId,
            tableId: self.tableId,
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        fields: String? = nil,
        creationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        etag: String? = nil,
        filterPredicate: String? = nil,
        grantees: [String]? = nil,
        lastModifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        rowAccessPolicyReference: Google.Bigquery.RowAccessPolicyReference? = nil
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.RowAccessPolicy {
        try await self.contract.projects.datasets.tables.rowAccessPolicies.create(
            projectId: self.projectId,
            datasetId: self.datasetId,
            tableId: self.tableId,
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.CreateQuery(fields: fields),
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.Create(
                creationTime: creationTime,
                etag: etag,
                filterPredicate: filterPredicate,
                grantees: grantees,
                lastModifiedTime: lastModifiedTime,
                rowAccessPolicyReference: rowAccessPolicyReference
            )
        )
    }
}
