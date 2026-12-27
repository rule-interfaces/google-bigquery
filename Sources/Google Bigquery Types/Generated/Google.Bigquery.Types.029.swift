import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Policy: Hashable, Sendable, JSON.Coded {
        @Named("auditConfigs")
        public var auditConfigs: [Google.Bigquery.AuditConfig]?
        public var bindings: [Google.Bigquery.Binding]?
        public var etag: IETF.RFC.`4648`.Base64.Bytes?
        public var version: Int32?

        public init(auditConfigs: [Google.Bigquery.AuditConfig]? = nil, bindings: [Google.Bigquery.Binding]? = nil, etag: IETF.RFC.`4648`.Base64.Bytes? = nil, version: Int32? = nil) {
            self.auditConfigs = auditConfigs
            self.bindings = bindings
            self.etag = etag
            self.version = version
        }
    }
}
