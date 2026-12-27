import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BigtableProtoConfig: Hashable, Sendable, JSON.Coded {
        @Named("protoMessageName")
        public var protoMessageName: String?
        @Named("schemaBundleId")
        public var schemaBundleId: String?

        public init(protoMessageName: String? = nil, schemaBundleId: String? = nil) {
            self.protoMessageName = protoMessageName
            self.schemaBundleId = schemaBundleId
        }
    }
}
