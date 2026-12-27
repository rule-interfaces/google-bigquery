public import Google_Bigquery_Types

extension Google.Bigquery {
    public struct Path: Sendable {
        package let contract: GoogleBigqueryContracts.API

        public init(_ api: GoogleBigqueryContracts.API) { contract = api }
    }
}
