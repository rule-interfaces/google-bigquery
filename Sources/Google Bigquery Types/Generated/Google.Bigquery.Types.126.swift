import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArrowSchema: Hashable, Sendable, JSON.Coded {
        @Named("serializedSchema")
        public var serializedSchema: IETF.RFC.`4648`.Base64.Bytes?

        public init(serializedSchema: IETF.RFC.`4648`.Base64.Bytes? = nil) {
            self.serializedSchema = serializedSchema
        }
    }
}
