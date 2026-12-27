import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataFormatOptions: Hashable, Sendable, JSON.Coded {
        @Named("timestampOutputFormat")
        public var timestampOutputFormat: Google.Bigquery.DataFormatOptions.TimestampOutputFormat?
        @Named("useInt64Timestamp")
        public var useInt64Timestamp: Bool?

        public init(timestampOutputFormat: Google.Bigquery.DataFormatOptions.TimestampOutputFormat? = nil, useInt64Timestamp: Bool? = nil) {
            self.timestampOutputFormat = timestampOutputFormat
            self.useInt64Timestamp = useInt64Timestamp
        }
    }
}

extension Google.Bigquery.DataFormatOptions.TimestampOutputFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TIMESTAMP_OUTPUT_FORMAT_UNSPECIFIED": .timestampOutputFormatUnspecified
            case "FLOAT64": .float64
            case "INT64": .int64
            case "ISO8601_STRING": .iso8601String
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .timestampOutputFormatUnspecified: "TIMESTAMP_OUTPUT_FORMAT_UNSPECIFIED"
        case .float64: "FLOAT64"
        case .int64: "INT64"
        case .iso8601String: "ISO8601_STRING"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.DataFormatOptions {
    public enum TimestampOutputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timestampOutputFormatUnspecified
        case float64
        case int64
        case iso8601String
        case other(String)
    }
}
