public import Coder
public import Google_Bigquery_Types

extension Google.Bigquery.Path.Project {
    public struct Jobs: Sendable {
        package let contract: GoogleBigqueryContracts.API
        package let projectId: String
    }
}

extension Google.Bigquery.Path.Project {
    public var jobs: Google.Bigquery.Path.Project.Jobs { .init(contract: contract, projectId: projectId) }
}

extension Google.Bigquery.Path.Project.Jobs {
    public func list(
        allUsers: Bool? = nil,
        maxCreationTime: Coder::Coder.Text<UInt64>? = nil,
        maxResults: UInt32? = nil,
        minCreationTime: Coder::Coder.Text<UInt64>? = nil,
        pageToken: String? = nil,
        parentJobId: String? = nil,
        projection: GoogleBigqueryContracts.API.Projects.Jobs.Request.ListQuery.Projection? = nil,
        stateFilter: [GoogleBigqueryContracts.API.Projects.Jobs.Request.ListQuery.StateFilter]? = nil,
        fields: String? = nil
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.JobList {
        try await self.contract.projects.jobs.list(
            projectId: self.projectId,
            GoogleBigqueryContracts.API.Projects.Jobs.Request.ListQuery(
                allUsers: allUsers,
                maxCreationTime: maxCreationTime,
                maxResults: maxResults,
                minCreationTime: minCreationTime,
                pageToken: pageToken,
                parentJobId: parentJobId,
                projection: projection,
                stateFilter: stateFilter,
                fields: fields
            )
        )
    }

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
        userEmail: String? = nil
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Job {
        try await self.contract.projects.jobs.create(
            projectId: self.projectId,
            GoogleBigqueryContracts.API.Projects.Jobs.Request.CreateQuery(fields: fields),
            GoogleBigqueryContracts.API.Projects.Jobs.Request.Create(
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
