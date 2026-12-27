import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BigtableColumnFamily: Hashable, Sendable, JSON.Coded {
        public var columns: [Google.Bigquery.BigtableColumn]?
        public var encoding: String?
        @Named("familyId")
        public var familyId: String?
        @Named("onlyReadLatest")
        public var onlyReadLatest: Bool?
        @Named("protoConfig")
        public var protoConfig: Google.Bigquery.BigtableProtoConfig?
        public var type: String?

        public init(
            columns: [Google.Bigquery.BigtableColumn]? = nil,
            encoding: String? = nil,
            familyId: String? = nil,
            onlyReadLatest: Bool? = nil,
            protoConfig: Google.Bigquery.BigtableProtoConfig? = nil,
            type: String? = nil
        ) {
            self.columns = columns
            self.encoding = encoding
            self.familyId = familyId
            self.onlyReadLatest = onlyReadLatest
            self.protoConfig = protoConfig
            self.type = type
        }
    }
}
