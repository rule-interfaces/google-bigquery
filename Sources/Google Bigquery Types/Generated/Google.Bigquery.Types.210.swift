public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenAiFunctionCostOptimizationStats: Hashable, Sendable, JSON.Coded {
        public var message: String?
        @Named("numCostOptimizedRows")
        public var numCostOptimizedRows: Coder::Coder.Text<Int64>?

        public init(message: String? = nil, numCostOptimizedRows: Coder::Coder.Text<Int64>? = nil) {
            self.message = message
            self.numCostOptimizedRows = numCostOptimizedRows
        }
    }
}
