import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SerDeInfo: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var parameters: [String: String]?
        @Named("serializationLibrary")
        public var serializationLibrary: String?

        public init(name: String? = nil, parameters: [String: String]? = nil, serializationLibrary: String? = nil) {
            self.name = name
            self.parameters = parameters
            self.serializationLibrary = serializationLibrary
        }
    }
}
