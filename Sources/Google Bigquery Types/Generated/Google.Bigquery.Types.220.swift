import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoredColumnsUnusedReason: Hashable, Sendable, JSON.Coded {
        public var code: Google.Bigquery.StoredColumnsUnusedReason.Code?
        public var message: String?
        @Named("uncoveredColumns")
        public var uncoveredColumns: [String]?

        public init(code: Google.Bigquery.StoredColumnsUnusedReason.Code? = nil, message: String? = nil, uncoveredColumns: [String]? = nil) {
            self.code = code
            self.message = message
            self.uncoveredColumns = uncoveredColumns
        }
    }
}

extension Google.Bigquery.StoredColumnsUnusedReason.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CODE_UNSPECIFIED": .codeUnspecified
            case "STORED_COLUMNS_COVER_INSUFFICIENT": .storedColumnsCoverInsufficient
            case "BASE_TABLE_HAS_RLS": .baseTableHasRls
            case "BASE_TABLE_HAS_CLS": .baseTableHasCls
            case "UNSUPPORTED_PREFILTER": .unsupportedPrefilter
            case "INTERNAL_ERROR": .internalError
            case "OTHER_REASON": .otherReason
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .codeUnspecified: "CODE_UNSPECIFIED"
        case .storedColumnsCoverInsufficient: "STORED_COLUMNS_COVER_INSUFFICIENT"
        case .baseTableHasRls: "BASE_TABLE_HAS_RLS"
        case .baseTableHasCls: "BASE_TABLE_HAS_CLS"
        case .unsupportedPrefilter: "UNSUPPORTED_PREFILTER"
        case .internalError: "INTERNAL_ERROR"
        case .otherReason: "OTHER_REASON"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.StoredColumnsUnusedReason {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case codeUnspecified
        case storedColumnsCoverInsufficient
        case baseTableHasRls
        case baseTableHasCls
        case unsupportedPrefilter
        case internalError
        case otherReason
        case other(String)
    }
}
