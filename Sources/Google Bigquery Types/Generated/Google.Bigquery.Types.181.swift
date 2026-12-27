import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorSearchStatistics: Hashable, Sendable, JSON.Coded {
        @Named("indexUnusedReasons")
        public var indexUnusedReasons: [Google.Bigquery.IndexUnusedReason]?
        @Named("indexUsageMode")
        public var indexUsageMode: Google.Bigquery.VectorSearchStatistics.IndexUsageMode?
        @Named("storedColumnsUsages")
        public var storedColumnsUsages: [Google.Bigquery.StoredColumnsUsage]?

        public init(
            indexUnusedReasons: [Google.Bigquery.IndexUnusedReason]? = nil,
            indexUsageMode: Google.Bigquery.VectorSearchStatistics.IndexUsageMode? = nil,
            storedColumnsUsages: [Google.Bigquery.StoredColumnsUsage]? = nil
        ) {
            self.indexUnusedReasons = indexUnusedReasons
            self.indexUsageMode = indexUsageMode
            self.storedColumnsUsages = storedColumnsUsages
        }
    }
}

extension Google.Bigquery.VectorSearchStatistics.IndexUsageMode {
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

extension Google.Bigquery.VectorSearchStatistics {
    public enum IndexUsageMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexUsageModeUnspecified
        case unused
        case partiallyUsed
        case fullyUsed
        case other(String)
    }
}
