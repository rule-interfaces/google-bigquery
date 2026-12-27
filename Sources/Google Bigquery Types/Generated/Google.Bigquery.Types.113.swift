public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobConfigurationQuery: Hashable, Sendable, JSON.Coded {
        @Named("allowLargeResults")
        public var allowLargeResults: Bool?
        public var clustering: Google.Bigquery.Clustering?
        @Named("connectionProperties")
        public var connectionProperties: [Google.Bigquery.ConnectionProperty]?
        public var continuous: Bool?
        @Named("createDisposition")
        public var createDisposition: String?
        @Named("createSession")
        public var createSession: Bool?
        @Named("defaultDataset")
        public var defaultDataset: Google.Bigquery.DatasetReference?
        @Named("destinationEncryptionConfiguration")
        public var destinationEncryptionConfiguration: Google.Bigquery.EncryptionConfiguration?
        @Named("destinationTable")
        public var destinationTable: Google.Bigquery.TableReference?
        @Named("flattenResults")
        public var flattenResults: Bool?
        @Named("maximumBillingTier")
        public var maximumBillingTier: Int32?
        @Named("maximumBytesBilled")
        public var maximumBytesBilled: Coder::Coder.Text<Int64>?
        @Named("parameterMode")
        public var parameterMode: String?
        @Named("preserveNulls")
        public var preserveNulls: Bool?
        public var priority: String?
        public var query: String?
        @Named("queryParameters")
        public var queryParameters: [Google.Bigquery.QueryParameter]?
        @Named("rangePartitioning")
        public var rangePartitioning: Google.Bigquery.RangePartitioning?
        @Named("schemaUpdateOptions")
        public var schemaUpdateOptions: [String]?
        @Named("scriptOptions")
        public var scriptOptions: Google.Bigquery.ScriptOptions?
        @Named("secureContext")
        public var secureContext: Google.Bigquery.SecureContext?
        @Named("systemVariables")
        public var systemVariables: Google.Bigquery.SystemVariables?
        @Named("tableDefinitions")
        public var tableDefinitions: [String: Google.Bigquery.ExternalDataConfiguration]?
        @Named("timePartitioning")
        public var timePartitioning: Google.Bigquery.TimePartitioning?
        @Named("useLegacySql")
        public var useLegacySql: Bool?
        @Named("useQueryCache")
        public var useQueryCache: Bool?
        @Named("userDefinedFunctionResources")
        public var userDefinedFunctionResources: [Google.Bigquery.UserDefinedFunctionResource]?
        @Named("writeDisposition")
        public var writeDisposition: String?
        @Named("writeIncrementalResults")
        public var writeIncrementalResults: Bool?

        public init(
            allowLargeResults: Bool? = nil,
            clustering: Google.Bigquery.Clustering? = nil,
            connectionProperties: [Google.Bigquery.ConnectionProperty]? = nil,
            continuous: Bool? = nil,
            createDisposition: String? = nil,
            createSession: Bool? = nil,
            defaultDataset: Google.Bigquery.DatasetReference? = nil,
            destinationEncryptionConfiguration: Google.Bigquery.EncryptionConfiguration? = nil,
            destinationTable: Google.Bigquery.TableReference? = nil,
            flattenResults: Bool? = nil,
            maximumBillingTier: Int32? = nil,
            maximumBytesBilled: Coder::Coder.Text<Int64>? = nil,
            parameterMode: String? = nil,
            preserveNulls: Bool? = nil,
            priority: String? = nil,
            query: String? = nil,
            queryParameters: [Google.Bigquery.QueryParameter]? = nil,
            rangePartitioning: Google.Bigquery.RangePartitioning? = nil,
            schemaUpdateOptions: [String]? = nil,
            scriptOptions: Google.Bigquery.ScriptOptions? = nil,
            secureContext: Google.Bigquery.SecureContext? = nil,
            systemVariables: Google.Bigquery.SystemVariables? = nil,
            tableDefinitions: [String: Google.Bigquery.ExternalDataConfiguration]? = nil,
            timePartitioning: Google.Bigquery.TimePartitioning? = nil,
            useLegacySql: Bool? = nil,
            useQueryCache: Bool? = nil,
            userDefinedFunctionResources: [Google.Bigquery.UserDefinedFunctionResource]? = nil,
            writeDisposition: String? = nil,
            writeIncrementalResults: Bool? = nil
        ) {
            self.allowLargeResults = allowLargeResults
            self.clustering = clustering
            self.connectionProperties = connectionProperties
            self.continuous = continuous
            self.createDisposition = createDisposition
            self.createSession = createSession
            self.defaultDataset = defaultDataset
            self.destinationEncryptionConfiguration = destinationEncryptionConfiguration
            self.destinationTable = destinationTable
            self.flattenResults = flattenResults
            self.maximumBillingTier = maximumBillingTier
            self.maximumBytesBilled = maximumBytesBilled
            self.parameterMode = parameterMode
            self.preserveNulls = preserveNulls
            self.priority = priority
            self.query = query
            self.queryParameters = queryParameters
            self.rangePartitioning = rangePartitioning
            self.schemaUpdateOptions = schemaUpdateOptions
            self.scriptOptions = scriptOptions
            self.secureContext = secureContext
            self.systemVariables = systemVariables
            self.tableDefinitions = tableDefinitions
            self.timePartitioning = timePartitioning
            self.useLegacySql = useLegacySql
            self.useQueryCache = useQueryCache
            self.userDefinedFunctionResources = userDefinedFunctionResources
            self.writeDisposition = writeDisposition
            self.writeIncrementalResults = writeIncrementalResults
        }
    }
}
