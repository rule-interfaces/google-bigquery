public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Table: Hashable, Sendable, JSON.Coded {
        @Named("biglakeConfiguration")
        public var biglakeConfiguration: Google.Bigquery.BigLakeConfiguration?
        @Named("cloneDefinition")
        public var cloneDefinition: Google.Bigquery.CloneDefinition?
        public var clustering: Google.Bigquery.Clustering?
        @Named("creationTime")
        public var creationTime: Coder::Coder.Text<Int64>?
        @Named("defaultCollation")
        public var defaultCollation: String?
        @Named("defaultRoundingMode")
        public var defaultRoundingMode: Google.Bigquery.Table.DefaultRoundingMode?
        public var description: String?
        @Named("encryptionConfiguration")
        public var encryptionConfiguration: Google.Bigquery.EncryptionConfiguration?
        public var etag: String?
        @Named("expirationTime")
        public var expirationTime: Coder::Coder.Text<Int64>?
        @Named("externalCatalogTableOptions")
        public var externalCatalogTableOptions: Google.Bigquery.ExternalCatalogTableOptions?
        @Named("externalDataConfiguration")
        public var externalDataConfiguration: Google.Bigquery.ExternalDataConfiguration?
        @Named("friendlyName")
        public var friendlyName: String?
        public var id: String?
        public var kind: String?
        public var labels: [String: String]?
        @Named("lastModifiedTime")
        public var lastModifiedTime: Coder::Coder.Text<UInt64>?
        public var location: String?
        @Named("managedTableType")
        public var managedTableType: Google.Bigquery.Table.ManagedTableType?
        @Named("materializedView")
        public var materializedView: Google.Bigquery.MaterializedViewDefinition?
        @Named("materializedViewStatus")
        public var materializedViewStatus: Google.Bigquery.MaterializedViewStatus?
        @Named("maxStaleness")
        public var maxStaleness: String?
        public var model: Google.Bigquery.ModelDefinition?
        @Named("numActiveLogicalBytes")
        public var numActiveLogicalBytes: Coder::Coder.Text<Int64>?
        @Named("numActivePhysicalBytes")
        public var numActivePhysicalBytes: Coder::Coder.Text<Int64>?
        @Named("numBytes")
        public var numBytes: Coder::Coder.Text<Int64>?
        @Named("numCurrentPhysicalBytes")
        public var numCurrentPhysicalBytes: Coder::Coder.Text<Int64>?
        @Named("numLongTermBytes")
        public var numLongTermBytes: Coder::Coder.Text<Int64>?
        @Named("numLongTermLogicalBytes")
        public var numLongTermLogicalBytes: Coder::Coder.Text<Int64>?
        @Named("numLongTermPhysicalBytes")
        public var numLongTermPhysicalBytes: Coder::Coder.Text<Int64>?
        @Named("numPartitions")
        public var numPartitions: Coder::Coder.Text<Int64>?
        @Named("numPhysicalBytes")
        public var numPhysicalBytes: Coder::Coder.Text<Int64>?
        @Named("numRows")
        public var numRows: Coder::Coder.Text<UInt64>?
        @Named("numTimeTravelPhysicalBytes")
        public var numTimeTravelPhysicalBytes: Coder::Coder.Text<Int64>?
        @Named("numTotalLogicalBytes")
        public var numTotalLogicalBytes: Coder::Coder.Text<Int64>?
        @Named("numTotalPhysicalBytes")
        public var numTotalPhysicalBytes: Coder::Coder.Text<Int64>?
        @Named("partitionDefinition")
        public var partitionDefinition: Google.Bigquery.PartitioningDefinition?
        @Named("policyMember")
        public var policyMember: Google.Bigquery.ResourcePolicyMember?
        @Named("rangePartitioning")
        public var rangePartitioning: Google.Bigquery.RangePartitioning?
        public var replicas: [Google.Bigquery.TableReference]?
        @Named("requirePartitionFilter")
        public var requirePartitionFilter: Bool?
        @Named("resourceTags")
        public var resourceTags: [String: String]?
        public var restrictions: Google.Bigquery.RestrictionConfig?
        public var schema: Google.Bigquery.TableSchema?
        @Named("selfLink")
        public var selfLink: String?
        @Named("snapshotDefinition")
        public var snapshotDefinition: Google.Bigquery.SnapshotDefinition?
        @Named("streamingBuffer")
        public var streamingBuffer: Google.Bigquery.Streamingbuffer?
        @Named("tableConstraints")
        public var tableConstraints: Google.Bigquery.TableConstraints?
        @Named("tableReference")
        public var tableReference: Google.Bigquery.TableReference?
        @Named("tableReplicationInfo")
        public var tableReplicationInfo: Google.Bigquery.TableReplicationInfo?
        @Named("timePartitioning")
        public var timePartitioning: Google.Bigquery.TimePartitioning?
        public var type: String?
        public var view: Google.Bigquery.ViewDefinition?

        @inline(never)
        public init(
            biglakeConfiguration: Google.Bigquery.BigLakeConfiguration? = nil,
            cloneDefinition: Google.Bigquery.CloneDefinition? = nil,
            clustering: Google.Bigquery.Clustering? = nil,
            creationTime: Coder::Coder.Text<Int64>? = nil,
            defaultCollation: String? = nil,
            defaultRoundingMode: Google.Bigquery.Table.DefaultRoundingMode? = nil,
            description: String? = nil,
            encryptionConfiguration: Google.Bigquery.EncryptionConfiguration? = nil,
            etag: String? = nil,
            expirationTime: Coder::Coder.Text<Int64>? = nil,
            externalCatalogTableOptions: Google.Bigquery.ExternalCatalogTableOptions? = nil,
            externalDataConfiguration: Google.Bigquery.ExternalDataConfiguration? = nil,
            friendlyName: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            labels: [String: String]? = nil,
            lastModifiedTime: Coder::Coder.Text<UInt64>? = nil,
            location: String? = nil,
            managedTableType: Google.Bigquery.Table.ManagedTableType? = nil,
            materializedView: Google.Bigquery.MaterializedViewDefinition? = nil,
            materializedViewStatus: Google.Bigquery.MaterializedViewStatus? = nil,
            maxStaleness: String? = nil,
            model: Google.Bigquery.ModelDefinition? = nil,
            numActiveLogicalBytes: Coder::Coder.Text<Int64>? = nil,
            numActivePhysicalBytes: Coder::Coder.Text<Int64>? = nil,
            numBytes: Coder::Coder.Text<Int64>? = nil,
            numCurrentPhysicalBytes: Coder::Coder.Text<Int64>? = nil,
            numLongTermBytes: Coder::Coder.Text<Int64>? = nil,
            numLongTermLogicalBytes: Coder::Coder.Text<Int64>? = nil,
            numLongTermPhysicalBytes: Coder::Coder.Text<Int64>? = nil,
            numPartitions: Coder::Coder.Text<Int64>? = nil,
            numPhysicalBytes: Coder::Coder.Text<Int64>? = nil,
            numRows: Coder::Coder.Text<UInt64>? = nil,
            numTimeTravelPhysicalBytes: Coder::Coder.Text<Int64>? = nil,
            numTotalLogicalBytes: Coder::Coder.Text<Int64>? = nil,
            numTotalPhysicalBytes: Coder::Coder.Text<Int64>? = nil,
            partitionDefinition: Google.Bigquery.PartitioningDefinition? = nil,
            policyMember: Google.Bigquery.ResourcePolicyMember? = nil,
            rangePartitioning: Google.Bigquery.RangePartitioning? = nil,
            replicas: [Google.Bigquery.TableReference]? = nil,
            requirePartitionFilter: Bool? = nil,
            resourceTags: [String: String]? = nil,
            restrictions: Google.Bigquery.RestrictionConfig? = nil,
            schema: Google.Bigquery.TableSchema? = nil,
            selfLink: String? = nil,
            snapshotDefinition: Google.Bigquery.SnapshotDefinition? = nil,
            streamingBuffer: Google.Bigquery.Streamingbuffer? = nil,
            tableConstraints: Google.Bigquery.TableConstraints? = nil,
            tableReference: Google.Bigquery.TableReference? = nil,
            tableReplicationInfo: Google.Bigquery.TableReplicationInfo? = nil,
            timePartitioning: Google.Bigquery.TimePartitioning? = nil,
            type: String? = nil,
            view: Google.Bigquery.ViewDefinition? = nil
        ) {
            self.biglakeConfiguration = biglakeConfiguration
            self.cloneDefinition = cloneDefinition
            self.clustering = clustering
            self.creationTime = creationTime
            self.defaultCollation = defaultCollation
            self.defaultRoundingMode = defaultRoundingMode
            self.description = description
            self.encryptionConfiguration = encryptionConfiguration
            self.etag = etag
            self.expirationTime = expirationTime
            self.externalCatalogTableOptions = externalCatalogTableOptions
            self.externalDataConfiguration = externalDataConfiguration
            self.friendlyName = friendlyName
            self.id = id
            self.kind = kind
            self.labels = labels
            self.lastModifiedTime = lastModifiedTime
            self.location = location
            self.managedTableType = managedTableType
            self.materializedView = materializedView
            self.materializedViewStatus = materializedViewStatus
            self.maxStaleness = maxStaleness
            self.model = model
            self.numActiveLogicalBytes = numActiveLogicalBytes
            self.numActivePhysicalBytes = numActivePhysicalBytes
            self.numBytes = numBytes
            self.numCurrentPhysicalBytes = numCurrentPhysicalBytes
            self.numLongTermBytes = numLongTermBytes
            self.numLongTermLogicalBytes = numLongTermLogicalBytes
            self.numLongTermPhysicalBytes = numLongTermPhysicalBytes
            self.numPartitions = numPartitions
            self.numPhysicalBytes = numPhysicalBytes
            self.numRows = numRows
            self.numTimeTravelPhysicalBytes = numTimeTravelPhysicalBytes
            self.numTotalLogicalBytes = numTotalLogicalBytes
            self.numTotalPhysicalBytes = numTotalPhysicalBytes
            self.partitionDefinition = partitionDefinition
            self.policyMember = policyMember
            self.rangePartitioning = rangePartitioning
            self.replicas = replicas
            self.requirePartitionFilter = requirePartitionFilter
            self.resourceTags = resourceTags
            self.restrictions = restrictions
            self.schema = schema
            self.selfLink = selfLink
            self.snapshotDefinition = snapshotDefinition
            self.streamingBuffer = streamingBuffer
            self.tableConstraints = tableConstraints
            self.tableReference = tableReference
            self.tableReplicationInfo = tableReplicationInfo
            self.timePartitioning = timePartitioning
            self.type = type
            self.view = view
        }
    }
}

extension Google.Bigquery.Table.DefaultRoundingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ROUNDING_MODE_UNSPECIFIED": .roundingModeUnspecified
            case "ROUND_HALF_AWAY_FROM_ZERO": .roundHalfAwayFromZero
            case "ROUND_HALF_EVEN": .roundHalfEven
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .roundingModeUnspecified: "ROUNDING_MODE_UNSPECIFIED"
        case .roundHalfAwayFromZero: "ROUND_HALF_AWAY_FROM_ZERO"
        case .roundHalfEven: "ROUND_HALF_EVEN"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.Table.ManagedTableType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MANAGED_TABLE_TYPE_UNSPECIFIED": .managedTableTypeUnspecified
            case "NATIVE": .native
            case "BIGLAKE": .biglake
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .managedTableTypeUnspecified: "MANAGED_TABLE_TYPE_UNSPECIFIED"
        case .native: "NATIVE"
        case .biglake: "BIGLAKE"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.Table {
    public enum DefaultRoundingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case roundingModeUnspecified
        case roundHalfAwayFromZero
        case roundHalfEven
        case other(String)
    }
}

extension Google.Bigquery.Table {
    public enum ManagedTableType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managedTableTypeUnspecified
        case native
        case biglake
        case other(String)
    }
}
