public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoteFunctionOptions: Hashable, Sendable, JSON.Coded {
        public var connection: String?
        public var endpoint: String?
        @Named("maxBatchingRows")
        public var maxBatchingRows: Coder::Coder.Text<Int64>?
        @Named("userDefinedContext")
        public var userDefinedContext: [String: String]?

        public init(connection: String? = nil, endpoint: String? = nil, maxBatchingRows: Coder::Coder.Text<Int64>? = nil, userDefinedContext: [String: String]? = nil) {
            self.connection = connection
            self.endpoint = endpoint
            self.maxBatchingRows = maxBatchingRows
            self.userDefinedContext = userDefinedContext
        }
    }
}
