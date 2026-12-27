import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalDatasetReference: Hashable, Sendable, JSON.Coded {
        public var connection: String?
        @Named("externalSource")
        public var externalSource: String?

        public init(connection: String? = nil, externalSource: String? = nil) {
            self.connection = connection
            self.externalSource = externalSource
        }
    }
}
