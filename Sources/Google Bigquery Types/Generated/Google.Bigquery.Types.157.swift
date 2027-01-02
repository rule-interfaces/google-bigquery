public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DoubleCandidates: Hashable, Sendable, JSON.Coded {
        public var candidates: [Google.ProtocolBuffers.Floating]?

        public init(candidates: [Google.ProtocolBuffers.Floating]? = nil) {
            self.candidates = candidates
        }
    }
}
