import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeneratedExpressionInfo: Hashable, Sendable, JSON.Coded {
        public var asynchronous: Bool?
        @Named("generationExpression")
        public var generationExpression: String?
        public var stored: Bool?

        public init(asynchronous: Bool? = nil, generationExpression: String? = nil, stored: Bool? = nil) {
            self.asynchronous = asynchronous
            self.generationExpression = generationExpression
            self.stored = stored
        }
    }
}
