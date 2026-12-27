public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenAiFunctionStats: Hashable, Sendable, JSON.Coded {
        @Named("cacheStats")
        public var cacheStats: Google.Bigquery.GenAiFunctionCacheStats?
        @Named("costOptimizationStats")
        public var costOptimizationStats: Google.Bigquery.GenAiFunctionCostOptimizationStats?
        @Named("errorStats")
        public var errorStats: Google.Bigquery.GenAiFunctionErrorStats?
        @Named("functionName")
        public var functionName: String?
        @Named("numProcessedRows")
        public var numProcessedRows: Coder::Coder.Text<Int64>?
        public var prompt: String?

        public init(
            cacheStats: Google.Bigquery.GenAiFunctionCacheStats? = nil,
            costOptimizationStats: Google.Bigquery.GenAiFunctionCostOptimizationStats? = nil,
            errorStats: Google.Bigquery.GenAiFunctionErrorStats? = nil,
            functionName: String? = nil,
            numProcessedRows: Coder::Coder.Text<Int64>? = nil,
            prompt: String? = nil
        ) {
            self.cacheStats = cacheStats
            self.costOptimizationStats = costOptimizationStats
            self.errorStats = errorStats
            self.functionName = functionName
            self.numProcessedRows = numProcessedRows
            self.prompt = prompt
        }
    }
}
