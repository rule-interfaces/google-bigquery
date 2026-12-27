import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalCatalogTableOptions: Hashable, Sendable, JSON.Coded {
        @Named("connectionId")
        public var connectionId: String?
        public var parameters: [String: String]?
        @Named("storageDescriptor")
        public var storageDescriptor: Google.Bigquery.StorageDescriptor?

        public init(connectionId: String? = nil, parameters: [String: String]? = nil, storageDescriptor: Google.Bigquery.StorageDescriptor? = nil) {
            self.connectionId = connectionId
            self.parameters = parameters
            self.storageDescriptor = storageDescriptor
        }
    }
}
