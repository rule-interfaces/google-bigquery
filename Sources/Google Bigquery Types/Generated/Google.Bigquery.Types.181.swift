public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DifferentialPrivacyPolicy: Hashable, Sendable, JSON.Coded {
        @Named("deltaBudget")
        public var deltaBudget: Google.ProtocolBuffers.Floating?
        @Named("deltaBudgetRemaining")
        public var deltaBudgetRemaining: Google.ProtocolBuffers.Floating?
        @Named("deltaPerQuery")
        public var deltaPerQuery: Google.ProtocolBuffers.Floating?
        @Named("epsilonBudget")
        public var epsilonBudget: Google.ProtocolBuffers.Floating?
        @Named("epsilonBudgetRemaining")
        public var epsilonBudgetRemaining: Google.ProtocolBuffers.Floating?
        @Named("maxEpsilonPerQuery")
        public var maxEpsilonPerQuery: Google.ProtocolBuffers.Floating?
        @Named("maxGroupsContributed")
        public var maxGroupsContributed: Coder::Coder.Text<Int64>?
        @Named("privacyUnitColumn")
        public var privacyUnitColumn: String?

        public init(
            deltaBudget: Google.ProtocolBuffers.Floating? = nil,
            deltaBudgetRemaining: Google.ProtocolBuffers.Floating? = nil,
            deltaPerQuery: Google.ProtocolBuffers.Floating? = nil,
            epsilonBudget: Google.ProtocolBuffers.Floating? = nil,
            epsilonBudgetRemaining: Google.ProtocolBuffers.Floating? = nil,
            maxEpsilonPerQuery: Google.ProtocolBuffers.Floating? = nil,
            maxGroupsContributed: Coder::Coder.Text<Int64>? = nil,
            privacyUnitColumn: String? = nil
        ) {
            self.deltaBudget = deltaBudget
            self.deltaBudgetRemaining = deltaBudgetRemaining
            self.deltaPerQuery = deltaPerQuery
            self.epsilonBudget = epsilonBudget
            self.epsilonBudgetRemaining = epsilonBudgetRemaining
            self.maxEpsilonPerQuery = maxEpsilonPerQuery
            self.maxGroupsContributed = maxGroupsContributed
            self.privacyUnitColumn = privacyUnitColumn
        }
    }
}
