public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BiEngineReason: Hashable, Sendable, JSON.Coded {
        public var code: Google.Bigquery.BiEngineReason.Code?
        public var message: String?

        public init(code: Google.Bigquery.BiEngineReason.Code? = nil, message: String? = nil) {
            self.code = code
            self.message = message
        }
    }
}

extension Google.Bigquery.BiEngineReason.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CODE_UNSPECIFIED": .codeUnspecified
            case "NO_RESERVATION": .noReservation
            case "INSUFFICIENT_RESERVATION": .insufficientReservation
            case "UNSUPPORTED_SQL_TEXT": .unsupportedSqlText
            case "INPUT_TOO_LARGE": .inputTooLarge
            case "OTHER_REASON": .otherReason
            case "TABLE_EXCLUDED": .tableExcluded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .codeUnspecified: "CODE_UNSPECIFIED"
        case .noReservation: "NO_RESERVATION"
        case .insufficientReservation: "INSUFFICIENT_RESERVATION"
        case .unsupportedSqlText: "UNSUPPORTED_SQL_TEXT"
        case .inputTooLarge: "INPUT_TOO_LARGE"
        case .otherReason: "OTHER_REASON"
        case .tableExcluded: "TABLE_EXCLUDED"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.BiEngineReason {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case codeUnspecified
        case noReservation
        case insufficientReservation
        case unsupportedSqlText
        case inputTooLarge
        case otherReason
        case tableExcluded
        case other(String)
    }
}
