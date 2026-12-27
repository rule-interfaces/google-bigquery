public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableReplicationInfo: Hashable, Sendable, JSON.Coded {
        @Named("replicatedSourceLastRefreshTime")
        public var replicatedSourceLastRefreshTime: Coder::Coder.Text<Int64>?
        @Named("replicationError")
        public var replicationError: Google.Bigquery.ErrorProto?
        @Named("replicationIntervalMs")
        public var replicationIntervalMs: Coder::Coder.Text<Int64>?
        @Named("replicationStatus")
        public var replicationStatus: Google.Bigquery.TableReplicationInfo.ReplicationStatus?
        @Named("sourceTable")
        public var sourceTable: Google.Bigquery.TableReference?

        public init(
            replicatedSourceLastRefreshTime: Coder::Coder.Text<Int64>? = nil,
            replicationError: Google.Bigquery.ErrorProto? = nil,
            replicationIntervalMs: Coder::Coder.Text<Int64>? = nil,
            replicationStatus: Google.Bigquery.TableReplicationInfo.ReplicationStatus? = nil,
            sourceTable: Google.Bigquery.TableReference? = nil
        ) {
            self.replicatedSourceLastRefreshTime = replicatedSourceLastRefreshTime
            self.replicationError = replicationError
            self.replicationIntervalMs = replicationIntervalMs
            self.replicationStatus = replicationStatus
            self.sourceTable = sourceTable
        }
    }
}

extension Google.Bigquery.TableReplicationInfo.ReplicationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REPLICATION_STATUS_UNSPECIFIED": .replicationStatusUnspecified
            case "ACTIVE": .active
            case "SOURCE_DELETED": .sourceDeleted
            case "PERMISSION_DENIED": .permissionDenied
            case "UNSUPPORTED_CONFIGURATION": .unsupportedConfiguration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .replicationStatusUnspecified: "REPLICATION_STATUS_UNSPECIFIED"
        case .active: "ACTIVE"
        case .sourceDeleted: "SOURCE_DELETED"
        case .permissionDenied: "PERMISSION_DENIED"
        case .unsupportedConfiguration: "UNSUPPORTED_CONFIGURATION"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.TableReplicationInfo {
    public enum ReplicationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case replicationStatusUnspecified
        case active
        case sourceDeleted
        case permissionDenied
        case unsupportedConfiguration
        case other(String)
    }
}
