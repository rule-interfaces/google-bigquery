import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorProto: Hashable, Sendable, JSON.Coded {
        @Named("debugInfo")
        public var debugInfo: String?
        public var location: String?
        public var message: String?
        public var reason: String?

        public init(debugInfo: String? = nil, location: String? = nil, message: String? = nil, reason: String? = nil) {
            self.debugInfo = debugInfo
            self.location = location
            self.message = message
            self.reason = reason
        }
    }
}
