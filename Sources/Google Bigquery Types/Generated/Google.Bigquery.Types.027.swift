import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SparkOptions: Hashable, Sendable, JSON.Coded {
        @Named("archiveUris")
        public var archiveUris: [String]?
        public var connection: String?
        @Named("containerImage")
        public var containerImage: String?
        @Named("fileUris")
        public var fileUris: [String]?
        @Named("jarUris")
        public var jarUris: [String]?
        @Named("mainClass")
        public var mainClass: String?
        @Named("mainFileUri")
        public var mainFileUri: String?
        public var properties: [String: String]?
        @Named("pyFileUris")
        public var pyFileUris: [String]?
        @Named("runtimeVersion")
        public var runtimeVersion: String?

        public init(
            archiveUris: [String]? = nil,
            connection: String? = nil,
            containerImage: String? = nil,
            fileUris: [String]? = nil,
            jarUris: [String]? = nil,
            mainClass: String? = nil,
            mainFileUri: String? = nil,
            properties: [String: String]? = nil,
            pyFileUris: [String]? = nil,
            runtimeVersion: String? = nil
        ) {
            self.archiveUris = archiveUris
            self.connection = connection
            self.containerImage = containerImage
            self.fileUris = fileUris
            self.jarUris = jarUris
            self.mainClass = mainClass
            self.mainFileUri = mainFileUri
            self.properties = properties
            self.pyFileUris = pyFileUris
            self.runtimeVersion = runtimeVersion
        }
    }
}
