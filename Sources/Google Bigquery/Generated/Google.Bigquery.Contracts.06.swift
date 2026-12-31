public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import Google_Bigquery_Types
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleBigqueryContracts.API.Projects.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Routines: Routines.Interface, Sendable {
        public protocol Interface {
            func getIamPolicy(
                projectId: String,
                datasetId: String,
                routineId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.GetIamPolicyQuery,
                _ request: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.GetIamPolicy
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Policy
            func setIamPolicy(
                projectId: String,
                datasetId: String,
                routineId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.SetIamPolicyQuery,
                _ request: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.SetIamPolicy
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Policy
            func testIamPermissions(
                projectId: String,
                datasetId: String,
                routineId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.TestIamPermissionsQuery,
                _ request: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.TestIamPermissions
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.TestIamPermissionsResponse
            func get(
                projectId: String,
                datasetId: String,
                routineId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.GetQuery
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Routine
            func replace(
                projectId: String,
                datasetId: String,
                routineId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.ReplaceQuery,
                _ request: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Replace
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Routine
            func delete(projectId: String, datasetId: String, routineId: String) async throws(Google.Bigquery.Failure)
            func list(
                projectId: String,
                datasetId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.ListQuery
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.ListRoutinesResponse
            func create(
                projectId: String,
                datasetId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.CreateQuery,
                _ request: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Create
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Routine
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines: HTTP.Interface {}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "routines"
        \.routineId
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.GetQuery.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "routines"
        \.routineId
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Replace.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "routines"
        \.routineId
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.GetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "routines"
        HTTP.Segment.Value<String>(ending: ":getIamPolicy")
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.GetIamPolicyQuery.self)
        HTTP.Body.json(GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.GetIamPolicy.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "routines"
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.ListQuery.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "routines"
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.CreateQuery.self)
        HTTP.Body.json(GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Create.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.SetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "routines"
        HTTP.Segment.Value<String>(ending: ":setIamPolicy")
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.SetIamPolicyQuery.self)
        HTTP.Body.json(GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.SetIamPolicy.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.TestIamPermissions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "routines"
        HTTP.Segment.Value<String>(ending: ":testIamPermissions")
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.TestIamPermissionsQuery.self)
        HTTP.Body.json(GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.TestIamPermissions.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines {
    public enum Request {}
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("readMask")
        public var readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.readMask = readMask
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var arguments: [Google.Bigquery.Argument]?
        @Named("buildStatus")
        public var buildStatus: Google.Bigquery.RoutineBuildStatus?
        @Named("creationTime")
        public var creationTime: Coder::Coder.Text<Int64>?
        @Named("dataGovernanceType")
        public var dataGovernanceType: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Replace.DataGovernanceType?
        @Named("definitionBody")
        public var definitionBody: String?
        public var description: String?
        @Named("determinismLevel")
        public var determinismLevel: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Replace.DeterminismLevel?
        public var etag: String?
        @Named("externalRuntimeOptions")
        public var externalRuntimeOptions: Google.Bigquery.ExternalRuntimeOptions?
        @Named("importedLibraries")
        public var importedLibraries: [String]?
        public var language: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Replace.Language?
        @Named("lastModifiedTime")
        public var lastModifiedTime: Coder::Coder.Text<Int64>?
        @Named("pythonOptions")
        public var pythonOptions: Google.Bigquery.PythonOptions?
        @Named("remoteFunctionOptions")
        public var remoteFunctionOptions: Google.Bigquery.RemoteFunctionOptions?
        @Named("returnTableType")
        public var returnTableType: Google.Bigquery.StandardSqlTableType?
        @Named("returnType")
        public var returnType: Google.Bigquery.StandardSqlDataType?
        @Named("routineReference")
        public var routineReference: Google.Bigquery.RoutineReference?
        @Named("routineType")
        public var routineType: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Replace.RoutineType?
        @Named("securityMode")
        public var securityMode: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Replace.SecurityMode?
        @Named("sparkOptions")
        public var sparkOptions: Google.Bigquery.SparkOptions?
        @Named("strictMode")
        public var strictMode: Bool?

        @inline(never)
        public init(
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
        ) {
            self.arguments = arguments
            self.buildStatus = buildStatus
            self.creationTime = creationTime
            self.dataGovernanceType = dataGovernanceType
            self.definitionBody = definitionBody
            self.description = description
            self.determinismLevel = determinismLevel
            self.etag = etag
            self.externalRuntimeOptions = externalRuntimeOptions
            self.importedLibraries = importedLibraries
            self.language = language
            self.lastModifiedTime = lastModifiedTime
            self.pythonOptions = pythonOptions
            self.remoteFunctionOptions = remoteFunctionOptions
            self.returnTableType = returnTableType
            self.returnType = returnType
            self.routineReference = routineReference
            self.routineType = routineType
            self.securityMode = securityMode
            self.sparkOptions = sparkOptions
            self.strictMode = strictMode
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIamPolicyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIamPolicy: Hashable, Sendable, JSON.Coded {
        public var options: Google.Bigquery.GetPolicyOptions?

        public init(options: Google.Bigquery.GetPolicyOptions? = nil) {
            self.options = options
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("maxResults")
        public var maxResults: UInt32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("readMask")
        public var readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(filter: String? = nil, maxResults: UInt32? = nil, pageToken: String? = nil, readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.filter = filter
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.readMask = readMask
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var arguments: [Google.Bigquery.Argument]?
        @Named("buildStatus")
        public var buildStatus: Google.Bigquery.RoutineBuildStatus?
        @Named("creationTime")
        public var creationTime: Coder::Coder.Text<Int64>?
        @Named("dataGovernanceType")
        public var dataGovernanceType: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Create.DataGovernanceType?
        @Named("definitionBody")
        public var definitionBody: String?
        public var description: String?
        @Named("determinismLevel")
        public var determinismLevel: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Create.DeterminismLevel?
        public var etag: String?
        @Named("externalRuntimeOptions")
        public var externalRuntimeOptions: Google.Bigquery.ExternalRuntimeOptions?
        @Named("importedLibraries")
        public var importedLibraries: [String]?
        public var language: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Create.Language?
        @Named("lastModifiedTime")
        public var lastModifiedTime: Coder::Coder.Text<Int64>?
        @Named("pythonOptions")
        public var pythonOptions: Google.Bigquery.PythonOptions?
        @Named("remoteFunctionOptions")
        public var remoteFunctionOptions: Google.Bigquery.RemoteFunctionOptions?
        @Named("returnTableType")
        public var returnTableType: Google.Bigquery.StandardSqlTableType?
        @Named("returnType")
        public var returnType: Google.Bigquery.StandardSqlDataType?
        @Named("routineReference")
        public var routineReference: Google.Bigquery.RoutineReference?
        @Named("routineType")
        public var routineType: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Create.RoutineType?
        @Named("securityMode")
        public var securityMode: GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Create.SecurityMode?
        @Named("sparkOptions")
        public var sparkOptions: Google.Bigquery.SparkOptions?
        @Named("strictMode")
        public var strictMode: Bool?

        @inline(never)
        public init(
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
        ) {
            self.arguments = arguments
            self.buildStatus = buildStatus
            self.creationTime = creationTime
            self.dataGovernanceType = dataGovernanceType
            self.definitionBody = definitionBody
            self.description = description
            self.determinismLevel = determinismLevel
            self.etag = etag
            self.externalRuntimeOptions = externalRuntimeOptions
            self.importedLibraries = importedLibraries
            self.language = language
            self.lastModifiedTime = lastModifiedTime
            self.pythonOptions = pythonOptions
            self.remoteFunctionOptions = remoteFunctionOptions
            self.returnTableType = returnTableType
            self.returnType = returnType
            self.routineReference = routineReference
            self.routineType = routineType
            self.securityMode = securityMode
            self.sparkOptions = sparkOptions
            self.strictMode = strictMode
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetIamPolicyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetIamPolicy: Hashable, Sendable, JSON.Coded {
        public var policy: Google.Bigquery.Policy
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?

        public init(policy: Google.Bigquery.Policy, updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil) {
            self.policy = policy
            self.updateMask = updateMask
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TestIamPermissionsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestIamPermissions: Hashable, Sendable, JSON.Coded {
        public var permissions: [String]?

        public init(permissions: [String]? = nil) {
            self.permissions = permissions
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Replace.DataGovernanceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATA_GOVERNANCE_TYPE_UNSPECIFIED": .dataGovernanceTypeUnspecified
            case "DATA_MASKING": .dataMasking
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataGovernanceTypeUnspecified: "DATA_GOVERNANCE_TYPE_UNSPECIFIED"
        case .dataMasking: "DATA_MASKING"
        case .other(let value): value
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Replace.DeterminismLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DETERMINISM_LEVEL_UNSPECIFIED": .determinismLevelUnspecified
            case "DETERMINISTIC": .deterministic
            case "NOT_DETERMINISTIC": .notDeterministic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determinismLevelUnspecified: "DETERMINISM_LEVEL_UNSPECIFIED"
        case .deterministic: "DETERMINISTIC"
        case .notDeterministic: "NOT_DETERMINISTIC"
        case .other(let value): value
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Replace.Language {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LANGUAGE_UNSPECIFIED": .languageUnspecified
            case "SQL": .sql
            case "JAVASCRIPT": .javascript
            case "PYTHON": .python
            case "JAVA": .java
            case "SCALA": .scala
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .languageUnspecified: "LANGUAGE_UNSPECIFIED"
        case .sql: "SQL"
        case .javascript: "JAVASCRIPT"
        case .python: "PYTHON"
        case .java: "JAVA"
        case .scala: "SCALA"
        case .other(let value): value
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Replace.RoutineType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ROUTINE_TYPE_UNSPECIFIED": .routineTypeUnspecified
            case "SCALAR_FUNCTION": .scalarFunction
            case "PROCEDURE": .procedure
            case "TABLE_VALUED_FUNCTION": .tableValuedFunction
            case "AGGREGATE_FUNCTION": .aggregateFunction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .routineTypeUnspecified: "ROUTINE_TYPE_UNSPECIFIED"
        case .scalarFunction: "SCALAR_FUNCTION"
        case .procedure: "PROCEDURE"
        case .tableValuedFunction: "TABLE_VALUED_FUNCTION"
        case .aggregateFunction: "AGGREGATE_FUNCTION"
        case .other(let value): value
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Replace.SecurityMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SECURITY_MODE_UNSPECIFIED": .securityModeUnspecified
            case "DEFINER": .definer
            case "INVOKER": .invoker
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .securityModeUnspecified: "SECURITY_MODE_UNSPECIFIED"
        case .definer: "DEFINER"
        case .invoker: "INVOKER"
        case .other(let value): value
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Replace {
    public enum DataGovernanceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataGovernanceTypeUnspecified
        case dataMasking
        case other(String)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Replace {
    public enum DeterminismLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determinismLevelUnspecified
        case deterministic
        case notDeterministic
        case other(String)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Replace {
    public enum Language: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case languageUnspecified
        case sql
        case javascript
        case python
        case java
        case scala
        case other(String)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Replace {
    public enum RoutineType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case routineTypeUnspecified
        case scalarFunction
        case procedure
        case tableValuedFunction
        case aggregateFunction
        case other(String)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Replace {
    public enum SecurityMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case securityModeUnspecified
        case definer
        case invoker
        case other(String)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Create.DataGovernanceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATA_GOVERNANCE_TYPE_UNSPECIFIED": .dataGovernanceTypeUnspecified
            case "DATA_MASKING": .dataMasking
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataGovernanceTypeUnspecified: "DATA_GOVERNANCE_TYPE_UNSPECIFIED"
        case .dataMasking: "DATA_MASKING"
        case .other(let value): value
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Create.DeterminismLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DETERMINISM_LEVEL_UNSPECIFIED": .determinismLevelUnspecified
            case "DETERMINISTIC": .deterministic
            case "NOT_DETERMINISTIC": .notDeterministic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determinismLevelUnspecified: "DETERMINISM_LEVEL_UNSPECIFIED"
        case .deterministic: "DETERMINISTIC"
        case .notDeterministic: "NOT_DETERMINISTIC"
        case .other(let value): value
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Create.Language {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LANGUAGE_UNSPECIFIED": .languageUnspecified
            case "SQL": .sql
            case "JAVASCRIPT": .javascript
            case "PYTHON": .python
            case "JAVA": .java
            case "SCALA": .scala
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .languageUnspecified: "LANGUAGE_UNSPECIFIED"
        case .sql: "SQL"
        case .javascript: "JAVASCRIPT"
        case .python: "PYTHON"
        case .java: "JAVA"
        case .scala: "SCALA"
        case .other(let value): value
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Create.RoutineType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ROUTINE_TYPE_UNSPECIFIED": .routineTypeUnspecified
            case "SCALAR_FUNCTION": .scalarFunction
            case "PROCEDURE": .procedure
            case "TABLE_VALUED_FUNCTION": .tableValuedFunction
            case "AGGREGATE_FUNCTION": .aggregateFunction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .routineTypeUnspecified: "ROUTINE_TYPE_UNSPECIFIED"
        case .scalarFunction: "SCALAR_FUNCTION"
        case .procedure: "PROCEDURE"
        case .tableValuedFunction: "TABLE_VALUED_FUNCTION"
        case .aggregateFunction: "AGGREGATE_FUNCTION"
        case .other(let value): value
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Create.SecurityMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SECURITY_MODE_UNSPECIFIED": .securityModeUnspecified
            case "DEFINER": .definer
            case "INVOKER": .invoker
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .securityModeUnspecified: "SECURITY_MODE_UNSPECIFIED"
        case .definer: "DEFINER"
        case .invoker: "INVOKER"
        case .other(let value): value
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Create {
    public enum DataGovernanceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataGovernanceTypeUnspecified
        case dataMasking
        case other(String)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Create {
    public enum DeterminismLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determinismLevelUnspecified
        case deterministic
        case notDeterministic
        case other(String)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Create {
    public enum Language: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case languageUnspecified
        case sql
        case javascript
        case python
        case java
        case scala
        case other(String)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Create {
    public enum RoutineType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case routineTypeUnspecified
        case scalarFunction
        case procedure
        case tableValuedFunction
        case aggregateFunction
        case other(String)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Routines.Request.Create {
    public enum SecurityMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case securityModeUnspecified
        case definer
        case invoker
        case other(String)
    }
}
