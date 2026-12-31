public import Coder
public import Google_Bigquery_Types

extension Google.Bigquery.Path.Project.Dataset.Table {
    public struct Data: Sendable {
        package let contract: GoogleBigqueryContracts.API
        package let projectId: String
        package let datasetId: String
        package let tableId: String
    }
}

extension Google.Bigquery.Path.Project.Dataset.Table {
    public var data: Google.Bigquery.Path.Project.Dataset.Table.Data { .init(contract: contract, projectId: projectId, datasetId: datasetId, tableId: tableId) }
}

extension Google.Bigquery.Path.Project.Dataset.Table.Data {
    public func list(
        formatOptionsTimestampOutputFormat: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Data.Request.ListQuery.FormatOptionsTimestampOutputFormat? = nil,
        formatOptionsUseInt64Timestamp: Bool? = nil,
        maxResults: UInt32? = nil,
        pageToken: String? = nil,
        selectedFields: String? = nil,
        startIndex: Coder::Coder.Text<UInt64>? = nil,
        fields: String? = nil
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.TableDataList {
        try await self.contract.projects.datasets.tables.data.list(
            projectId: self.projectId,
            datasetId: self.datasetId,
            tableId: self.tableId,
            GoogleBigqueryContracts.API.Projects.Datasets.Tables.Data.Request.ListQuery(
                formatOptionsTimestampOutputFormat: formatOptionsTimestampOutputFormat,
                formatOptionsUseInt64Timestamp: formatOptionsUseInt64Timestamp,
                maxResults: maxResults,
                pageToken: pageToken,
                selectedFields: selectedFields,
                startIndex: startIndex,
                fields: fields
            )
        )
    }
}
