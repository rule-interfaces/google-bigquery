public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationThresholdPolicy: Hashable, Sendable, JSON.Coded {
        @Named("privacyUnitColumns")
        public var privacyUnitColumns: [String]?
        public var threshold: Coder::Coder.Text<Int64>?

        public init(privacyUnitColumns: [String]? = nil, threshold: Coder::Coder.Text<Int64>? = nil) {
            self.privacyUnitColumns = privacyUnitColumns
            self.threshold = threshold
        }
    }
}
