public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DifferentialPrivacyPolicy: Hashable, Sendable, JSON.Coded {
        @Named("deltaBudget")
        public var deltaBudget: Double?
        @Named("deltaBudgetRemaining")
        public var deltaBudgetRemaining: Double?
        @Named("deltaPerQuery")
        public var deltaPerQuery: Double?
        @Named("epsilonBudget")
        public var epsilonBudget: Double?
        @Named("epsilonBudgetRemaining")
        public var epsilonBudgetRemaining: Double?
        @Named("maxEpsilonPerQuery")
        public var maxEpsilonPerQuery: Double?
        @Named("maxGroupsContributed")
        public var maxGroupsContributed: Coder::Coder.Text<Int64>?
        @Named("privacyUnitColumn")
        public var privacyUnitColumn: String?

        public init(
            deltaBudget: Double? = nil,
            deltaBudgetRemaining: Double? = nil,
            deltaPerQuery: Double? = nil,
            epsilonBudget: Double? = nil,
            epsilonBudgetRemaining: Double? = nil,
            maxEpsilonPerQuery: Double? = nil,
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
