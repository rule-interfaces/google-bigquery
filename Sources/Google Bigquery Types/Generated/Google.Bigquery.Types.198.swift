public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaterializedView: Hashable, Sendable, JSON.Coded {
        public var chosen: Bool?
        @Named("estimatedBytesSaved")
        public var estimatedBytesSaved: Coder::Coder.Text<Int64>?
        @Named("rejectedReason")
        public var rejectedReason: Google.Bigquery.MaterializedView.RejectedReason?
        @Named("tableReference")
        public var tableReference: Google.Bigquery.TableReference?

        public init(
            chosen: Bool? = nil,
            estimatedBytesSaved: Coder::Coder.Text<Int64>? = nil,
            rejectedReason: Google.Bigquery.MaterializedView.RejectedReason? = nil,
            tableReference: Google.Bigquery.TableReference? = nil
        ) {
            self.chosen = chosen
            self.estimatedBytesSaved = estimatedBytesSaved
            self.rejectedReason = rejectedReason
            self.tableReference = tableReference
        }
    }
}

extension Google.Bigquery.MaterializedView.RejectedReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REJECTED_REASON_UNSPECIFIED": .rejectedReasonUnspecified
            case "NO_DATA": .noData
            case "COST": .cost
            case "BASE_TABLE_TRUNCATED": .baseTableTruncated
            case "BASE_TABLE_DATA_CHANGE": .baseTableDataChange
            case "BASE_TABLE_PARTITION_EXPIRATION_CHANGE": .baseTablePartitionExpirationChange
            case "BASE_TABLE_EXPIRED_PARTITION": .baseTableExpiredPartition
            case "BASE_TABLE_INCOMPATIBLE_METADATA_CHANGE": .baseTableIncompatibleMetadataChange
            case "TIME_ZONE": .timeZone
            case "OUT_OF_TIME_TRAVEL_WINDOW": .outOfTimeTravelWindow
            case "BASE_TABLE_FINE_GRAINED_SECURITY_POLICY": .baseTableFineGrainedSecurityPolicy
            case "BASE_TABLE_TOO_STALE": .baseTableTooStale
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rejectedReasonUnspecified: "REJECTED_REASON_UNSPECIFIED"
        case .noData: "NO_DATA"
        case .cost: "COST"
        case .baseTableTruncated: "BASE_TABLE_TRUNCATED"
        case .baseTableDataChange: "BASE_TABLE_DATA_CHANGE"
        case .baseTablePartitionExpirationChange: "BASE_TABLE_PARTITION_EXPIRATION_CHANGE"
        case .baseTableExpiredPartition: "BASE_TABLE_EXPIRED_PARTITION"
        case .baseTableIncompatibleMetadataChange: "BASE_TABLE_INCOMPATIBLE_METADATA_CHANGE"
        case .timeZone: "TIME_ZONE"
        case .outOfTimeTravelWindow: "OUT_OF_TIME_TRAVEL_WINDOW"
        case .baseTableFineGrainedSecurityPolicy: "BASE_TABLE_FINE_GRAINED_SECURITY_POLICY"
        case .baseTableTooStale: "BASE_TABLE_TOO_STALE"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.MaterializedView {
    public enum RejectedReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rejectedReasonUnspecified
        case noData
        case cost
        case baseTableTruncated
        case baseTableDataChange
        case baseTablePartitionExpirationChange
        case baseTableExpiredPartition
        case baseTableIncompatibleMetadataChange
        case timeZone
        case outOfTimeTravelWindow
        case baseTableFineGrainedSecurityPolicy
        case baseTableTooStale
        case other(String)
    }
}
