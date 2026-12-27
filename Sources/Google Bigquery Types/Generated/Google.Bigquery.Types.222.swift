public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entry: Hashable, Sendable, JSON.Coded {
        @Named("itemCount")
        public var itemCount: Coder::Coder.Text<Int64>?
        @Named("predictedLabel")
        public var predictedLabel: String?

        public init(itemCount: Coder::Coder.Text<Int64>? = nil, predictedLabel: String? = nil) {
            self.itemCount = itemCount
            self.predictedLabel = predictedLabel
        }
    }
}
