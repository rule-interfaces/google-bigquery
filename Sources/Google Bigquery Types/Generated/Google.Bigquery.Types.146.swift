import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryInfo: Hashable, Sendable, JSON.Coded {
        @Named("optimizationDetails")
        public var optimizationDetails: [String: JSON]?

        public init(optimizationDetails: [String: JSON]? = nil) {
            self.optimizationDetails = optimizationDetails
        }
    }
}
