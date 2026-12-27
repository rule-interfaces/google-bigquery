public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableList: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var kind: String?
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var tables: [Google.Bigquery.TableList.Tables]?
        @Named("totalItems")
        public var totalItems: Int32?

        public init(etag: String? = nil, kind: String? = nil, nextPageToken: String? = nil, tables: [Google.Bigquery.TableList.Tables]? = nil, totalItems: Int32? = nil) {
            self.etag = etag
            self.kind = kind
            self.nextPageToken = nextPageToken
            self.tables = tables
            self.totalItems = totalItems
        }
    }
}

extension Google.Bigquery.TableList.Tables {
    @Coded(keys: .snake, nulls: .omitted)
    public struct View: Hashable, Sendable, JSON.Coded {
        @Named("privacyPolicy")
        public var privacyPolicy: Google.Bigquery.PrivacyPolicy?
        @Named("useLegacySql")
        public var useLegacySql: Bool?

        public init(privacyPolicy: Google.Bigquery.PrivacyPolicy? = nil, useLegacySql: Bool? = nil) {
            self.privacyPolicy = privacyPolicy
            self.useLegacySql = useLegacySql
        }
    }
}

extension Google.Bigquery.TableList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tables: Hashable, Sendable, JSON.Coded {
        public var clustering: Google.Bigquery.Clustering?
        @Named("creationTime")
        public var creationTime: Coder::Coder.Text<Int64>?
        @Named("expirationTime")
        public var expirationTime: Coder::Coder.Text<Int64>?
        @Named("friendlyName")
        public var friendlyName: String?
        public var id: String?
        public var kind: String?
        public var labels: [String: String]?
        @Named("rangePartitioning")
        public var rangePartitioning: Google.Bigquery.RangePartitioning?
        @Named("requirePartitionFilter")
        public var requirePartitionFilter: Bool?
        @Named("tableReference")
        public var tableReference: Google.Bigquery.TableReference?
        @Named("timePartitioning")
        public var timePartitioning: Google.Bigquery.TimePartitioning?
        public var type: String?
        public var view: Google.Bigquery.TableList.Tables.View?

        public init(
            clustering: Google.Bigquery.Clustering? = nil,
            creationTime: Coder::Coder.Text<Int64>? = nil,
            expirationTime: Coder::Coder.Text<Int64>? = nil,
            friendlyName: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            labels: [String: String]? = nil,
            rangePartitioning: Google.Bigquery.RangePartitioning? = nil,
            requirePartitionFilter: Bool? = nil,
            tableReference: Google.Bigquery.TableReference? = nil,
            timePartitioning: Google.Bigquery.TimePartitioning? = nil,
            type: String? = nil,
            view: Google.Bigquery.TableList.Tables.View? = nil
        ) {
            self.clustering = clustering
            self.creationTime = creationTime
            self.expirationTime = expirationTime
            self.friendlyName = friendlyName
            self.id = id
            self.kind = kind
            self.labels = labels
            self.rangePartitioning = rangePartitioning
            self.requirePartitionFilter = requirePartitionFilter
            self.tableReference = tableReference
            self.timePartitioning = timePartitioning
            self.type = type
            self.view = view
        }
    }
}
