public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StagePerformanceChangeInsight: Hashable, Sendable, JSON.Coded {
        @Named("inputDataChange")
        public var inputDataChange: Google.Bigquery.InputDataChange?
        @Named("stageId")
        public var stageId: Coder::Coder.Text<Int64>?

        public init(inputDataChange: Google.Bigquery.InputDataChange? = nil, stageId: Coder::Coder.Text<Int64>? = nil) {
            self.inputDataChange = inputDataChange
            self.stageId = stageId
        }
    }
}
