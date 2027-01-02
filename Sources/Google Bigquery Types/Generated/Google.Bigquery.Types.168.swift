import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Explanation: Hashable, Sendable, JSON.Coded {
        public var attribution: Google.ProtocolBuffers.Floating?
        @Named("featureName")
        public var featureName: String?

        public init(attribution: Google.ProtocolBuffers.Floating? = nil, featureName: String? = nil) {
            self.attribution = attribution
            self.featureName = featureName
        }
    }
}
