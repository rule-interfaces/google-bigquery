public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectList: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var kind: String?
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var projects: [Google.Bigquery.ProjectList.Projects]?
        @Named("totalItems")
        public var totalItems: Int32?

        public init(etag: String? = nil, kind: String? = nil, nextPageToken: String? = nil, projects: [Google.Bigquery.ProjectList.Projects]? = nil, totalItems: Int32? = nil) {
            self.etag = etag
            self.kind = kind
            self.nextPageToken = nextPageToken
            self.projects = projects
            self.totalItems = totalItems
        }
    }
}

extension Google.Bigquery.ProjectList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        @Named("friendlyName")
        public var friendlyName: String?
        public var id: String?
        public var kind: String?
        @Named("numericId")
        public var numericId: Coder::Coder.Text<UInt64>?
        @Named("projectReference")
        public var projectReference: Google.Bigquery.ProjectReference?

        public init(friendlyName: String? = nil, id: String? = nil, kind: String? = nil, numericId: Coder::Coder.Text<UInt64>? = nil, projectReference: Google.Bigquery.ProjectReference? = nil) {
            self.friendlyName = friendlyName
            self.id = id
            self.kind = kind
            self.numericId = numericId
            self.projectReference = projectReference
        }
    }
}
