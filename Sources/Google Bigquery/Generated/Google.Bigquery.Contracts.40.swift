public import Coder
public import Google_Bigquery_Types

extension Google.Bigquery.Path.Project {
    public struct QueryResults: Sendable {
        package let contract: GoogleBigqueryContracts.API
        package let projectId: String
        package let jobId: String
    }
}

extension Google.Bigquery.Path.Project {
    public func queryResults(_ jobId: String) -> Google.Bigquery.Path.Project.QueryResults { .init(contract: contract, projectId: projectId, jobId: jobId) }
}

extension Google.Bigquery.Path.Project.QueryResults {
    public func get(
        formatOptionsTimestampOutputFormat: GoogleBigqueryContracts.API.Projects.Queries.Request.GetQuery.FormatOptionsTimestampOutputFormat? = nil,
        formatOptionsUseInt64Timestamp: Bool? = nil,
        location: String? = nil,
        maxResults: UInt32? = nil,
        pageToken: String? = nil,
        startIndex: Coder::Coder.Text<UInt64>? = nil,
        timeoutMs: UInt32? = nil,
        fields: String? = nil
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.GetQueryResultsResponse {
        try await self.contract.projects.queries.get(
            projectId: self.projectId,
            jobId: self.jobId,
            GoogleBigqueryContracts.API.Projects.Queries.Request.GetQuery(
                formatOptionsTimestampOutputFormat: formatOptionsTimestampOutputFormat,
                formatOptionsUseInt64Timestamp: formatOptionsUseInt64Timestamp,
                location: location,
                maxResults: maxResults,
                pageToken: pageToken,
                startIndex: startIndex,
                timeoutMs: timeoutMs,
                fields: fields
            )
        )
    }
}
