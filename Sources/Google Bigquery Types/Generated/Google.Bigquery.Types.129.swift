public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelExtractOptions: Hashable, Sendable, JSON.Coded {
        @Named("trialId")
        public var trialId: Coder::Coder.Text<Int64>?

        public init(trialId: Coder::Coder.Text<Int64>? = nil) {
            self.trialId = trialId
        }
    }
}
