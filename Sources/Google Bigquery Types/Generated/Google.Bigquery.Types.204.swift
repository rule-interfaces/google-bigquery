public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexPruningStats: Hashable, Sendable, JSON.Coded {
        @Named("baseTable")
        public var baseTable: Google.Bigquery.TableReference?
        @Named("indexId")
        public var indexId: String?
        @Named("postIndexPruningParallelInputCount")
        public var postIndexPruningParallelInputCount: Coder::Coder.Text<Int64>?
        @Named("preIndexPruningParallelInputCount")
        public var preIndexPruningParallelInputCount: Coder::Coder.Text<Int64>?

        public init(
            baseTable: Google.Bigquery.TableReference? = nil,
            indexId: String? = nil,
            postIndexPruningParallelInputCount: Coder::Coder.Text<Int64>? = nil,
            preIndexPruningParallelInputCount: Coder::Coder.Text<Int64>? = nil
        ) {
            self.baseTable = baseTable
            self.indexId = indexId
            self.postIndexPruningParallelInputCount = postIndexPruningParallelInputCount
            self.preIndexPruningParallelInputCount = preIndexPruningParallelInputCount
        }
    }
}
