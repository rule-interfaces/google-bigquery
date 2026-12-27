import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataMaskingStatistics: Hashable, Sendable, JSON.Coded {
        @Named("dataMaskingApplied")
        public var dataMaskingApplied: Bool?

        public init(dataMaskingApplied: Bool? = nil) {
            self.dataMaskingApplied = dataMaskingApplied
        }
    }
}
