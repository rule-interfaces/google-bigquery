public import Coder
public import Google_Bigquery_Types
public import Google_Protocol_Buffers

extension Google.Bigquery.Path.Project.Dataset {
    public struct Routine: Sendable {
        package let contract: GoogleBigqueryContracts.API
        package let projectId: String
        package let datasetId: String
        package let routineId: String
    }
}

extension Google.Bigquery.Path.Project.Dataset {
    public func routine(_ routineId: String) -> Google.Bigquery.Path.Project.Dataset.Routine { .init(contract: contract, projectId: projectId, datasetId: datasetId, routineId: routineId) }
}

extension Google.Bigquery.Path.Project.Dataset.Routine {
    public func get(readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Routine {
        try await self.contract.projects.datasets.routines.get(
            projectId: self.projectId,
            datasetId: self.datasetId,
            routineId: self.routineId,
            GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.GetQuery(readMask: readMask, fields: fields)
        )
    }

    public func replace(
        fields: String? = nil,
        arguments: [Google.Bigquery.Argument]? = nil,
        buildStatus: Google.Bigquery.RoutineBuildStatus? = nil,
        creationTime: Coder::Coder.Text<Int64>? = nil,
        dataGovernanceType: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Replace.DataGovernanceType? = nil,
        definitionBody: String? = nil,
        description: String? = nil,
        determinismLevel: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Replace.DeterminismLevel? = nil,
        etag: String? = nil,
        externalRuntimeOptions: Google.Bigquery.ExternalRuntimeOptions? = nil,
        importedLibraries: [String]? = nil,
        language: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Replace.Language? = nil,
        lastModifiedTime: Coder::Coder.Text<Int64>? = nil,
        pythonOptions: Google.Bigquery.PythonOptions? = nil,
        remoteFunctionOptions: Google.Bigquery.RemoteFunctionOptions? = nil,
        returnTableType: Google.Bigquery.StandardSqlTableType? = nil,
        returnType: Google.Bigquery.StandardSqlDataType? = nil,
        routineReference: Google.Bigquery.RoutineReference? = nil,
        routineType: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Replace.RoutineType? = nil,
        securityMode: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Replace.SecurityMode? = nil,
        sparkOptions: Google.Bigquery.SparkOptions? = nil,
        strictMode: Bool? = nil
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Routine {
        try await self.contract.projects.datasets.routines.replace(
            projectId: self.projectId,
            datasetId: self.datasetId,
            routineId: self.routineId,
            GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.ReplaceQuery(fields: fields),
            GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Replace(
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

    public func delete() async throws(Google.Bigquery.Failure) {
        try await self.contract.projects.datasets.routines.delete(projectId: self.projectId, datasetId: self.datasetId, routineId: self.routineId)
    }

    public func getIamPolicy(fields: String? = nil, options: Google.Bigquery.GetPolicyOptions? = nil) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Policy {
        try await self.contract.projects.datasets.routines.getIamPolicy(
            projectId: self.projectId,
            datasetId: self.datasetId,
            routineId: self.routineId,
            GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.GetIamPolicyQuery(fields: fields),
            GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.GetIamPolicy(options: options)
        )
    }

    public func setIamPolicy(
        policy: Google.Bigquery.Policy,
        fields: String? = nil,
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil
    ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Policy {
        try await self.contract.projects.datasets.routines.setIamPolicy(
            projectId: self.projectId,
            datasetId: self.datasetId,
            routineId: self.routineId,
            GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.SetIamPolicyQuery(fields: fields),
            GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.SetIamPolicy(policy: policy, updateMask: updateMask)
        )
    }

    public func testIamPermissions(fields: String? = nil, permissions: [String]? = nil) async throws(Google.Bigquery.Failure) -> Google.Bigquery.TestIamPermissionsResponse {
        try await self.contract.projects.datasets.routines.testIamPermissions(
            projectId: self.projectId,
            datasetId: self.datasetId,
            routineId: self.routineId,
            GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.TestIamPermissionsQuery(fields: fields),
            GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.TestIamPermissions(permissions: permissions)
        )
    }
}
