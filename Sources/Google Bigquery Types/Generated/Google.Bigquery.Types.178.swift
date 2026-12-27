import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataPolicyList: Hashable, Sendable, JSON.Coded {
        @Named("dataPolicies")
        public var dataPolicies: [Google.Bigquery.DataPolicyOption]?

        public init(dataPolicies: [Google.Bigquery.DataPolicyOption]? = nil) {
            self.dataPolicies = dataPolicies
        }
    }
}
