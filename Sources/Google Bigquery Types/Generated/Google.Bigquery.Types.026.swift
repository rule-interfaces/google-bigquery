import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRowAccessPoliciesResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("rowAccessPolicies")
        public var rowAccessPolicies: [Google.Bigquery.RowAccessPolicy]?

        public init(nextPageToken: String? = nil, rowAccessPolicies: [Google.Bigquery.RowAccessPolicy]? = nil) {
            self.nextPageToken = nextPageToken
            self.rowAccessPolicies = rowAccessPolicies
        }
    }
}
