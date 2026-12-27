import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchStatistics: Hashable, Sendable, JSON.Coded {
        @Named("indexPruningStats")
        public var indexPruningStats: [Google.Bigquery.IndexPruningStats]?
        @Named("indexUnusedReasons")
        public var indexUnusedReasons: [Google.Bigquery.IndexUnusedReason]?
        @Named("indexUsageMode")
        public var indexUsageMode: Google.Bigquery.SearchStatistics.IndexUsageMode?

        public init(
            indexPruningStats: [Google.Bigquery.IndexPruningStats]? = nil,
            indexUnusedReasons: [Google.Bigquery.IndexUnusedReason]? = nil,
            indexUsageMode: Google.Bigquery.SearchStatistics.IndexUsageMode? = nil
        ) {
            self.indexPruningStats = indexPruningStats
            self.indexUnusedReasons = indexUnusedReasons
            self.indexUsageMode = indexUsageMode
        }
    }
}

extension Google.Bigquery.SearchStatistics.IndexUsageMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDEX_USAGE_MODE_UNSPECIFIED": .indexUsageModeUnspecified
            case "UNUSED": .unused
            case "PARTIALLY_USED": .partiallyUsed
            case "FULLY_USED": .fullyUsed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indexUsageModeUnspecified: "INDEX_USAGE_MODE_UNSPECIFIED"
        case .unused: "UNUSED"
        case .partiallyUsed: "PARTIALLY_USED"
        case .fullyUsed: "FULLY_USED"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.SearchStatistics {
    public enum IndexUsageMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexUsageModeUnspecified
        case unused
        case partiallyUsed
        case fullyUsed
        case other(String)
    }
}
