public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DestinationTableProperties: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("expirationTime")
        public var expirationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("friendlyName")
        public var friendlyName: String?
        public var labels: [String: String]?

        public init(description: String? = nil, expirationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, friendlyName: String? = nil, labels: [String: String]? = nil) {
            self.description = description
            self.expirationTime = expirationTime
            self.friendlyName = friendlyName
            self.labels = labels
        }
    }
}
