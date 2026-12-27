import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatasetAccessEntry: Hashable, Sendable, JSON.Coded {
        public var dataset: Google.Bigquery.DatasetReference?
        @Named("targetTypes")
        public var targetTypes: [Google.Bigquery.DatasetAccessEntry.TargetTypes]?

        public init(dataset: Google.Bigquery.DatasetReference? = nil, targetTypes: [Google.Bigquery.DatasetAccessEntry.TargetTypes]? = nil) {
            self.dataset = dataset
            self.targetTypes = targetTypes
        }
    }
}

extension Google.Bigquery.DatasetAccessEntry.TargetTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TARGET_TYPE_UNSPECIFIED": .targetTypeUnspecified
            case "VIEWS": .views
            case "ROUTINES": .routines
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .targetTypeUnspecified: "TARGET_TYPE_UNSPECIFIED"
        case .views: "VIEWS"
        case .routines: "ROUTINES"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.DatasetAccessEntry {
    public enum TargetTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case targetTypeUnspecified
        case views
        case routines
        case other(String)
    }
}
