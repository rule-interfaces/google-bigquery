import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParquetOptions: Hashable, Sendable, JSON.Coded {
        @Named("enableListInference")
        public var enableListInference: Bool?
        @Named("enumAsString")
        public var enumAsString: Bool?
        @Named("mapTargetType")
        public var mapTargetType: Google.Bigquery.ParquetOptions.MapTargetType?

        public init(enableListInference: Bool? = nil, enumAsString: Bool? = nil, mapTargetType: Google.Bigquery.ParquetOptions.MapTargetType? = nil) {
            self.enableListInference = enableListInference
            self.enumAsString = enumAsString
            self.mapTargetType = mapTargetType
        }
    }
}

extension Google.Bigquery.ParquetOptions.MapTargetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MAP_TARGET_TYPE_UNSPECIFIED": .mapTargetTypeUnspecified
            case "ARRAY_OF_STRUCT": .arrayOfStruct
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mapTargetTypeUnspecified: "MAP_TARGET_TYPE_UNSPECIFIED"
        case .arrayOfStruct: "ARRAY_OF_STRUCT"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.ParquetOptions {
    public enum MapTargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mapTargetTypeUnspecified
        case arrayOfStruct
        case other(String)
    }
}
