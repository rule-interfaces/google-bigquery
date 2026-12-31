public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import Google_Bigquery_Types
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleBigqueryContracts.API.Projects.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tables: Tables.Interface, Sendable {
        public protocol Interface {
            var rowAccessPolicies: GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies { get }
            var data: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Data { get }
            func getIamPolicy(
                projectId: String,
                datasetId: String,
                tableId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.GetIamPolicyQuery,
                _ request: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.GetIamPolicy
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Policy
            func setIamPolicy(
                projectId: String,
                datasetId: String,
                tableId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.SetIamPolicyQuery,
                _ request: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.SetIamPolicy
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Policy
            func testIamPermissions(
                projectId: String,
                datasetId: String,
                tableId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.TestIamPermissionsQuery,
                _ request: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.TestIamPermissions
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.TestIamPermissionsResponse
            func insertAll(
                projectId: String,
                datasetId: String,
                tableId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.InsertAllQuery,
                _ request: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.InsertAll
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.TableDataInsertAllResponse
            func get(
                projectId: String,
                datasetId: String,
                tableId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.GetQuery
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Table
            func replace(
                projectId: String,
                datasetId: String,
                tableId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.ReplaceQuery,
                _ request: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Replace
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Table
            func update(
                projectId: String,
                datasetId: String,
                tableId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.UpdateQuery,
                _ request: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Update
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Table
            func delete(projectId: String, datasetId: String, tableId: String) async throws(Google.Bigquery.Failure)
            func list(
                projectId: String,
                datasetId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.ListQuery
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.TableList
            func create(
                projectId: String,
                datasetId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.CreateQuery,
                _ request: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Create
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Table
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables: HTTP.Interface {}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.InsertAll: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "tables"
        \.tableId
        "insertAll"
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.InsertAllQuery.self)
        HTTP.Body.json(GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.InsertAll.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "tables"
        \.tableId
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.GetQuery.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "tables"
        \.tableId
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Replace.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "tables"
        \.tableId
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Update.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "tables"
        \.tableId
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.GetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "tables"
        HTTP.Segment.Value<String>(ending: ":getIamPolicy")
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.GetIamPolicyQuery.self)
        HTTP.Body.json(GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.GetIamPolicy.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "tables"
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.ListQuery.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "tables"
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.CreateQuery.self)
        HTTP.Body.json(GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Create.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.SetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "tables"
        HTTP.Segment.Value<String>(ending: ":setIamPolicy")
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.SetIamPolicyQuery.self)
        HTTP.Body.json(GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.SetIamPolicy.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.TestIamPermissions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "tables"
        HTTP.Segment.Value<String>(ending: ":testIamPermissions")
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.TestIamPermissionsQuery.self)
        HTTP.Body.json(GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.TestIamPermissions.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables {
    public enum Request {}
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct InsertAllQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsertAll: Hashable, Sendable, JSON.Coded {
        @Named("ignoreUnknownValues")
        public var ignoreUnknownValues: Bool?
        public var kind: String?
        public var rows: [GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.InsertAll.Rows]?
        @Named("skipInvalidRows")
        public var skipInvalidRows: Bool?
        @Named("templateSuffix")
        public var templateSuffix: String?
        @Named("traceId")
        public var traceId: String?

        public init(
            ignoreUnknownValues: Bool? = nil,
            kind: String? = nil,
            rows: [GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.InsertAll.Rows]? = nil,
            skipInvalidRows: Bool? = nil,
            templateSuffix: String? = nil,
            traceId: String? = nil
        ) {
            self.ignoreUnknownValues = ignoreUnknownValues
            self.kind = kind
            self.rows = rows
            self.skipInvalidRows = skipInvalidRows
            self.templateSuffix = templateSuffix
            self.traceId = traceId
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("selectedFields")
        public var selectedFields: String?
        public var view: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.GetQuery.View?
        public var fields: String?

        public init(selectedFields: String? = nil, view: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.GetQuery.View? = nil, fields: String? = nil) {
            self.selectedFields = selectedFields
            self.view = view
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var autodetectSchema: Bool?
        public var fields: String?

        public init(autodetectSchema: Bool? = nil, fields: String? = nil) {
            self.autodetectSchema = autodetectSchema
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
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
        public var defaultRoundingMode: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Replace.DefaultRoundingMode?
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
        public var managedTableType: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Replace.ManagedTableType?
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
            defaultRoundingMode: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Replace.DefaultRoundingMode? = nil,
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
            managedTableType: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Replace.ManagedTableType? = nil,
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

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var autodetectSchema: Bool?
        public var fields: String?

        public init(autodetectSchema: Bool? = nil, fields: String? = nil) {
            self.autodetectSchema = autodetectSchema
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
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
        public var defaultRoundingMode: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Update.DefaultRoundingMode?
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
        public var managedTableType: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Update.ManagedTableType?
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
            defaultRoundingMode: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Update.DefaultRoundingMode? = nil,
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
            managedTableType: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Update.ManagedTableType? = nil,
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

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIamPolicyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIamPolicy: Hashable, Sendable, JSON.Coded {
        public var options: Google.Bigquery.GetPolicyOptions?

        public init(options: Google.Bigquery.GetPolicyOptions? = nil) {
            self.options = options
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("maxResults")
        public var maxResults: UInt32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(maxResults: UInt32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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
        public var defaultRoundingMode: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Create.DefaultRoundingMode?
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
        public var managedTableType: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Create.ManagedTableType?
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
            defaultRoundingMode: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Create.DefaultRoundingMode? = nil,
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
            managedTableType: GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Create.ManagedTableType? = nil,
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

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetIamPolicyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetIamPolicy: Hashable, Sendable, JSON.Coded {
        public var policy: Google.Bigquery.Policy
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?

        public init(policy: Google.Bigquery.Policy, updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil) {
            self.policy = policy
            self.updateMask = updateMask
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TestIamPermissionsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestIamPermissions: Hashable, Sendable, JSON.Coded {
        public var permissions: [String]?

        public init(permissions: [String]? = nil) {
            self.permissions = permissions
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.InsertAll {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rows: Hashable, Sendable, JSON.Coded {
        @Named("insertId")
        public var insertId: String?
        public var json: [String: JSON]?

        public init(insertId: String? = nil, json: [String: JSON]? = nil) {
            self.insertId = insertId
            self.json = json
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.GetQuery.View {
    public var description: String { rawValue }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.GetQuery {
    public enum View: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tableMetadataViewUnspecified = "TABLE_METADATA_VIEW_UNSPECIFIED"
        case basic = "BASIC"
        case storageStats = "STORAGE_STATS"
        case full = "FULL"
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Replace.DefaultRoundingMode {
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

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Replace.ManagedTableType {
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

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Replace {
    public enum DefaultRoundingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case roundingModeUnspecified
        case roundHalfAwayFromZero
        case roundHalfEven
        case other(String)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Replace {
    public enum ManagedTableType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managedTableTypeUnspecified
        case native
        case biglake
        case other(String)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Update.DefaultRoundingMode {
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

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Update.ManagedTableType {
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

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Update {
    public enum DefaultRoundingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case roundingModeUnspecified
        case roundHalfAwayFromZero
        case roundHalfEven
        case other(String)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Update {
    public enum ManagedTableType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managedTableTypeUnspecified
        case native
        case biglake
        case other(String)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Create.DefaultRoundingMode {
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

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Create.ManagedTableType {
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

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Create {
    public enum DefaultRoundingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case roundingModeUnspecified
        case roundHalfAwayFromZero
        case roundHalfEven
        case other(String)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.Request.Create {
    public enum ManagedTableType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managedTableTypeUnspecified
        case native
        case biglake
        case other(String)
    }
}
