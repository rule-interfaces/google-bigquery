public import Google_Bigquery_Types

extension Google.Bigquery.Path.Projects {
    public struct Resumable: Sendable {
        package let contract: GoogleBigqueryContracts.API
    }
}

extension Google.Bigquery.Path.Projects {
    public var resumable: Google.Bigquery.Path.Projects.Resumable { .init(contract: contract) }
}
