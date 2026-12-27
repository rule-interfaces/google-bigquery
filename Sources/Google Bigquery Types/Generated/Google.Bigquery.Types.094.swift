import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StorageDescriptor: Hashable, Sendable, JSON.Coded {
        @Named("inputFormat")
        public var inputFormat: String?
        @Named("locationUri")
        public var locationUri: String?
        @Named("outputFormat")
        public var outputFormat: String?
        @Named("serdeInfo")
        public var serdeInfo: Google.Bigquery.SerDeInfo?

        public init(inputFormat: String? = nil, locationUri: String? = nil, outputFormat: String? = nil, serdeInfo: Google.Bigquery.SerDeInfo? = nil) {
            self.inputFormat = inputFormat
            self.locationUri = locationUri
            self.outputFormat = outputFormat
            self.serdeInfo = serdeInfo
        }
    }
}
