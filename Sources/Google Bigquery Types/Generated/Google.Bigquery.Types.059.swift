public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dataset: Hashable, Sendable, JSON.Coded {
        public var access: [Google.Bigquery.Dataset.Access]?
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
        public var defaultRoundingMode: Google.Bigquery.Dataset.DefaultRoundingMode?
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
        public var storageBillingModel: Google.Bigquery.Dataset.StorageBillingModel?
        public var tags: [Google.Bigquery.Dataset.Tags]?
        public var type: String?

        @inline(never)
        public init(
            access: [Google.Bigquery.Dataset.Access]? = nil,
            catalogSource: String? = nil,
            creationTime: Coder::Coder.Text<Int64>? = nil,
            datasetReference: Google.Bigquery.DatasetReference? = nil,
            defaultCollation: String? = nil,
            defaultEncryptionConfiguration: Google.Bigquery.EncryptionConfiguration? = nil,
            defaultPartitionExpirationMs: Coder::Coder.Text<Int64>? = nil,
            defaultRoundingMode: Google.Bigquery.Dataset.DefaultRoundingMode? = nil,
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
            storageBillingModel: Google.Bigquery.Dataset.StorageBillingModel? = nil,
            tags: [Google.Bigquery.Dataset.Tags]? = nil,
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

extension Google.Bigquery.Dataset.DefaultRoundingMode {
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

extension Google.Bigquery.Dataset.StorageBillingModel {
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

extension Google.Bigquery.Dataset {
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

extension Google.Bigquery.Dataset {
    public enum DefaultRoundingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case roundingModeUnspecified
        case roundHalfAwayFromZero
        case roundHalfEven
        case other(String)
    }
}

extension Google.Bigquery.Dataset {
    public enum StorageBillingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case storageBillingModelUnspecified
        case logical
        case physical
        case other(String)
    }
}

extension Google.Bigquery.Dataset {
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
