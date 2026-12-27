import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstalledPackage: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("sourceRepository")
        public var sourceRepository: String?
        public var version: String?

        public init(name: String? = nil, sourceRepository: String? = nil, version: String? = nil) {
            self.name = name
            self.sourceRepository = sourceRepository
            self.version = version
        }
    }
}
