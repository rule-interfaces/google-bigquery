import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Argument: Hashable, Sendable, JSON.Coded {
        @Named("argumentKind")
        public var argumentKind: Google.Bigquery.Argument.ArgumentKind?
        @Named("dataType")
        public var dataType: Google.Bigquery.StandardSqlDataType?
        @Named("isAggregate")
        public var isAggregate: Bool?
        public var mode: Google.Bigquery.Argument.Mode?
        public var name: String?
        @Named("tableType")
        public var tableType: Google.Bigquery.StandardSqlTableType?

        public init(
            argumentKind: Google.Bigquery.Argument.ArgumentKind? = nil,
            dataType: Google.Bigquery.StandardSqlDataType? = nil,
            isAggregate: Bool? = nil,
            mode: Google.Bigquery.Argument.Mode? = nil,
            name: String? = nil,
            tableType: Google.Bigquery.StandardSqlTableType? = nil
        ) {
            self.argumentKind = argumentKind
            self.dataType = dataType
            self.isAggregate = isAggregate
            self.mode = mode
            self.name = name
            self.tableType = tableType
        }
    }
}

extension Google.Bigquery.Argument.ArgumentKind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ARGUMENT_KIND_UNSPECIFIED": .argumentKindUnspecified
            case "FIXED_TYPE": .fixedType
            case "ANY_TYPE": .anyType
            case "FIXED_TABLE": .fixedTable
            case "ANY_TABLE": .anyTable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .argumentKindUnspecified: "ARGUMENT_KIND_UNSPECIFIED"
        case .fixedType: "FIXED_TYPE"
        case .anyType: "ANY_TYPE"
        case .fixedTable: "FIXED_TABLE"
        case .anyTable: "ANY_TABLE"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.Argument.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MODE_UNSPECIFIED": .modeUnspecified
            case "IN": .`in`
            case "OUT": .out
            case "INOUT": .`inout`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .modeUnspecified: "MODE_UNSPECIFIED"
        case .`in`: "IN"
        case .out: "OUT"
        case .`inout`: "INOUT"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.Argument {
    public enum ArgumentKind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case argumentKindUnspecified
        case fixedType
        case anyType
        case fixedTable
        case anyTable
        case other(String)
    }
}

extension Google.Bigquery.Argument {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case modeUnspecified
        case `in`
        case out
        case `inout`
        case other(String)
    }
}
