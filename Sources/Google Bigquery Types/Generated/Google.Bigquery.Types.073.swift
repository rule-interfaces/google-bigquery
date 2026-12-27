import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryParameter: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("parameterType")
        public var parameterType: Google.Bigquery.QueryParameterType?
        @Named("parameterValue")
        public var parameterValue: Google.Bigquery.QueryParameterValue?

        public init(name: String? = nil, parameterType: Google.Bigquery.QueryParameterType? = nil, parameterValue: Google.Bigquery.QueryParameterValue? = nil) {
            self.name = name
            self.parameterType = parameterType
            self.parameterValue = parameterValue
        }
    }
}
