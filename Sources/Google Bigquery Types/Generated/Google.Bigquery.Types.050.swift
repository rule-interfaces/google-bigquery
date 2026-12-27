public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestrictionConfig: Hashable, Sendable, JSON.Coded {
        public var type: Google.Bigquery.RestrictionConfig.TypeValue?

        public init(type: Google.Bigquery.RestrictionConfig.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension Google.Bigquery.RestrictionConfig.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RESTRICTION_TYPE_UNSPECIFIED": .restrictionTypeUnspecified
            case "RESTRICTED_DATA_EGRESS": .restrictedDataEgress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .restrictionTypeUnspecified: "RESTRICTION_TYPE_UNSPECIFIED"
        case .restrictedDataEgress: "RESTRICTED_DATA_EGRESS"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.RestrictionConfig {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case restrictionTypeUnspecified
        case restrictedDataEgress
        case other(String)
    }
}
