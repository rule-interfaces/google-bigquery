import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JoinRestrictionPolicy: Hashable, Sendable, JSON.Coded {
        @Named("joinAllowedColumns")
        public var joinAllowedColumns: [String]?
        @Named("joinCondition")
        public var joinCondition: Google.Bigquery.JoinRestrictionPolicy.JoinCondition?

        public init(joinAllowedColumns: [String]? = nil, joinCondition: Google.Bigquery.JoinRestrictionPolicy.JoinCondition? = nil) {
            self.joinAllowedColumns = joinAllowedColumns
            self.joinCondition = joinCondition
        }
    }
}

extension Google.Bigquery.JoinRestrictionPolicy.JoinCondition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "JOIN_CONDITION_UNSPECIFIED": .joinConditionUnspecified
            case "JOIN_ANY": .joinAny
            case "JOIN_ALL": .joinAll
            case "JOIN_NOT_REQUIRED": .joinNotRequired
            case "JOIN_BLOCKED": .joinBlocked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .joinConditionUnspecified: "JOIN_CONDITION_UNSPECIFIED"
        case .joinAny: "JOIN_ANY"
        case .joinAll: "JOIN_ALL"
        case .joinNotRequired: "JOIN_NOT_REQUIRED"
        case .joinBlocked: "JOIN_BLOCKED"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.JoinRestrictionPolicy {
    public enum JoinCondition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case joinConditionUnspecified
        case joinAny
        case joinAll
        case joinNotRequired
        case joinBlocked
        case other(String)
    }
}
