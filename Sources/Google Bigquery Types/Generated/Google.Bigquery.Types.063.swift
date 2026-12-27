public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobCreationReason: Hashable, Sendable, JSON.Coded {
        public var code: Google.Bigquery.JobCreationReason.Code?

        public init(code: Google.Bigquery.JobCreationReason.Code? = nil) {
            self.code = code
        }
    }
}

extension Google.Bigquery.JobCreationReason.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CODE_UNSPECIFIED": .codeUnspecified
            case "REQUESTED": .requested
            case "LONG_RUNNING": .longRunning
            case "LARGE_RESULTS": .largeResults
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .codeUnspecified: "CODE_UNSPECIFIED"
        case .requested: "REQUESTED"
        case .longRunning: "LONG_RUNNING"
        case .largeResults: "LARGE_RESULTS"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension Google.Bigquery.JobCreationReason {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case codeUnspecified
        case requested
        case longRunning
        case largeResults
        case other
        case otherValue(String)
    }
}
