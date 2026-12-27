import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PythonOptions: Hashable, Sendable, JSON.Coded {
        @Named("buildConnection")
        public var buildConnection: String?
        @Named("entryPoint")
        public var entryPoint: String?
        @Named("extraPackageRepositories")
        public var extraPackageRepositories: [String]?
        public var packages: [String]?

        public init(buildConnection: String? = nil, entryPoint: String? = nil, extraPackageRepositories: [String]? = nil, packages: [String]? = nil) {
            self.buildConnection = buildConnection
            self.entryPoint = entryPoint
            self.extraPackageRepositories = extraPackageRepositories
            self.packages = packages
        }
    }
}
