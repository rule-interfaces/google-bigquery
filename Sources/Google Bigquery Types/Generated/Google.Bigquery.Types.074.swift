import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureContext: Hashable, Sendable, JSON.Coded {
        @Named("secureParameterEntries")
        public var secureParameterEntries: [String: JSON]?

        public init(secureParameterEntries: [String: JSON]? = nil) {
            self.secureParameterEntries = secureParameterEntries
        }
    }
}
