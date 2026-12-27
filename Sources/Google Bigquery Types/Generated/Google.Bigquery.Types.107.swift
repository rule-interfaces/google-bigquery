import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivacyPolicy: Hashable, Sendable, JSON.Coded {
        @Named("aggregationThresholdPolicy")
        public var aggregationThresholdPolicy: Google.Bigquery.AggregationThresholdPolicy?
        @Named("differentialPrivacyPolicy")
        public var differentialPrivacyPolicy: Google.Bigquery.DifferentialPrivacyPolicy?
        @Named("joinRestrictionPolicy")
        public var joinRestrictionPolicy: Google.Bigquery.JoinRestrictionPolicy?

        public init(
            aggregationThresholdPolicy: Google.Bigquery.AggregationThresholdPolicy? = nil,
            differentialPrivacyPolicy: Google.Bigquery.DifferentialPrivacyPolicy? = nil,
            joinRestrictionPolicy: Google.Bigquery.JoinRestrictionPolicy? = nil
        ) {
            self.aggregationThresholdPolicy = aggregationThresholdPolicy
            self.differentialPrivacyPolicy = differentialPrivacyPolicy
            self.joinRestrictionPolicy = joinRestrictionPolicy
        }
    }
}
