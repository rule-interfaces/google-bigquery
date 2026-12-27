import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexUnusedReason: Hashable, Sendable, JSON.Coded {
        @Named("baseTable")
        public var baseTable: Google.Bigquery.TableReference?
        public var code: Google.Bigquery.IndexUnusedReason.Code?
        @Named("indexName")
        public var indexName: String?
        public var message: String?

        public init(baseTable: Google.Bigquery.TableReference? = nil, code: Google.Bigquery.IndexUnusedReason.Code? = nil, indexName: String? = nil, message: String? = nil) {
            self.baseTable = baseTable
            self.code = code
            self.indexName = indexName
            self.message = message
        }
    }
}

extension Google.Bigquery.IndexUnusedReason.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CODE_UNSPECIFIED": .codeUnspecified
            case "INDEX_CONFIG_NOT_AVAILABLE": .indexConfigNotAvailable
            case "PENDING_INDEX_CREATION": .pendingIndexCreation
            case "BASE_TABLE_TRUNCATED": .baseTableTruncated
            case "INDEX_CONFIG_MODIFIED": .indexConfigModified
            case "TIME_TRAVEL_QUERY": .timeTravelQuery
            case "NO_PRUNING_POWER": .noPruningPower
            case "UNINDEXED_SEARCH_FIELDS": .unindexedSearchFields
            case "UNSUPPORTED_SEARCH_PATTERN": .unsupportedSearchPattern
            case "OPTIMIZED_WITH_MATERIALIZED_VIEW": .optimizedWithMaterializedView
            case "SECURED_BY_DATA_MASKING": .securedByDataMasking
            case "MISMATCHED_TEXT_ANALYZER": .mismatchedTextAnalyzer
            case "BASE_TABLE_TOO_SMALL": .baseTableTooSmall
            case "BASE_TABLE_TOO_LARGE": .baseTableTooLarge
            case "ESTIMATED_PERFORMANCE_GAIN_TOO_LOW": .estimatedPerformanceGainTooLow
            case "COLUMN_METADATA_INDEX_NOT_USED": .columnMetadataIndexNotUsed
            case "NOT_SUPPORTED_IN_STANDARD_EDITION": .notSupportedInStandardEdition
            case "INDEX_SUPPRESSED_BY_FUNCTION_OPTION": .indexSuppressedByFunctionOption
            case "QUERY_CACHE_HIT": .queryCacheHit
            case "STALE_INDEX": .staleIndex
            case "INTERNAL_ERROR": .internalError
            case "OTHER_REASON": .otherReason
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .codeUnspecified: "CODE_UNSPECIFIED"
        case .indexConfigNotAvailable: "INDEX_CONFIG_NOT_AVAILABLE"
        case .pendingIndexCreation: "PENDING_INDEX_CREATION"
        case .baseTableTruncated: "BASE_TABLE_TRUNCATED"
        case .indexConfigModified: "INDEX_CONFIG_MODIFIED"
        case .timeTravelQuery: "TIME_TRAVEL_QUERY"
        case .noPruningPower: "NO_PRUNING_POWER"
        case .unindexedSearchFields: "UNINDEXED_SEARCH_FIELDS"
        case .unsupportedSearchPattern: "UNSUPPORTED_SEARCH_PATTERN"
        case .optimizedWithMaterializedView: "OPTIMIZED_WITH_MATERIALIZED_VIEW"
        case .securedByDataMasking: "SECURED_BY_DATA_MASKING"
        case .mismatchedTextAnalyzer: "MISMATCHED_TEXT_ANALYZER"
        case .baseTableTooSmall: "BASE_TABLE_TOO_SMALL"
        case .baseTableTooLarge: "BASE_TABLE_TOO_LARGE"
        case .estimatedPerformanceGainTooLow: "ESTIMATED_PERFORMANCE_GAIN_TOO_LOW"
        case .columnMetadataIndexNotUsed: "COLUMN_METADATA_INDEX_NOT_USED"
        case .notSupportedInStandardEdition: "NOT_SUPPORTED_IN_STANDARD_EDITION"
        case .indexSuppressedByFunctionOption: "INDEX_SUPPRESSED_BY_FUNCTION_OPTION"
        case .queryCacheHit: "QUERY_CACHE_HIT"
        case .staleIndex: "STALE_INDEX"
        case .internalError: "INTERNAL_ERROR"
        case .otherReason: "OTHER_REASON"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.IndexUnusedReason {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case codeUnspecified
        case indexConfigNotAvailable
        case pendingIndexCreation
        case baseTableTruncated
        case indexConfigModified
        case timeTravelQuery
        case noPruningPower
        case unindexedSearchFields
        case unsupportedSearchPattern
        case optimizedWithMaterializedView
        case securedByDataMasking
        case mismatchedTextAnalyzer
        case baseTableTooSmall
        case baseTableTooLarge
        case estimatedPerformanceGainTooLow
        case columnMetadataIndexNotUsed
        case notSupportedInStandardEdition
        case indexSuppressedByFunctionOption
        case queryCacheHit
        case staleIndex
        case internalError
        case otherReason
        case other(String)
    }
}
