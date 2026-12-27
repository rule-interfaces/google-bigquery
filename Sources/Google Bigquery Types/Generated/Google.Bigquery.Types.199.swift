public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableMetadataCacheUsage: Hashable, Sendable, JSON.Coded {
        public var explanation: String?
        @Named("pruningStats")
        public var pruningStats: Google.Bigquery.PruningStats?
        public var staleness: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("tableReference")
        public var tableReference: Google.Bigquery.TableReference?
        @Named("tableType")
        public var tableType: String?
        @Named("unusedReason")
        public var unusedReason: Google.Bigquery.TableMetadataCacheUsage.UnusedReason?

        public init(
            explanation: String? = nil,
            pruningStats: Google.Bigquery.PruningStats? = nil,
            staleness: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            tableReference: Google.Bigquery.TableReference? = nil,
            tableType: String? = nil,
            unusedReason: Google.Bigquery.TableMetadataCacheUsage.UnusedReason? = nil
        ) {
            self.explanation = explanation
            self.pruningStats = pruningStats
            self.staleness = staleness
            self.tableReference = tableReference
            self.tableType = tableType
            self.unusedReason = unusedReason
        }
    }
}

extension Google.Bigquery.TableMetadataCacheUsage.UnusedReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNUSED_REASON_UNSPECIFIED": .unusedReasonUnspecified
            case "EXCEEDED_MAX_STALENESS": .exceededMaxStaleness
            case "METADATA_CACHING_NOT_ENABLED": .metadataCachingNotEnabled
            case "OTHER_REASON": .otherReason
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unusedReasonUnspecified: "UNUSED_REASON_UNSPECIFIED"
        case .exceededMaxStaleness: "EXCEEDED_MAX_STALENESS"
        case .metadataCachingNotEnabled: "METADATA_CACHING_NOT_ENABLED"
        case .otherReason: "OTHER_REASON"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.TableMetadataCacheUsage {
    public enum UnusedReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unusedReasonUnspecified
        case exceededMaxStaleness
        case metadataCachingNotEnabled
        case otherReason
        case other(String)
    }
}
