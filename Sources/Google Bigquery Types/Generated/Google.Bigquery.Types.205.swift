import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BigtableColumn: Hashable, Sendable, JSON.Coded {
        public var encoding: String?
        @Named("fieldName")
        public var fieldName: String?
        @Named("onlyReadLatest")
        public var onlyReadLatest: Bool?
        @Named("protoConfig")
        public var protoConfig: Google.Bigquery.BigtableProtoConfig?
        @Named("qualifierEncoded")
        public var qualifierEncoded: IETF.RFC.`4648`.Base64.Bytes?
        @Named("qualifierString")
        public var qualifierString: String?
        public var type: String?

        public init(
            encoding: String? = nil,
            fieldName: String? = nil,
            onlyReadLatest: Bool? = nil,
            protoConfig: Google.Bigquery.BigtableProtoConfig? = nil,
            qualifierEncoded: IETF.RFC.`4648`.Base64.Bytes? = nil,
            qualifierString: String? = nil,
            type: String? = nil
        ) {
            self.encoding = encoding
            self.fieldName = fieldName
            self.onlyReadLatest = onlyReadLatest
            self.protoConfig = protoConfig
            self.qualifierEncoded = qualifierEncoded
            self.qualifierString = qualifierString
            self.type = type
        }
    }
}
