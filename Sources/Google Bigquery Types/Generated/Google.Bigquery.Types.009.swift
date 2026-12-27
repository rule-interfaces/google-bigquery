import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListModelsResponse: Hashable, Sendable, JSON.Coded {
        public var models: [Google.Bigquery.Model]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(models: [Google.Bigquery.Model]? = nil, nextPageToken: String? = nil) {
            self.models = models
            self.nextPageToken = nextPageToken
        }
    }
}
