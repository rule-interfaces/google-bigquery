import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RowAccessPolicyReference: Hashable, Sendable, JSON.Coded {
        @Named("datasetId")
        public var datasetId: String?
        @Named("policyId")
        public var policyId: String?
        @Named("projectId")
        public var projectId: String?
        @Named("tableId")
        public var tableId: String?

        public init(datasetId: String? = nil, policyId: String? = nil, projectId: String? = nil, tableId: String? = nil) {
            self.datasetId = datasetId
            self.policyId = policyId
            self.projectId = projectId
            self.tableId = tableId
        }
    }
}
