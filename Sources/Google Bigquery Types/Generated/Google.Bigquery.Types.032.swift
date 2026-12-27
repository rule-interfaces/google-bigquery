public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RowAccessPolicy: Hashable, Sendable, JSON.Coded {
        @Named("creationTime")
        public var creationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var etag: String?
        @Named("filterPredicate")
        public var filterPredicate: String?
        public var grantees: [String]?
        @Named("lastModifiedTime")
        public var lastModifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("rowAccessPolicyReference")
        public var rowAccessPolicyReference: Google.Bigquery.RowAccessPolicyReference?

        public init(
            creationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            etag: String? = nil,
            filterPredicate: String? = nil,
            grantees: [String]? = nil,
            lastModifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            rowAccessPolicyReference: Google.Bigquery.RowAccessPolicyReference? = nil
        ) {
            self.creationTime = creationTime
            self.etag = etag
            self.filterPredicate = filterPredicate
            self.grantees = grantees
            self.lastModifiedTime = lastModifiedTime
            self.rowAccessPolicyReference = rowAccessPolicyReference
        }
    }
}
