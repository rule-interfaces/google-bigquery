public import Google_Bigquery_Types
public import HTTP
public import HTTP_Router_Reply

extension Google.Bigquery.Path.Project.Jobs {
    public struct Resumable: Sendable {
        package let contract: GoogleBigqueryContracts.API
        package let projectId: String
    }
}

extension Google.Bigquery.Path.Project.Jobs {
    public var resumable: Google.Bigquery.Path.Project.Jobs.Resumable { .init(contract: contract, projectId: projectId) }
}

extension Google.Bigquery.Path.Project.Jobs.Resumable {
    public func create(
        fields: String? = nil,
        configuration: Google.Bigquery.JobConfiguration? = nil,
        etag: String? = nil,
        id: String? = nil,
        jobCreationReason: Google.Bigquery.JobCreationReason? = nil,
        jobReference: Google.Bigquery.JobReference? = nil,
        kind: String? = nil,
        principalSubject: String? = nil,
        selfLink: String? = nil,
        statistics: Google.Bigquery.JobStatistics? = nil,
        status: Google.Bigquery.JobStatus? = nil,
        userEmail: String? = nil,
        xUploadContentType: String? = nil,
        xUploadContentLength: Int64? = nil
    ) async throws(Google.Bigquery.Failure) {
        _ = try await self.contract.projects.jobs.resumable.create(
            projectId: self.projectId,
            GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Request.CreateQuery(fields: fields),
            GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Request.CreateHeaders(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength),
            GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Request.Create(
                configuration: configuration,
                etag: etag,
                id: id,
                jobCreationReason: jobCreationReason,
                jobReference: jobReference,
                kind: kind,
                principalSubject: principalSubject,
                selfLink: selfLink,
                statistics: statistics,
                status: status,
                userEmail: userEmail
            )
        )
    }

    public func createReply(
        fields: String? = nil,
        configuration: Google.Bigquery.JobConfiguration? = nil,
        etag: String? = nil,
        id: String? = nil,
        jobCreationReason: Google.Bigquery.JobCreationReason? = nil,
        jobReference: Google.Bigquery.JobReference? = nil,
        kind: String? = nil,
        principalSubject: String? = nil,
        selfLink: String? = nil,
        statistics: Google.Bigquery.JobStatistics? = nil,
        status: Google.Bigquery.JobStatus? = nil,
        userEmail: String? = nil,
        xUploadContentType: String? = nil,
        xUploadContentLength: Int64? = nil
    ) async throws(Google.Bigquery.Failure) -> HTTP.Reply.Message<GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Reply.CreateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.projects.jobs.resumable.create(
            projectId: self.projectId,
            GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Request.CreateQuery(fields: fields),
            GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Request.CreateHeaders(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength),
            GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Request.Create(
                configuration: configuration,
                etag: etag,
                id: id,
                jobCreationReason: jobCreationReason,
                jobReference: jobReference,
                kind: kind,
                principalSubject: principalSubject,
                selfLink: selfLink,
                statistics: statistics,
                status: status,
                userEmail: userEmail
            )
        )
    }
}
