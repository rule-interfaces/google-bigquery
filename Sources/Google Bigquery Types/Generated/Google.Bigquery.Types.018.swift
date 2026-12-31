public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Routine: Hashable, Sendable, JSON.Coded {
        public var arguments: [Google.Bigquery.Argument]?
        @Named("buildStatus")
        public var buildStatus: Google.Bigquery.RoutineBuildStatus?
        @Named("creationTime")
        public var creationTime: Coder::Coder.Text<Int64>?
        @Named("dataGovernanceType")
        public var dataGovernanceType: Google.Bigquery.Routine.DataGovernanceType?
        @Named("definitionBody")
        public var definitionBody: String?
        public var description: String?
        @Named("determinismLevel")
        public var determinismLevel: Google.Bigquery.Routine.DeterminismLevel?
        public var etag: String?
        @Named("externalRuntimeOptions")
        public var externalRuntimeOptions: Google.Bigquery.ExternalRuntimeOptions?
        @Named("importedLibraries")
        public var importedLibraries: [String]?
        public var language: Google.Bigquery.Routine.Language?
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
        public var routineType: Google.Bigquery.Routine.RoutineType?
        @Named("securityMode")
        public var securityMode: Google.Bigquery.Routine.SecurityMode?
        @Named("sparkOptions")
        public var sparkOptions: Google.Bigquery.SparkOptions?
        @Named("strictMode")
        public var strictMode: Bool?

        @inline(never)
        public init(
            arguments: [Google.Bigquery.Argument]? = nil,
            buildStatus: Google.Bigquery.RoutineBuildStatus? = nil,
            creationTime: Coder::Coder.Text<Int64>? = nil,
            dataGovernanceType: Google.Bigquery.Routine.DataGovernanceType? = nil,
            definitionBody: String? = nil,
            description: String? = nil,
            determinismLevel: Google.Bigquery.Routine.DeterminismLevel? = nil,
            etag: String? = nil,
            externalRuntimeOptions: Google.Bigquery.ExternalRuntimeOptions? = nil,
            importedLibraries: [String]? = nil,
            language: Google.Bigquery.Routine.Language? = nil,
            lastModifiedTime: Coder::Coder.Text<Int64>? = nil,
            pythonOptions: Google.Bigquery.PythonOptions? = nil,
            remoteFunctionOptions: Google.Bigquery.RemoteFunctionOptions? = nil,
            returnTableType: Google.Bigquery.StandardSqlTableType? = nil,
            returnType: Google.Bigquery.StandardSqlDataType? = nil,
            routineReference: Google.Bigquery.RoutineReference? = nil,
            routineType: Google.Bigquery.Routine.RoutineType? = nil,
            securityMode: Google.Bigquery.Routine.SecurityMode? = nil,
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

extension Google.Bigquery.Routine.DataGovernanceType {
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

extension Google.Bigquery.Routine.DeterminismLevel {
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

extension Google.Bigquery.Routine.Language {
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

extension Google.Bigquery.Routine.RoutineType {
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

extension Google.Bigquery.Routine.SecurityMode {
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

extension Google.Bigquery.Routine {
    public enum DataGovernanceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataGovernanceTypeUnspecified
        case dataMasking
        case other(String)
    }
}

extension Google.Bigquery.Routine {
    public enum DeterminismLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determinismLevelUnspecified
        case deterministic
        case notDeterministic
        case other(String)
    }
}

extension Google.Bigquery.Routine {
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

extension Google.Bigquery.Routine {
    public enum RoutineType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case routineTypeUnspecified
        case scalarFunction
        case procedure
        case tableValuedFunction
        case aggregateFunction
        case other(String)
    }
}

extension Google.Bigquery.Routine {
    public enum SecurityMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case securityModeUnspecified
        case definer
        case invoker
        case other(String)
    }
}
