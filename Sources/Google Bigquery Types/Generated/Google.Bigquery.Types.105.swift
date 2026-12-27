import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForeignTypeInfo: Hashable, Sendable, JSON.Coded {
        @Named("typeSystem")
        public var typeSystem: Google.Bigquery.ForeignTypeInfo.TypeSystem?

        public init(typeSystem: Google.Bigquery.ForeignTypeInfo.TypeSystem? = nil) {
            self.typeSystem = typeSystem
        }
    }
}

extension Google.Bigquery.ForeignTypeInfo.TypeSystem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TYPE_SYSTEM_UNSPECIFIED": .typeSystemUnspecified
            case "HIVE": .hive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typeSystemUnspecified: "TYPE_SYSTEM_UNSPECIFIED"
        case .hive: "HIVE"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.ForeignTypeInfo {
    public enum TypeSystem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typeSystemUnspecified
        case hive
        case other(String)
    }
}
