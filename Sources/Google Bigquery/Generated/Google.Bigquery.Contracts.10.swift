public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_Bigquery_Types
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleBigqueryContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Datasets: Datasets.Interface, Sendable {
        public protocol Interface {
            var models: GoogleBigqueryContracts.API.Projects.Datasets.Models { get }
            var routines: GoogleBigqueryContracts.API.Projects.Datasets.Routines { get }
            var tables: GoogleBigqueryContracts.API.Projects.Datasets.Tables { get }
            func undelete(
                projectId: String,
                datasetId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Request.UndeleteQuery,
                _ request: GoogleBigqueryContracts.API.Projects.Datasets.Request.Undelete
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Dataset
            func get(projectId: String, datasetId: String, _ query: GoogleBigqueryContracts.API.Projects.Datasets.Request.GetQuery) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Dataset
            func replace(
                projectId: String,
                datasetId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Request.ReplaceQuery,
                _ request: GoogleBigqueryContracts.API.Projects.Datasets.Request.Replace
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Dataset
            func update(
                projectId: String,
                datasetId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Request.UpdateQuery,
                _ request: GoogleBigqueryContracts.API.Projects.Datasets.Request.Update
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Dataset
            func delete(projectId: String, datasetId: String, _ query: GoogleBigqueryContracts.API.Projects.Datasets.Request.DeleteQuery) async throws(Google.Bigquery.Failure)
            func list(projectId: String, _ query: GoogleBigqueryContracts.API.Projects.Datasets.Request.ListQuery) async throws(Google.Bigquery.Failure) -> Google.Bigquery.DatasetList
            func create(
                projectId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Request.CreateQuery,
                _ request: GoogleBigqueryContracts.API.Projects.Datasets.Request.Create
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Dataset
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets: HTTP.Interface {}

extension GoogleBigqueryContracts.API.Projects.Datasets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Request.GetQuery.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleBigqueryContracts.API.Projects.Datasets.Request.Replace.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleBigqueryContracts.API.Projects.Datasets.Request.Update.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Request.DeleteQuery.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Request.ListQuery.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Request.CreateQuery.self)
        HTTP.Body.json(GoogleBigqueryContracts.API.Projects.Datasets.Request.Create.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Undelete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        HTTP.Segment.Value<String>(ending: ":undelete")
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Request.UndeleteQuery.self)
        HTTP.Body.json(GoogleBigqueryContracts.API.Projects.Datasets.Request.Undelete.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets {
    public enum Request {}
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("accessPolicyVersion")
        public var accessPolicyVersion: Int32?
        @Named("datasetView")
        public var datasetView: GoogleBigqueryContracts.API.Projects.Datasets.Request.GetQuery.DatasetView?
        public var fields: String?

        public init(accessPolicyVersion: Int32? = nil, datasetView: GoogleBigqueryContracts.API.Projects.Datasets.Request.GetQuery.DatasetView? = nil, fields: String? = nil) {
            self.accessPolicyVersion = accessPolicyVersion
            self.datasetView = datasetView
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("accessPolicyVersion")
        public var accessPolicyVersion: Int32?
        @Named("updateMode")
        public var updateMode: GoogleBigqueryContracts.API.Projects.Datasets.Request.ReplaceQuery.UpdateMode?
        public var fields: String?

        public init(accessPolicyVersion: Int32? = nil, updateMode: GoogleBigqueryContracts.API.Projects.Datasets.Request.ReplaceQuery.UpdateMode? = nil, fields: String? = nil) {
            self.accessPolicyVersion = accessPolicyVersion
            self.updateMode = updateMode
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var access: [GoogleBigqueryContracts.API.Projects.Datasets.Request.Replace.Access]?
        @Named("catalogSource")
        public var catalogSource: String?
        @Named("creationTime")
        public var creationTime: Coder::Coder.Text<Int64>?
        @Named("datasetReference")
        public var datasetReference: Google.Bigquery.DatasetReference?
        @Named("defaultCollation")
        public var defaultCollation: String?
        @Named("defaultEncryptionConfiguration")
        public var defaultEncryptionConfiguration: Google.Bigquery.EncryptionConfiguration?
        @Named("defaultPartitionExpirationMs")
        public var defaultPartitionExpirationMs: Coder::Coder.Text<Int64>?
        @Named("defaultRoundingMode")
        public var defaultRoundingMode: GoogleBigqueryContracts.API.Projects.Datasets.Request.Replace.DefaultRoundingMode?
        @Named("defaultTableExpirationMs")
        public var defaultTableExpirationMs: Coder::Coder.Text<Int64>?
        public var description: String?
        public var etag: String?
        @Named("externalCatalogDatasetOptions")
        public var externalCatalogDatasetOptions: Google.Bigquery.ExternalCatalogDatasetOptions?
        @Named("externalDatasetReference")
        public var externalDatasetReference: Google.Bigquery.ExternalDatasetReference?
        @Named("failoverReservationId")
        public var failoverReservationId: String?
        @Named("friendlyName")
        public var friendlyName: String?
        public var id: String?
        @Named("isCaseInsensitive")
        public var isCaseInsensitive: Bool?
        public var kind: String?
        public var labels: [String: String]?
        @Named("lastModifiedTime")
        public var lastModifiedTime: Coder::Coder.Text<Int64>?
        @Named("linkedDatasetMetadata")
        public var linkedDatasetMetadata: Google.Bigquery.LinkedDatasetMetadata?
        @Named("linkedDatasetSource")
        public var linkedDatasetSource: Google.Bigquery.LinkedDatasetSource?
        public var location: String?
        @Named("maxTimeTravelHours")
        public var maxTimeTravelHours: Coder::Coder.Text<Int64>?
        public var replicas: [Google.Bigquery.Replica]?
        @Named("resourceTags")
        public var resourceTags: [String: String]?
        public var restrictions: Google.Bigquery.RestrictionConfig?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("selfLink")
        public var selfLink: String?
        @Named("storageBillingModel")
        public var storageBillingModel: GoogleBigqueryContracts.API.Projects.Datasets.Request.Replace.StorageBillingModel?
        public var tags: [GoogleBigqueryContracts.API.Projects.Datasets.Request.Replace.Tags]?
        public var type: String?

        @inline(never)
        public init(
            access: [GoogleBigqueryContracts.API.Projects.Datasets.Request.Replace.Access]? = nil,
            catalogSource: String? = nil,
            creationTime: Coder::Coder.Text<Int64>? = nil,
            datasetReference: Google.Bigquery.DatasetReference? = nil,
            defaultCollation: String? = nil,
            defaultEncryptionConfiguration: Google.Bigquery.EncryptionConfiguration? = nil,
            defaultPartitionExpirationMs: Coder::Coder.Text<Int64>? = nil,
            defaultRoundingMode: GoogleBigqueryContracts.API.Projects.Datasets.Request.Replace.DefaultRoundingMode? = nil,
            defaultTableExpirationMs: Coder::Coder.Text<Int64>? = nil,
            description: String? = nil,
            etag: String? = nil,
            externalCatalogDatasetOptions: Google.Bigquery.ExternalCatalogDatasetOptions? = nil,
            externalDatasetReference: Google.Bigquery.ExternalDatasetReference? = nil,
            failoverReservationId: String? = nil,
            friendlyName: String? = nil,
            id: String? = nil,
            isCaseInsensitive: Bool? = nil,
            kind: String? = nil,
            labels: [String: String]? = nil,
            lastModifiedTime: Coder::Coder.Text<Int64>? = nil,
            linkedDatasetMetadata: Google.Bigquery.LinkedDatasetMetadata? = nil,
            linkedDatasetSource: Google.Bigquery.LinkedDatasetSource? = nil,
            location: String? = nil,
            maxTimeTravelHours: Coder::Coder.Text<Int64>? = nil,
            replicas: [Google.Bigquery.Replica]? = nil,
            resourceTags: [String: String]? = nil,
            restrictions: Google.Bigquery.RestrictionConfig? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            selfLink: String? = nil,
            storageBillingModel: GoogleBigqueryContracts.API.Projects.Datasets.Request.Replace.StorageBillingModel? = nil,
            tags: [GoogleBigqueryContracts.API.Projects.Datasets.Request.Replace.Tags]? = nil,
            type: String? = nil
        ) {
            self.access = access
            self.catalogSource = catalogSource
            self.creationTime = creationTime
            self.datasetReference = datasetReference
            self.defaultCollation = defaultCollation
            self.defaultEncryptionConfiguration = defaultEncryptionConfiguration
            self.defaultPartitionExpirationMs = defaultPartitionExpirationMs
            self.defaultRoundingMode = defaultRoundingMode
            self.defaultTableExpirationMs = defaultTableExpirationMs
            self.description = description
            self.etag = etag
            self.externalCatalogDatasetOptions = externalCatalogDatasetOptions
            self.externalDatasetReference = externalDatasetReference
            self.failoverReservationId = failoverReservationId
            self.friendlyName = friendlyName
            self.id = id
            self.isCaseInsensitive = isCaseInsensitive
            self.kind = kind
            self.labels = labels
            self.lastModifiedTime = lastModifiedTime
            self.linkedDatasetMetadata = linkedDatasetMetadata
            self.linkedDatasetSource = linkedDatasetSource
            self.location = location
            self.maxTimeTravelHours = maxTimeTravelHours
            self.replicas = replicas
            self.resourceTags = resourceTags
            self.restrictions = restrictions
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.selfLink = selfLink
            self.storageBillingModel = storageBillingModel
            self.tags = tags
            self.type = type
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("accessPolicyVersion")
        public var accessPolicyVersion: Int32?
        @Named("updateMode")
        public var updateMode: GoogleBigqueryContracts.API.Projects.Datasets.Request.UpdateQuery.UpdateMode?
        public var fields: String?

        public init(accessPolicyVersion: Int32? = nil, updateMode: GoogleBigqueryContracts.API.Projects.Datasets.Request.UpdateQuery.UpdateMode? = nil, fields: String? = nil) {
            self.accessPolicyVersion = accessPolicyVersion
            self.updateMode = updateMode
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var access: [GoogleBigqueryContracts.API.Projects.Datasets.Request.Update.Access]?
        @Named("catalogSource")
        public var catalogSource: String?
        @Named("creationTime")
        public var creationTime: Coder::Coder.Text<Int64>?
        @Named("datasetReference")
        public var datasetReference: Google.Bigquery.DatasetReference?
        @Named("defaultCollation")
        public var defaultCollation: String?
        @Named("defaultEncryptionConfiguration")
        public var defaultEncryptionConfiguration: Google.Bigquery.EncryptionConfiguration?
        @Named("defaultPartitionExpirationMs")
        public var defaultPartitionExpirationMs: Coder::Coder.Text<Int64>?
        @Named("defaultRoundingMode")
        public var defaultRoundingMode: GoogleBigqueryContracts.API.Projects.Datasets.Request.Update.DefaultRoundingMode?
        @Named("defaultTableExpirationMs")
        public var defaultTableExpirationMs: Coder::Coder.Text<Int64>?
        public var description: String?
        public var etag: String?
        @Named("externalCatalogDatasetOptions")
        public var externalCatalogDatasetOptions: Google.Bigquery.ExternalCatalogDatasetOptions?
        @Named("externalDatasetReference")
        public var externalDatasetReference: Google.Bigquery.ExternalDatasetReference?
        @Named("failoverReservationId")
        public var failoverReservationId: String?
        @Named("friendlyName")
        public var friendlyName: String?
        public var id: String?
        @Named("isCaseInsensitive")
        public var isCaseInsensitive: Bool?
        public var kind: String?
        public var labels: [String: String]?
        @Named("lastModifiedTime")
        public var lastModifiedTime: Coder::Coder.Text<Int64>?
        @Named("linkedDatasetMetadata")
        public var linkedDatasetMetadata: Google.Bigquery.LinkedDatasetMetadata?
        @Named("linkedDatasetSource")
        public var linkedDatasetSource: Google.Bigquery.LinkedDatasetSource?
        public var location: String?
        @Named("maxTimeTravelHours")
        public var maxTimeTravelHours: Coder::Coder.Text<Int64>?
        public var replicas: [Google.Bigquery.Replica]?
        @Named("resourceTags")
        public var resourceTags: [String: String]?
        public var restrictions: Google.Bigquery.RestrictionConfig?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("selfLink")
        public var selfLink: String?
        @Named("storageBillingModel")
        public var storageBillingModel: GoogleBigqueryContracts.API.Projects.Datasets.Request.Update.StorageBillingModel?
        public var tags: [GoogleBigqueryContracts.API.Projects.Datasets.Request.Update.Tags]?
        public var type: String?

        @inline(never)
        public init(
            access: [GoogleBigqueryContracts.API.Projects.Datasets.Request.Update.Access]? = nil,
            catalogSource: String? = nil,
            creationTime: Coder::Coder.Text<Int64>? = nil,
            datasetReference: Google.Bigquery.DatasetReference? = nil,
            defaultCollation: String? = nil,
            defaultEncryptionConfiguration: Google.Bigquery.EncryptionConfiguration? = nil,
            defaultPartitionExpirationMs: Coder::Coder.Text<Int64>? = nil,
            defaultRoundingMode: GoogleBigqueryContracts.API.Projects.Datasets.Request.Update.DefaultRoundingMode? = nil,
            defaultTableExpirationMs: Coder::Coder.Text<Int64>? = nil,
            description: String? = nil,
            etag: String? = nil,
            externalCatalogDatasetOptions: Google.Bigquery.ExternalCatalogDatasetOptions? = nil,
            externalDatasetReference: Google.Bigquery.ExternalDatasetReference? = nil,
            failoverReservationId: String? = nil,
            friendlyName: String? = nil,
            id: String? = nil,
            isCaseInsensitive: Bool? = nil,
            kind: String? = nil,
            labels: [String: String]? = nil,
            lastModifiedTime: Coder::Coder.Text<Int64>? = nil,
            linkedDatasetMetadata: Google.Bigquery.LinkedDatasetMetadata? = nil,
            linkedDatasetSource: Google.Bigquery.LinkedDatasetSource? = nil,
            location: String? = nil,
            maxTimeTravelHours: Coder::Coder.Text<Int64>? = nil,
            replicas: [Google.Bigquery.Replica]? = nil,
            resourceTags: [String: String]? = nil,
            restrictions: Google.Bigquery.RestrictionConfig? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            selfLink: String? = nil,
            storageBillingModel: GoogleBigqueryContracts.API.Projects.Datasets.Request.Update.StorageBillingModel? = nil,
            tags: [GoogleBigqueryContracts.API.Projects.Datasets.Request.Update.Tags]? = nil,
            type: String? = nil
        ) {
            self.access = access
            self.catalogSource = catalogSource
            self.creationTime = creationTime
            self.datasetReference = datasetReference
            self.defaultCollation = defaultCollation
            self.defaultEncryptionConfiguration = defaultEncryptionConfiguration
            self.defaultPartitionExpirationMs = defaultPartitionExpirationMs
            self.defaultRoundingMode = defaultRoundingMode
            self.defaultTableExpirationMs = defaultTableExpirationMs
            self.description = description
            self.etag = etag
            self.externalCatalogDatasetOptions = externalCatalogDatasetOptions
            self.externalDatasetReference = externalDatasetReference
            self.failoverReservationId = failoverReservationId
            self.friendlyName = friendlyName
            self.id = id
            self.isCaseInsensitive = isCaseInsensitive
            self.kind = kind
            self.labels = labels
            self.lastModifiedTime = lastModifiedTime
            self.linkedDatasetMetadata = linkedDatasetMetadata
            self.linkedDatasetSource = linkedDatasetSource
            self.location = location
            self.maxTimeTravelHours = maxTimeTravelHours
            self.replicas = replicas
            self.resourceTags = resourceTags
            self.restrictions = restrictions
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.selfLink = selfLink
            self.storageBillingModel = storageBillingModel
            self.tags = tags
            self.type = type
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("deleteContents")
        public var deleteContents: Bool?

        public init(deleteContents: Bool? = nil) {
            self.deleteContents = deleteContents
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var all: Bool?
        public var filter: String?
        @Named("maxResults")
        public var maxResults: UInt32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(all: Bool? = nil, filter: String? = nil, maxResults: UInt32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.all = all
            self.filter = filter
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("accessPolicyVersion")
        public var accessPolicyVersion: Int32?
        public var fields: String?

        public init(accessPolicyVersion: Int32? = nil, fields: String? = nil) {
            self.accessPolicyVersion = accessPolicyVersion
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var access: [GoogleBigqueryContracts.API.Projects.Datasets.Request.Create.Access]?
        @Named("catalogSource")
        public var catalogSource: String?
        @Named("creationTime")
        public var creationTime: Coder::Coder.Text<Int64>?
        @Named("datasetReference")
        public var datasetReference: Google.Bigquery.DatasetReference?
        @Named("defaultCollation")
        public var defaultCollation: String?
        @Named("defaultEncryptionConfiguration")
        public var defaultEncryptionConfiguration: Google.Bigquery.EncryptionConfiguration?
        @Named("defaultPartitionExpirationMs")
        public var defaultPartitionExpirationMs: Coder::Coder.Text<Int64>?
        @Named("defaultRoundingMode")
        public var defaultRoundingMode: GoogleBigqueryContracts.API.Projects.Datasets.Request.Create.DefaultRoundingMode?
        @Named("defaultTableExpirationMs")
        public var defaultTableExpirationMs: Coder::Coder.Text<Int64>?
        public var description: String?
        public var etag: String?
        @Named("externalCatalogDatasetOptions")
        public var externalCatalogDatasetOptions: Google.Bigquery.ExternalCatalogDatasetOptions?
        @Named("externalDatasetReference")
        public var externalDatasetReference: Google.Bigquery.ExternalDatasetReference?
        @Named("failoverReservationId")
        public var failoverReservationId: String?
        @Named("friendlyName")
        public var friendlyName: String?
        public var id: String?
        @Named("isCaseInsensitive")
        public var isCaseInsensitive: Bool?
        public var kind: String?
        public var labels: [String: String]?
        @Named("lastModifiedTime")
        public var lastModifiedTime: Coder::Coder.Text<Int64>?
        @Named("linkedDatasetMetadata")
        public var linkedDatasetMetadata: Google.Bigquery.LinkedDatasetMetadata?
        @Named("linkedDatasetSource")
        public var linkedDatasetSource: Google.Bigquery.LinkedDatasetSource?
        public var location: String?
        @Named("maxTimeTravelHours")
        public var maxTimeTravelHours: Coder::Coder.Text<Int64>?
        public var replicas: [Google.Bigquery.Replica]?
        @Named("resourceTags")
        public var resourceTags: [String: String]?
        public var restrictions: Google.Bigquery.RestrictionConfig?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("selfLink")
        public var selfLink: String?
        @Named("storageBillingModel")
        public var storageBillingModel: GoogleBigqueryContracts.API.Projects.Datasets.Request.Create.StorageBillingModel?
        public var tags: [GoogleBigqueryContracts.API.Projects.Datasets.Request.Create.Tags]?
        public var type: String?

        @inline(never)
        public init(
            access: [GoogleBigqueryContracts.API.Projects.Datasets.Request.Create.Access]? = nil,
            catalogSource: String? = nil,
            creationTime: Coder::Coder.Text<Int64>? = nil,
            datasetReference: Google.Bigquery.DatasetReference? = nil,
            defaultCollation: String? = nil,
            defaultEncryptionConfiguration: Google.Bigquery.EncryptionConfiguration? = nil,
            defaultPartitionExpirationMs: Coder::Coder.Text<Int64>? = nil,
            defaultRoundingMode: GoogleBigqueryContracts.API.Projects.Datasets.Request.Create.DefaultRoundingMode? = nil,
            defaultTableExpirationMs: Coder::Coder.Text<Int64>? = nil,
            description: String? = nil,
            etag: String? = nil,
            externalCatalogDatasetOptions: Google.Bigquery.ExternalCatalogDatasetOptions? = nil,
            externalDatasetReference: Google.Bigquery.ExternalDatasetReference? = nil,
            failoverReservationId: String? = nil,
            friendlyName: String? = nil,
            id: String? = nil,
            isCaseInsensitive: Bool? = nil,
            kind: String? = nil,
            labels: [String: String]? = nil,
            lastModifiedTime: Coder::Coder.Text<Int64>? = nil,
            linkedDatasetMetadata: Google.Bigquery.LinkedDatasetMetadata? = nil,
            linkedDatasetSource: Google.Bigquery.LinkedDatasetSource? = nil,
            location: String? = nil,
            maxTimeTravelHours: Coder::Coder.Text<Int64>? = nil,
            replicas: [Google.Bigquery.Replica]? = nil,
            resourceTags: [String: String]? = nil,
            restrictions: Google.Bigquery.RestrictionConfig? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            selfLink: String? = nil,
            storageBillingModel: GoogleBigqueryContracts.API.Projects.Datasets.Request.Create.StorageBillingModel? = nil,
            tags: [GoogleBigqueryContracts.API.Projects.Datasets.Request.Create.Tags]? = nil,
            type: String? = nil
        ) {
            self.access = access
            self.catalogSource = catalogSource
            self.creationTime = creationTime
            self.datasetReference = datasetReference
            self.defaultCollation = defaultCollation
            self.defaultEncryptionConfiguration = defaultEncryptionConfiguration
            self.defaultPartitionExpirationMs = defaultPartitionExpirationMs
            self.defaultRoundingMode = defaultRoundingMode
            self.defaultTableExpirationMs = defaultTableExpirationMs
            self.description = description
            self.etag = etag
            self.externalCatalogDatasetOptions = externalCatalogDatasetOptions
            self.externalDatasetReference = externalDatasetReference
            self.failoverReservationId = failoverReservationId
            self.friendlyName = friendlyName
            self.id = id
            self.isCaseInsensitive = isCaseInsensitive
            self.kind = kind
            self.labels = labels
            self.lastModifiedTime = lastModifiedTime
            self.linkedDatasetMetadata = linkedDatasetMetadata
            self.linkedDatasetSource = linkedDatasetSource
            self.location = location
            self.maxTimeTravelHours = maxTimeTravelHours
            self.replicas = replicas
            self.resourceTags = resourceTags
            self.restrictions = restrictions
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.selfLink = selfLink
            self.storageBillingModel = storageBillingModel
            self.tags = tags
            self.type = type
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UndeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Undelete: Hashable, Sendable, JSON.Coded {
        @Named("deletionTime")
        public var deletionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(deletionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.deletionTime = deletionTime
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request.GetQuery.DatasetView {
    public var description: String { rawValue }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request.GetQuery {
    public enum DatasetView: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case datasetViewUnspecified = "DATASET_VIEW_UNSPECIFIED"
        case metadata = "METADATA"
        case acl = "ACL"
        case full = "FULL"
        case basic = "BASIC"
        case basicReplicaMetadataView = "BASIC_REPLICA_METADATA_VIEW"
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request.ReplaceQuery.UpdateMode {
    public var description: String { rawValue }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request.ReplaceQuery {
    public enum UpdateMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case updateModeUnspecified = "UPDATE_MODE_UNSPECIFIED"
        case updateMetadata = "UPDATE_METADATA"
        case updateAcl = "UPDATE_ACL"
        case updateFull = "UPDATE_FULL"
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request.Replace.DefaultRoundingMode {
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

extension GoogleBigqueryContracts.API.Projects.Datasets.Request.Replace.StorageBillingModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STORAGE_BILLING_MODEL_UNSPECIFIED": .storageBillingModelUnspecified
            case "LOGICAL": .logical
            case "PHYSICAL": .physical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .storageBillingModelUnspecified: "STORAGE_BILLING_MODEL_UNSPECIFIED"
        case .logical: "LOGICAL"
        case .physical: "PHYSICAL"
        case .other(let value): value
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Access: Hashable, Sendable, JSON.Coded {
        public var condition: Google.Bigquery.Expr?
        public var dataset: Google.Bigquery.DatasetAccessEntry?
        public var domain: String?
        @Named("groupByEmail")
        public var groupByEmail: String?
        @Named("iamMember")
        public var iamMember: String?
        public var role: String?
        public var routine: Google.Bigquery.RoutineReference?
        @Named("specialGroup")
        public var specialGroup: String?
        @Named("userByEmail")
        public var userByEmail: String?
        public var view: Google.Bigquery.TableReference?

        public init(
            condition: Google.Bigquery.Expr? = nil,
            dataset: Google.Bigquery.DatasetAccessEntry? = nil,
            domain: String? = nil,
            groupByEmail: String? = nil,
            iamMember: String? = nil,
            role: String? = nil,
            routine: Google.Bigquery.RoutineReference? = nil,
            specialGroup: String? = nil,
            userByEmail: String? = nil,
            view: Google.Bigquery.TableReference? = nil
        ) {
            self.condition = condition
            self.dataset = dataset
            self.domain = domain
            self.groupByEmail = groupByEmail
            self.iamMember = iamMember
            self.role = role
            self.routine = routine
            self.specialGroup = specialGroup
            self.userByEmail = userByEmail
            self.view = view
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request.Replace {
    public enum DefaultRoundingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case roundingModeUnspecified
        case roundHalfAwayFromZero
        case roundHalfEven
        case other(String)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request.Replace {
    public enum StorageBillingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case storageBillingModelUnspecified
        case logical
        case physical
        case other(String)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        @Named("tagKey")
        public var tagKey: String?
        @Named("tagValue")
        public var tagValue: String?

        public init(tagKey: String? = nil, tagValue: String? = nil) {
            self.tagKey = tagKey
            self.tagValue = tagValue
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request.UpdateQuery.UpdateMode {
    public var description: String { rawValue }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request.UpdateQuery {
    public enum UpdateMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case updateModeUnspecified = "UPDATE_MODE_UNSPECIFIED"
        case updateMetadata = "UPDATE_METADATA"
        case updateAcl = "UPDATE_ACL"
        case updateFull = "UPDATE_FULL"
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request.Update.DefaultRoundingMode {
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

extension GoogleBigqueryContracts.API.Projects.Datasets.Request.Update.StorageBillingModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STORAGE_BILLING_MODEL_UNSPECIFIED": .storageBillingModelUnspecified
            case "LOGICAL": .logical
            case "PHYSICAL": .physical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .storageBillingModelUnspecified: "STORAGE_BILLING_MODEL_UNSPECIFIED"
        case .logical: "LOGICAL"
        case .physical: "PHYSICAL"
        case .other(let value): value
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Access: Hashable, Sendable, JSON.Coded {
        public var condition: Google.Bigquery.Expr?
        public var dataset: Google.Bigquery.DatasetAccessEntry?
        public var domain: String?
        @Named("groupByEmail")
        public var groupByEmail: String?
        @Named("iamMember")
        public var iamMember: String?
        public var role: String?
        public var routine: Google.Bigquery.RoutineReference?
        @Named("specialGroup")
        public var specialGroup: String?
        @Named("userByEmail")
        public var userByEmail: String?
        public var view: Google.Bigquery.TableReference?

        public init(
            condition: Google.Bigquery.Expr? = nil,
            dataset: Google.Bigquery.DatasetAccessEntry? = nil,
            domain: String? = nil,
            groupByEmail: String? = nil,
            iamMember: String? = nil,
            role: String? = nil,
            routine: Google.Bigquery.RoutineReference? = nil,
            specialGroup: String? = nil,
            userByEmail: String? = nil,
            view: Google.Bigquery.TableReference? = nil
        ) {
            self.condition = condition
            self.dataset = dataset
            self.domain = domain
            self.groupByEmail = groupByEmail
            self.iamMember = iamMember
            self.role = role
            self.routine = routine
            self.specialGroup = specialGroup
            self.userByEmail = userByEmail
            self.view = view
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request.Update {
    public enum DefaultRoundingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case roundingModeUnspecified
        case roundHalfAwayFromZero
        case roundHalfEven
        case other(String)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request.Update {
    public enum StorageBillingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case storageBillingModelUnspecified
        case logical
        case physical
        case other(String)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        @Named("tagKey")
        public var tagKey: String?
        @Named("tagValue")
        public var tagValue: String?

        public init(tagKey: String? = nil, tagValue: String? = nil) {
            self.tagKey = tagKey
            self.tagValue = tagValue
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request.Create.DefaultRoundingMode {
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

extension GoogleBigqueryContracts.API.Projects.Datasets.Request.Create.StorageBillingModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STORAGE_BILLING_MODEL_UNSPECIFIED": .storageBillingModelUnspecified
            case "LOGICAL": .logical
            case "PHYSICAL": .physical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .storageBillingModelUnspecified: "STORAGE_BILLING_MODEL_UNSPECIFIED"
        case .logical: "LOGICAL"
        case .physical: "PHYSICAL"
        case .other(let value): value
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Access: Hashable, Sendable, JSON.Coded {
        public var condition: Google.Bigquery.Expr?
        public var dataset: Google.Bigquery.DatasetAccessEntry?
        public var domain: String?
        @Named("groupByEmail")
        public var groupByEmail: String?
        @Named("iamMember")
        public var iamMember: String?
        public var role: String?
        public var routine: Google.Bigquery.RoutineReference?
        @Named("specialGroup")
        public var specialGroup: String?
        @Named("userByEmail")
        public var userByEmail: String?
        public var view: Google.Bigquery.TableReference?

        public init(
            condition: Google.Bigquery.Expr? = nil,
            dataset: Google.Bigquery.DatasetAccessEntry? = nil,
            domain: String? = nil,
            groupByEmail: String? = nil,
            iamMember: String? = nil,
            role: String? = nil,
            routine: Google.Bigquery.RoutineReference? = nil,
            specialGroup: String? = nil,
            userByEmail: String? = nil,
            view: Google.Bigquery.TableReference? = nil
        ) {
            self.condition = condition
            self.dataset = dataset
            self.domain = domain
            self.groupByEmail = groupByEmail
            self.iamMember = iamMember
            self.role = role
            self.routine = routine
            self.specialGroup = specialGroup
            self.userByEmail = userByEmail
            self.view = view
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request.Create {
    public enum DefaultRoundingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case roundingModeUnspecified
        case roundHalfAwayFromZero
        case roundHalfEven
        case other(String)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request.Create {
    public enum StorageBillingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case storageBillingModelUnspecified
        case logical
        case physical
        case other(String)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        @Named("tagKey")
        public var tagKey: String?
        @Named("tagValue")
        public var tagValue: String?

        public init(tagKey: String? = nil, tagValue: String? = nil) {
            self.tagKey = tagKey
            self.tagValue = tagValue
        }
    }
}
