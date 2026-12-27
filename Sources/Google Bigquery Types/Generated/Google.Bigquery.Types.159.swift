public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptOptions: Hashable, Sendable, JSON.Coded {
        @Named("keyResultStatement")
        public var keyResultStatement: Google.Bigquery.ScriptOptions.KeyResultStatement?
        @Named("statementByteBudget")
        public var statementByteBudget: Coder::Coder.Text<Int64>?
        @Named("statementTimeoutMs")
        public var statementTimeoutMs: Coder::Coder.Text<Int64>?

        public init(
            keyResultStatement: Google.Bigquery.ScriptOptions.KeyResultStatement? = nil,
            statementByteBudget: Coder::Coder.Text<Int64>? = nil,
            statementTimeoutMs: Coder::Coder.Text<Int64>? = nil
        ) {
            self.keyResultStatement = keyResultStatement
            self.statementByteBudget = statementByteBudget
            self.statementTimeoutMs = statementTimeoutMs
        }
    }
}

extension Google.Bigquery.ScriptOptions.KeyResultStatement {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KEY_RESULT_STATEMENT_KIND_UNSPECIFIED": .keyResultStatementKindUnspecified
            case "LAST": .last
            case "FIRST_SELECT": .firstSelect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .keyResultStatementKindUnspecified: "KEY_RESULT_STATEMENT_KIND_UNSPECIFIED"
        case .last: "LAST"
        case .firstSelect: "FIRST_SELECT"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.ScriptOptions {
    public enum KeyResultStatement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keyResultStatementKindUnspecified
        case last
        case firstSelect
        case other(String)
    }
}
