import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ViewDefinition: Hashable, Sendable, JSON.Coded {
        @Named("foreignDefinitions")
        public var foreignDefinitions: [Google.Bigquery.ForeignViewDefinition]?
        @Named("privacyPolicy")
        public var privacyPolicy: Google.Bigquery.PrivacyPolicy?
        public var query: String?
        @Named("useExplicitColumnNames")
        public var useExplicitColumnNames: Bool?
        @Named("useLegacySql")
        public var useLegacySql: Bool?
        @Named("userDefinedFunctionResources")
        public var userDefinedFunctionResources: [Google.Bigquery.UserDefinedFunctionResource]?

        public init(
            foreignDefinitions: [Google.Bigquery.ForeignViewDefinition]? = nil,
            privacyPolicy: Google.Bigquery.PrivacyPolicy? = nil,
            query: String? = nil,
            useExplicitColumnNames: Bool? = nil,
            useLegacySql: Bool? = nil,
            userDefinedFunctionResources: [Google.Bigquery.UserDefinedFunctionResource]? = nil
        ) {
            self.foreignDefinitions = foreignDefinitions
            self.privacyPolicy = privacyPolicy
            self.query = query
            self.useExplicitColumnNames = useExplicitColumnNames
            self.useLegacySql = useLegacySql
            self.userDefinedFunctionResources = userDefinedFunctionResources
        }
    }
}
