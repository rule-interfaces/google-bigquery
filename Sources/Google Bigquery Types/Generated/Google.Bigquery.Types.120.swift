import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptStatistics: Hashable, Sendable, JSON.Coded {
        @Named("evaluationKind")
        public var evaluationKind: Google.Bigquery.ScriptStatistics.EvaluationKind?
        @Named("stackFrames")
        public var stackFrames: [Google.Bigquery.ScriptStackFrame]?

        public init(evaluationKind: Google.Bigquery.ScriptStatistics.EvaluationKind? = nil, stackFrames: [Google.Bigquery.ScriptStackFrame]? = nil) {
            self.evaluationKind = evaluationKind
            self.stackFrames = stackFrames
        }
    }
}

extension Google.Bigquery.ScriptStatistics.EvaluationKind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EVALUATION_KIND_UNSPECIFIED": .evaluationKindUnspecified
            case "STATEMENT": .statement
            case "EXPRESSION": .expression
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .evaluationKindUnspecified: "EVALUATION_KIND_UNSPECIFIED"
        case .statement: "STATEMENT"
        case .expression: "EXPRESSION"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.ScriptStatistics {
    public enum EvaluationKind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case evaluationKindUnspecified
        case statement
        case expression
        case other(String)
    }
}
