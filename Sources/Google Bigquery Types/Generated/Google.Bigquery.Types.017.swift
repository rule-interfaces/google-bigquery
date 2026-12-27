import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardSqlDataType: Hashable, Sendable, JSON.Coded {
        @Named("arrayElementType")
        public var arrayElementType: Google.Bigquery.Indirect<Google.Bigquery.StandardSqlDataType>?
        @Named("rangeElementType")
        public var rangeElementType: Google.Bigquery.Indirect<Google.Bigquery.StandardSqlDataType>?
        @Named("structType")
        public var structType: Google.Bigquery.StandardSqlStructType?
        @Named("typeKind")
        public var typeKind: Google.Bigquery.StandardSqlDataType.TypeKind?

        public init(
            arrayElementType: Google.Bigquery.Indirect<Google.Bigquery.StandardSqlDataType>? = nil,
            rangeElementType: Google.Bigquery.Indirect<Google.Bigquery.StandardSqlDataType>? = nil,
            structType: Google.Bigquery.StandardSqlStructType? = nil,
            typeKind: Google.Bigquery.StandardSqlDataType.TypeKind? = nil
        ) {
            self.arrayElementType = arrayElementType
            self.rangeElementType = rangeElementType
            self.structType = structType
            self.typeKind = typeKind
        }
    }
}

extension Google.Bigquery.StandardSqlDataType.TypeKind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TYPE_KIND_UNSPECIFIED": .typeKindUnspecified
            case "INT64": .int64
            case "BOOL": .bool
            case "FLOAT64": .float64
            case "STRING": .string
            case "BYTES": .bytes
            case "TIMESTAMP": .timestamp
            case "DATE": .date
            case "TIME": .time
            case "DATETIME": .datetime
            case "INTERVAL": .interval
            case "GEOGRAPHY": .geography
            case "NUMERIC": .numeric
            case "BIGNUMERIC": .bignumeric
            case "JSON": .json
            case "ARRAY": .array
            case "STRUCT": .`struct`
            case "RANGE": .range
            case "UUID": .uuid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typeKindUnspecified: "TYPE_KIND_UNSPECIFIED"
        case .int64: "INT64"
        case .bool: "BOOL"
        case .float64: "FLOAT64"
        case .string: "STRING"
        case .bytes: "BYTES"
        case .timestamp: "TIMESTAMP"
        case .date: "DATE"
        case .time: "TIME"
        case .datetime: "DATETIME"
        case .interval: "INTERVAL"
        case .geography: "GEOGRAPHY"
        case .numeric: "NUMERIC"
        case .bignumeric: "BIGNUMERIC"
        case .json: "JSON"
        case .array: "ARRAY"
        case .`struct`: "STRUCT"
        case .range: "RANGE"
        case .uuid: "UUID"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.StandardSqlDataType {
    public enum TypeKind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typeKindUnspecified
        case int64
        case bool
        case float64
        case string
        case bytes
        case timestamp
        case date
        case time
        case datetime
        case interval
        case geography
        case numeric
        case bignumeric
        case json
        case array
        case `struct`
        case range
        case uuid
        case other(String)
    }
}
