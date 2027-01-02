import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputDataChange: Hashable, Sendable, JSON.Coded {
        @Named("recordsReadDiffPercentage")
        public var recordsReadDiffPercentage: Google.ProtocolBuffers.Floating?

        public init(recordsReadDiffPercentage: Google.ProtocolBuffers.Floating? = nil) {
            self.recordsReadDiffPercentage = recordsReadDiffPercentage
        }
    }
}
