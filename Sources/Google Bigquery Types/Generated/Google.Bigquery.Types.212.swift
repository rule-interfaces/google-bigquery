public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PruningStats: Hashable, Sendable, JSON.Coded {
        @Named("postCmetaPruningParallelInputCount")
        public var postCmetaPruningParallelInputCount: Coder::Coder.Text<Int64>?
        @Named("postCmetaPruningPartitionCount")
        public var postCmetaPruningPartitionCount: Coder::Coder.Text<Int64>?
        @Named("preCmetaPruningParallelInputCount")
        public var preCmetaPruningParallelInputCount: Coder::Coder.Text<Int64>?

        public init(
            postCmetaPruningParallelInputCount: Coder::Coder.Text<Int64>? = nil,
            postCmetaPruningPartitionCount: Coder::Coder.Text<Int64>? = nil,
            preCmetaPruningParallelInputCount: Coder::Coder.Text<Int64>? = nil
        ) {
            self.postCmetaPruningParallelInputCount = postCmetaPruningParallelInputCount
            self.postCmetaPruningPartitionCount = postCmetaPruningPartitionCount
            self.preCmetaPruningParallelInputCount = preCmetaPruningParallelInputCount
        }
    }
}
