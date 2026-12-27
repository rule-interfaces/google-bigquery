public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableFieldSchema: Hashable, Sendable, JSON.Coded {
        public var categories: Google.Bigquery.TableFieldSchema.Categories?
        public var collation: String?
        @Named("dataGovernanceTagsInfo")
        public var dataGovernanceTagsInfo: Google.Bigquery.TableFieldSchema.DataGovernanceTagsInfo?
        @Named("dataPolicies")
        public var dataPolicies: [Google.Bigquery.DataPolicyOption]?
        @Named("dataPolicyList")
        public var dataPolicyList: Google.Bigquery.DataPolicyList?
        @Named("defaultValueExpression")
        public var defaultValueExpression: String?
        public var description: String?
        public var fields: [Google.Bigquery.TableFieldSchema]?
        @Named("foreignTypeDefinition")
        public var foreignTypeDefinition: String?
        @Named("generatedColumn")
        public var generatedColumn: Google.Bigquery.GeneratedColumn?
        @Named("maxLength")
        public var maxLength: Coder::Coder.Text<Int64>?
        public var mode: String?
        public var name: String?
        @Named("policyTags")
        public var policyTags: Google.Bigquery.TableFieldSchema.PolicyTags?
        public var precision: Coder::Coder.Text<Int64>?
        @Named("rangeElementType")
        public var rangeElementType: Google.Bigquery.TableFieldSchema.RangeElementType?
        @Named("roundingMode")
        public var roundingMode: Google.Bigquery.TableFieldSchema.RoundingMode?
        public var scale: Coder::Coder.Text<Int64>?
        @Named("timestampPrecision")
        public var timestampPrecision: Coder::Coder.Text<Int64>?
        public var type: String?

        public init(
            categories: Google.Bigquery.TableFieldSchema.Categories? = nil,
            collation: String? = nil,
            dataGovernanceTagsInfo: Google.Bigquery.TableFieldSchema.DataGovernanceTagsInfo? = nil,
            dataPolicies: [Google.Bigquery.DataPolicyOption]? = nil,
            dataPolicyList: Google.Bigquery.DataPolicyList? = nil,
            defaultValueExpression: String? = nil,
            description: String? = nil,
            fields: [Google.Bigquery.TableFieldSchema]? = nil,
            foreignTypeDefinition: String? = nil,
            generatedColumn: Google.Bigquery.GeneratedColumn? = nil,
            maxLength: Coder::Coder.Text<Int64>? = nil,
            mode: String? = nil,
            name: String? = nil,
            policyTags: Google.Bigquery.TableFieldSchema.PolicyTags? = nil,
            precision: Coder::Coder.Text<Int64>? = nil,
            rangeElementType: Google.Bigquery.TableFieldSchema.RangeElementType? = nil,
            roundingMode: Google.Bigquery.TableFieldSchema.RoundingMode? = nil,
            scale: Coder::Coder.Text<Int64>? = nil,
            timestampPrecision: Coder::Coder.Text<Int64>? = nil,
            type: String? = nil
        ) {
            self.categories = categories
            self.collation = collation
            self.dataGovernanceTagsInfo = dataGovernanceTagsInfo
            self.dataPolicies = dataPolicies
            self.dataPolicyList = dataPolicyList
            self.defaultValueExpression = defaultValueExpression
            self.description = description
            self.fields = fields
            self.foreignTypeDefinition = foreignTypeDefinition
            self.generatedColumn = generatedColumn
            self.maxLength = maxLength
            self.mode = mode
            self.name = name
            self.policyTags = policyTags
            self.precision = precision
            self.rangeElementType = rangeElementType
            self.roundingMode = roundingMode
            self.scale = scale
            self.timestampPrecision = timestampPrecision
            self.type = type
        }
    }
}

extension Google.Bigquery.TableFieldSchema.RoundingMode {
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

extension Google.Bigquery.TableFieldSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Categories: Hashable, Sendable, JSON.Coded {
        public var names: [String]?

        public init(names: [String]? = nil) {
            self.names = names
        }
    }
}

extension Google.Bigquery.TableFieldSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataGovernanceTagsInfo: Hashable, Sendable, JSON.Coded {
        @Named("dataGovernanceTags")
        public var dataGovernanceTags: [String: String]?

        public init(dataGovernanceTags: [String: String]? = nil) {
            self.dataGovernanceTags = dataGovernanceTags
        }
    }
}

extension Google.Bigquery.TableFieldSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PolicyTags: Hashable, Sendable, JSON.Coded {
        public var names: [String]?

        public init(names: [String]? = nil) {
            self.names = names
        }
    }
}

extension Google.Bigquery.TableFieldSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RangeElementType: Hashable, Sendable, JSON.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}

extension Google.Bigquery.TableFieldSchema {
    public enum RoundingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case roundingModeUnspecified
        case roundHalfAwayFromZero
        case roundHalfEven
        case other(String)
    }
}
