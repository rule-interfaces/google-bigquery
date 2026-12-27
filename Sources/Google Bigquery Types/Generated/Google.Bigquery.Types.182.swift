import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptStackFrame: Hashable, Sendable, JSON.Coded {
        @Named("endColumn")
        public var endColumn: Int32?
        @Named("endLine")
        public var endLine: Int32?
        @Named("procedureId")
        public var procedureId: String?
        @Named("startColumn")
        public var startColumn: Int32?
        @Named("startLine")
        public var startLine: Int32?
        public var text: String?

        public init(endColumn: Int32? = nil, endLine: Int32? = nil, procedureId: String? = nil, startColumn: Int32? = nil, startLine: Int32? = nil, text: String? = nil) {
            self.endColumn = endColumn
            self.endLine = endLine
            self.procedureId = procedureId
            self.startColumn = startColumn
            self.startLine = startLine
            self.text = text
        }
    }
}
