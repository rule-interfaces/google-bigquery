public import Google_Bigquery_Types

extension Google.Bigquery.Path {
    public struct Projects: Sendable {
        package let contract: GoogleBigqueryContracts.API
    }
}

extension Google.Bigquery.Path {
    public var projects: Google.Bigquery.Path.Projects { .init(contract: contract) }
}

extension Google.Bigquery.Path.Projects {
    public func list(maxResults: UInt32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.Bigquery.Failure) -> Google.Bigquery.ProjectList {
        try await self.contract.projects.list(GoogleBigqueryContracts.API.Projects.Request.ListQuery(maxResults: maxResults, pageToken: pageToken, fields: fields))
    }
}
