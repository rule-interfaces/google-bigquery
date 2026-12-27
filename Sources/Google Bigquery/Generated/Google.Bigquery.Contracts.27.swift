public import Google_Bigquery_Types

extension Google.Bigquery.Path.Project {
    public struct ServiceAccount: Sendable {
        package let contract: GoogleBigqueryContracts.API
        package let projectId: String
    }
}

extension Google.Bigquery.Path.Project {
    public var serviceAccount: Google.Bigquery.Path.Project.ServiceAccount { .init(contract: contract, projectId: projectId) }
}

extension Google.Bigquery.Path.Project.ServiceAccount {
    public func get() async throws(Google.Bigquery.Failure) -> Google.Bigquery.GetServiceAccountResponse { try await self.contract.projects.serviceAccount.get(projectId: self.projectId) }
}
