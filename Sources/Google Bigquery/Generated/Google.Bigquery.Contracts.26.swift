public import Coder
public import Google_Bigquery_Types

extension Google.Bigquery.Path.Project {
    public struct Queries: Sendable {
        package let contract: GoogleBigqueryContracts.API
        package let projectId: String
    }
}

extension Google.Bigquery.Path.Project {
    public var queries: Google.Bigquery.Path.Project.Queries { .init(contract: contract, projectId: projectId) }
}

extension Google.Bigquery.Path.Project.Queries {
    public func create(
        query: String,
        fields: String? = nil,
        arrowSerializationOptions: Google.Bigquery.ArrowSerializationOptions? = nil,
        connectionProperties: [Google.Bigquery.ConnectionProperty]? = nil,
        continuous: Bool? = nil,
        createSession: Bool? = nil,
        defaultDataset: Google.Bigquery.DatasetReference? = nil,
        destinationEncryptionConfiguration: Google.Bigquery.EncryptionConfiguration? = nil,
        dryRun: Bool? = nil,
        formatOptions: Google.Bigquery.DataFormatOptions? = nil,
        jobCreationMode: GoogleBigqueryContracts.API.Projects.Queries.Request.Create.JobCreationMode? = nil,
        jobTimeoutMs: Coder::Coder.Text<Int64>? = nil,
        kind: String? = nil,
        labels: [String: String]? = nil,
        location: String? = nil,
        maxResults: UInt32? = nil,
        maxSlots: Int32? = nil,
        maximumBytesBilled: Coder::Coder.Text<Int64>? = nil,
        parameterMode: String? = nil,
        preserveNulls: Bool? = nil,
        queryParameters: [Google.Bigquery.QueryParameter]? = nil,
        queryResultsFormat: GoogleBigqueryContracts.API.Projects.Queries.Request.Create.QueryResultsFormat? = nil,
        requestId: String? = nil,
        reservation: String? = nil,
        secureContext: Google.Bigquery.SecureContext? = nil,
        timeoutMs: UInt32? = nil,
        useLegacySql: Bool? = nil,
        useQueryCache: Bool? = nil,
        writeIncrementalResults: Bool? = nil
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.QueryResponse {
        try await self.contract.projects.queries.create(
            projectId: self.projectId,
            GoogleBigqueryContracts.API.Projects.Queries.Request.CreateQuery(fields: fields),
            GoogleBigqueryContracts.API.Projects.Queries.Request.Create(
                query: query,
                arrowSerializationOptions: arrowSerializationOptions,
                connectionProperties: connectionProperties,
                continuous: continuous,
                createSession: createSession,
                defaultDataset: defaultDataset,
                destinationEncryptionConfiguration: destinationEncryptionConfiguration,
                dryRun: dryRun,
                formatOptions: formatOptions,
                jobCreationMode: jobCreationMode,
                jobTimeoutMs: jobTimeoutMs,
                kind: kind,
                labels: labels,
                location: location,
                maxResults: maxResults,
                maxSlots: maxSlots,
                maximumBytesBilled: maximumBytesBilled,
                parameterMode: parameterMode,
                preserveNulls: preserveNulls,
                queryParameters: queryParameters,
                queryResultsFormat: queryResultsFormat,
                requestId: requestId,
                reservation: reservation,
                secureContext: secureContext,
                timeoutMs: timeoutMs,
                useLegacySql: useLegacySql,
                useQueryCache: useQueryCache,
                writeIncrementalResults: writeIncrementalResults
            )
        )
    }
}
