import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputDataChange: Hashable, Sendable, JSON.Coded {
        @Named("recordsReadDiffPercentage")
        public var recordsReadDiffPercentage: Double?

        public init(recordsReadDiffPercentage: Double? = nil) {
            self.recordsReadDiffPercentage = recordsReadDiffPercentage
        }
    }
}
