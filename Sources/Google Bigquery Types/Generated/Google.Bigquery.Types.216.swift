public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetadataCacheStalenessInsight: Hashable, Sendable, JSON.Coded {
        @Named("avgPreviousStalenessMs")
        public var avgPreviousStalenessMs: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("stalenessPercentageIncrease")
        public var stalenessPercentageIncrease: Google.ProtocolBuffers.Floating?

        public init(avgPreviousStalenessMs: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, stalenessPercentageIncrease: Google.ProtocolBuffers.Floating? = nil) {
            self.avgPreviousStalenessMs = avgPreviousStalenessMs
            self.stalenessPercentageIncrease = stalenessPercentageIncrease
        }
    }
}
