public import Coder
import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaterializedViewDefinition: Hashable, Sendable, JSON.Coded {
        @Named("allowNonIncrementalDefinition")
        public var allowNonIncrementalDefinition: Bool?
        @Named("enableRefresh")
        public var enableRefresh: Bool?
        @Named("lastRefreshTime")
        public var lastRefreshTime: Coder::Coder.Text<Int64>?
        @Named("maxStaleness")
        public var maxStaleness: IETF.RFC.`4648`.Base64.Bytes?
        public var query: String?
        @Named("refreshIntervalMs")
        public var refreshIntervalMs: Coder::Coder.Text<Int64>?

        public init(
            allowNonIncrementalDefinition: Bool? = nil,
            enableRefresh: Bool? = nil,
            lastRefreshTime: Coder::Coder.Text<Int64>? = nil,
            maxStaleness: IETF.RFC.`4648`.Base64.Bytes? = nil,
            query: String? = nil,
            refreshIntervalMs: Coder::Coder.Text<Int64>? = nil
        ) {
            self.allowNonIncrementalDefinition = allowNonIncrementalDefinition
            self.enableRefresh = enableRefresh
            self.lastRefreshTime = lastRefreshTime
            self.maxStaleness = maxStaleness
            self.query = query
            self.refreshIntervalMs = refreshIntervalMs
        }
    }
}
