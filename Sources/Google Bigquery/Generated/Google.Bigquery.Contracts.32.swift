public import Coder
public import Google_Bigquery_Types
public import Google_Protocol_Buffers

extension Google.Bigquery.Path.Project.Dataset {
    public struct Routines: Sendable {
        package let contract: GoogleBigqueryContracts.API
        package let projectId: String
        package let datasetId: String
    }
}

extension Google.Bigquery.Path.Project.Dataset {
    public var routines: Google.Bigquery.Path.Project.Dataset.Routines { .init(contract: contract, projectId: projectId, datasetId: datasetId) }
}

extension Google.Bigquery.Path.Project.Dataset.Routines {
    public func list(
        filter: String? = nil,
        maxResults: UInt32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.ListRoutinesResponse {
        try await self.contract.projects.datasets.routines.list(
            projectId: self.projectId,
            datasetId: self.datasetId,
            GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.ListQuery(filter: filter, maxResults: maxResults, pageToken: pageToken, readMask: readMask, fields: fields)
        )
    }

    public func create(
        fields: String? = nil,
        arguments: [Google.Bigquery.Argument]? = nil,
        buildStatus: Google.Bigquery.RoutineBuildStatus? = nil,
        creationTime: Coder::Coder.Text<Int64>? = nil,
        dataGovernanceType: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Create.DataGovernanceType? = nil,
        definitionBody: String? = nil,
        description: String? = nil,
        determinismLevel: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Create.DeterminismLevel? = nil,
        etag: String? = nil,
        externalRuntimeOptions: Google.Bigquery.ExternalRuntimeOptions? = nil,
        importedLibraries: [String]? = nil,
        language: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Create.Language? = nil,
        lastModifiedTime: Coder::Coder.Text<Int64>? = nil,
        pythonOptions: Google.Bigquery.PythonOptions? = nil,
        remoteFunctionOptions: Google.Bigquery.RemoteFunctionOptions? = nil,
        returnTableType: Google.Bigquery.StandardSqlTableType? = nil,
        returnType: Google.Bigquery.StandardSqlDataType? = nil,
        routineReference: Google.Bigquery.RoutineReference? = nil,
        routineType: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Create.RoutineType? = nil,
        securityMode: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Create.SecurityMode? = nil,
        sparkOptions: Google.Bigquery.SparkOptions? = nil,
        strictMode: Bool? = nil
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Routine {
        try await self.contract.projects.datasets.routines.create(
            projectId: self.projectId,
            datasetId: self.datasetId,
            GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.CreateQuery(fields: fields),
            GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Create(
                arguments: arguments,
                buildStatus: buildStatus,
                creationTime: creationTime,
                dataGovernanceType: dataGovernanceType,
                definitionBody: definitionBody,
                description: description,
                determinismLevel: determinismLevel,
                etag: etag,
                externalRuntimeOptions: externalRuntimeOptions,
                importedLibraries: importedLibraries,
                language: language,
                lastModifiedTime: lastModifiedTime,
                pythonOptions: pythonOptions,
                remoteFunctionOptions: remoteFunctionOptions,
                returnTableType: returnTableType,
                returnType: returnType,
                routineReference: routineReference,
                routineType: routineType,
                securityMode: securityMode,
                sparkOptions: sparkOptions,
                strictMode: strictMode
            )
        )
    }
}
