import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeneratedColumn: Hashable, Sendable, JSON.Coded {
        @Named("generatedExpressionInfo")
        public var generatedExpressionInfo: Google.Bigquery.GeneratedExpressionInfo?
        @Named("generatedMode")
        public var generatedMode: Google.Bigquery.GeneratedColumn.GeneratedMode?

        public init(generatedExpressionInfo: Google.Bigquery.GeneratedExpressionInfo? = nil, generatedMode: Google.Bigquery.GeneratedColumn.GeneratedMode? = nil) {
            self.generatedExpressionInfo = generatedExpressionInfo
            self.generatedMode = generatedMode
        }
    }
}

extension Google.Bigquery.GeneratedColumn.GeneratedMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GENERATED_MODE_UNSPECIFIED": .generatedModeUnspecified
            case "GENERATED_ALWAYS": .generatedAlways
            case "GENERATED_BY_DEFAULT": .generatedByDefault
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .generatedModeUnspecified: "GENERATED_MODE_UNSPECIFIED"
        case .generatedAlways: "GENERATED_ALWAYS"
        case .generatedByDefault: "GENERATED_BY_DEFAULT"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.GeneratedColumn {
    public enum GeneratedMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case generatedModeUnspecified
        case generatedAlways
        case generatedByDefault
        case other(String)
    }
}
