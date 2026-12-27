public import Google_Bigquery_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import IETF_RFC_3986

extension Google.Bigquery.Path.Projects.Resumable {
    public struct Jobs: Sendable {
        package let contract: GoogleBigqueryContracts.API
    }
}

extension Google.Bigquery.Path.Projects.Resumable {
    public var jobs: Google.Bigquery.Path.Projects.Resumable.Jobs { .init(contract: contract) }
}

extension Google.Bigquery.Path.Projects.Resumable.Jobs {
    public func send(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleBigqueryContracts.API.Projects.Resumable.Jobs.Request.SendHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Google.Bigquery.Failure) -> GoogleBigqueryContracts.API.Projects.Resumable.Jobs.Reply.SendReply {
        try await self.contract.projects.resumable.jobs.send(url: url, headers, request).body
    }

    public func sendReply(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleBigqueryContracts.API.Projects.Resumable.Jobs.Request.SendHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Google.Bigquery.Failure)
        -> HTTP.Reply.Message<GoogleBigqueryContracts.API.Projects.Resumable.Jobs.Reply.SendHeaders, GoogleBigqueryContracts.API.Projects.Resumable.Jobs.Reply.SendReply>
    {
        try await self.contract.projects.resumable.jobs.send(url: url, headers, request)
    }
}
