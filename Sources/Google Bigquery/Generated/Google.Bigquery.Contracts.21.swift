public import Google_Bigquery_Types

extension Google.Bigquery.Path {
    public struct Project: Sendable {
        package let contract: GoogleBigqueryContracts.API
        package let projectId: String
    }
}

extension Google.Bigquery.Path {
    public func project(_ projectId: String) -> Google.Bigquery.Path.Project { .init(contract: contract, projectId: projectId) }
}
