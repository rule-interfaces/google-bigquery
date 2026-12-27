import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvroOptions: Hashable, Sendable, JSON.Coded {
        @Named("useAvroLogicalTypes")
        public var useAvroLogicalTypes: Bool?

        public init(useAvroLogicalTypes: Bool? = nil) {
            self.useAvroLogicalTypes = useAvroLogicalTypes
        }
    }
}
