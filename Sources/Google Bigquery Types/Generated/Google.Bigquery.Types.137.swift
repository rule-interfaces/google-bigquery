import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenAiStats: Hashable, Sendable, JSON.Coded {
        @Named("endpointStats")
        public var endpointStats: [Google.Bigquery.EndpointGenAiStats]?
        @Named("errorStats")
        public var errorStats: Google.Bigquery.GenAiErrorStats?
        @Named("functionStats")
        public var functionStats: [Google.Bigquery.GenAiFunctionStats]?

        public init(endpointStats: [Google.Bigquery.EndpointGenAiStats]? = nil, errorStats: Google.Bigquery.GenAiErrorStats? = nil, functionStats: [Google.Bigquery.GenAiFunctionStats]? = nil) {
            self.endpointStats = endpointStats
            self.errorStats = errorStats
            self.functionStats = functionStats
        }
    }
}
