public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenAiFunctionCacheStats: Hashable, Sendable, JSON.Coded {
        @Named("numCacheHitRows")
        public var numCacheHitRows: Coder::Coder.Text<Int64>?

        public init(numCacheHitRows: Coder::Coder.Text<Int64>? = nil) {
            self.numCacheHitRows = numCacheHitRows
        }
    }
}
