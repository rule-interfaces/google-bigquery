import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalVolumeMount: Hashable, Sendable, JSON.Coded {
        @Named("mountPath")
        public var mountPath: String?
        @Named("sourcePath")
        public var sourcePath: String?

        public init(mountPath: String? = nil, sourcePath: String? = nil) {
            self.mountPath = mountPath
            self.sourcePath = sourcePath
        }
    }
}
