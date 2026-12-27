import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicaOptions: Hashable, Sendable, JSON.Coded {
        @Named("defaultKmsKeyName")
        public var defaultKmsKeyName: String?

        public init(defaultKmsKeyName: String? = nil) {
            self.defaultKmsKeyName = defaultKmsKeyName
        }
    }
}
