public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryParameterType: Hashable, Sendable, JSON.Coded {
        @Named("arrayType")
        public var arrayType: Google.Bigquery.Indirect<Google.Bigquery.QueryParameterType>?
        @Named("rangeElementType")
        public var rangeElementType: Google.Bigquery.Indirect<Google.Bigquery.QueryParameterType>?
        @Named("structTypes")
        public var structTypes: [Google.Bigquery.QueryParameterType.StructTypes]?
        @Named("timestampPrecision")
        public var timestampPrecision: Coder::Coder.Text<Int64>?
        public var type: String?

        public init(
            arrayType: Google.Bigquery.Indirect<Google.Bigquery.QueryParameterType>? = nil,
            rangeElementType: Google.Bigquery.Indirect<Google.Bigquery.QueryParameterType>? = nil,
            structTypes: [Google.Bigquery.QueryParameterType.StructTypes]? = nil,
            timestampPrecision: Coder::Coder.Text<Int64>? = nil,
            type: String? = nil
        ) {
            self.arrayType = arrayType
            self.rangeElementType = rangeElementType
            self.structTypes = structTypes
            self.timestampPrecision = timestampPrecision
            self.type = type
        }
    }
}

extension Google.Bigquery.QueryParameterType {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StructTypes: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?
        public var type: Google.Bigquery.Indirect<Google.Bigquery.QueryParameterType>?

        public init(description: String? = nil, name: String? = nil, type: Google.Bigquery.Indirect<Google.Bigquery.QueryParameterType>? = nil) {
            self.description = description
            self.name = name
            self.type = type
        }
    }
}
