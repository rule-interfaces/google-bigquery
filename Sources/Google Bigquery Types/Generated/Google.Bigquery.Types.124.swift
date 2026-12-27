import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryParameterValue: Hashable, Sendable, JSON.Coded {
        @Named("arrayValues")
        public var arrayValues: [Google.Bigquery.QueryParameterValue]?
        @Named("rangeValue")
        public var rangeValue: Google.Bigquery.RangeValue?
        @Named("structValues")
        public var structValues: [String: Google.Bigquery.QueryParameterValue]?
        public var value: String?

        public init(
            arrayValues: [Google.Bigquery.QueryParameterValue]? = nil,
            rangeValue: Google.Bigquery.RangeValue? = nil,
            structValues: [String: Google.Bigquery.QueryParameterValue]? = nil,
            value: String? = nil
        ) {
            self.arrayValues = arrayValues
            self.rangeValue = rangeValue
            self.structValues = structValues
            self.value = value
        }
    }
}
