public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DoubleRange: Hashable, Sendable, JSON.Coded {
        public var max: Google.ProtocolBuffers.Floating?
        public var min: Google.ProtocolBuffers.Floating?

        public init(max: Google.ProtocolBuffers.Floating? = nil, min: Google.ProtocolBuffers.Floating? = nil) {
            self.max = max
            self.min = min
        }
    }
}
