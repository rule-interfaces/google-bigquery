import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRoutinesResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var routines: [Google.Bigquery.Routine]?

        public init(nextPageToken: String? = nil, routines: [Google.Bigquery.Routine]? = nil) {
            self.nextPageToken = nextPageToken
            self.routines = routines
        }
    }
}
