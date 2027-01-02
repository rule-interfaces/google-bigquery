import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfusionMatrix: Hashable, Sendable, JSON.Coded {
        @Named("confidenceThreshold")
        public var confidenceThreshold: Google.ProtocolBuffers.Floating?
        public var rows: [Google.Bigquery.Row]?

        public init(confidenceThreshold: Google.ProtocolBuffers.Floating? = nil, rows: [Google.Bigquery.Row]? = nil) {
            self.confidenceThreshold = confidenceThreshold
            self.rows = rows
        }
    }
}
