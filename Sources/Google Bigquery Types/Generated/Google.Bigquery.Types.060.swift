import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatasetList: Hashable, Sendable, JSON.Coded {
        public var datasets: [Google.Bigquery.DatasetList.Datasets]?
        public var etag: String?
        public var kind: String?
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var unreachable: [String]?

        public init(datasets: [Google.Bigquery.DatasetList.Datasets]? = nil, etag: String? = nil, kind: String? = nil, nextPageToken: String? = nil, unreachable: [String]? = nil) {
            self.datasets = datasets
            self.etag = etag
            self.kind = kind
            self.nextPageToken = nextPageToken
            self.unreachable = unreachable
        }
    }
}

extension Google.Bigquery.DatasetList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Datasets: Hashable, Sendable, JSON.Coded {
        @Named("catalogSource")
        public var catalogSource: String?
        @Named("datasetReference")
        public var datasetReference: Google.Bigquery.DatasetReference?
        @Named("externalDatasetReference")
        public var externalDatasetReference: Google.Bigquery.ExternalDatasetReference?
        @Named("friendlyName")
        public var friendlyName: String?
        public var id: String?
        public var kind: String?
        public var labels: [String: String]?
        public var location: String?
        public var type: String?

        public init(
            catalogSource: String? = nil,
            datasetReference: Google.Bigquery.DatasetReference? = nil,
            externalDatasetReference: Google.Bigquery.ExternalDatasetReference? = nil,
            friendlyName: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            labels: [String: String]? = nil,
            location: String? = nil,
            type: String? = nil
        ) {
            self.catalogSource = catalogSource
            self.datasetReference = datasetReference
            self.externalDatasetReference = externalDatasetReference
            self.friendlyName = friendlyName
            self.id = id
            self.kind = kind
            self.labels = labels
            self.location = location
            self.type = type
        }
    }
}
