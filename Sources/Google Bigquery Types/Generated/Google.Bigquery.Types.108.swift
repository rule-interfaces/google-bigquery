import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserDefinedFunctionResource: Hashable, Sendable, JSON.Coded {
        @Named("inlineCode")
        public var inlineCode: String?
        @Named("resourceUri")
        public var resourceUri: String?

        public init(inlineCode: String? = nil, resourceUri: String? = nil) {
            self.inlineCode = inlineCode
            self.resourceUri = resourceUri
        }
    }
}
