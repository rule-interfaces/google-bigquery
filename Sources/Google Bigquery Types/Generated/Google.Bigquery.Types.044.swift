public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaterializedViewStatus: Hashable, Sendable, JSON.Coded {
        @Named("lastRefreshStatus")
        public var lastRefreshStatus: Google.Bigquery.ErrorProto?
        @Named("refreshWatermark")
        public var refreshWatermark: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(lastRefreshStatus: Google.Bigquery.ErrorProto? = nil, refreshWatermark: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.lastRefreshStatus = lastRefreshStatus
            self.refreshWatermark = refreshWatermark
        }
    }
}
