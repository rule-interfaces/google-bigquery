import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalCatalogDatasetOptions: Hashable, Sendable, JSON.Coded {
        @Named("defaultStorageLocationUri")
        public var defaultStorageLocationUri: String?
        public var parameters: [String: String]?

        public init(defaultStorageLocationUri: String? = nil, parameters: [String: String]? = nil) {
            self.defaultStorageLocationUri = defaultStorageLocationUri
            self.parameters = parameters
        }
    }
}
