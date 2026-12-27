public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobConfigurationTableCopy: Hashable, Sendable, JSON.Coded {
        @Named("createDisposition")
        public var createDisposition: String?
        @Named("destinationEncryptionConfiguration")
        public var destinationEncryptionConfiguration: Google.Bigquery.EncryptionConfiguration?
        @Named("destinationExpirationTime")
        public var destinationExpirationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("destinationTable")
        public var destinationTable: Google.Bigquery.TableReference?
        @Named("operationType")
        public var operationType: Google.Bigquery.JobConfigurationTableCopy.OperationType?
        @Named("recoverFromFailsafeStorage")
        public var recoverFromFailsafeStorage: Bool?
        @Named("sourceTable")
        public var sourceTable: Google.Bigquery.TableReference?
        @Named("sourceTables")
        public var sourceTables: [Google.Bigquery.TableReference]?
        @Named("writeDisposition")
        public var writeDisposition: String?

        public init(
            createDisposition: String? = nil,
            destinationEncryptionConfiguration: Google.Bigquery.EncryptionConfiguration? = nil,
            destinationExpirationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            destinationTable: Google.Bigquery.TableReference? = nil,
            operationType: Google.Bigquery.JobConfigurationTableCopy.OperationType? = nil,
            recoverFromFailsafeStorage: Bool? = nil,
            sourceTable: Google.Bigquery.TableReference? = nil,
            sourceTables: [Google.Bigquery.TableReference]? = nil,
            writeDisposition: String? = nil
        ) {
            self.createDisposition = createDisposition
            self.destinationEncryptionConfiguration = destinationEncryptionConfiguration
            self.destinationExpirationTime = destinationExpirationTime
            self.destinationTable = destinationTable
            self.operationType = operationType
            self.recoverFromFailsafeStorage = recoverFromFailsafeStorage
            self.sourceTable = sourceTable
            self.sourceTables = sourceTables
            self.writeDisposition = writeDisposition
        }
    }
}

extension Google.Bigquery.JobConfigurationTableCopy.OperationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPERATION_TYPE_UNSPECIFIED": .operationTypeUnspecified
            case "COPY": .copy
            case "SNAPSHOT": .snapshot
            case "RESTORE": .restore
            case "CLONE": .clone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .operationTypeUnspecified: "OPERATION_TYPE_UNSPECIFIED"
        case .copy: "COPY"
        case .snapshot: "SNAPSHOT"
        case .restore: "RESTORE"
        case .clone: "CLONE"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.JobConfigurationTableCopy {
    public enum OperationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case operationTypeUnspecified
        case copy
        case snapshot
        case restore
        case clone
        case other(String)
    }
}
