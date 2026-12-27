import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobConfigurationExtract: Hashable, Sendable, JSON.Coded {
        public var compression: String?
        @Named("destinationFormat")
        public var destinationFormat: String?
        @Named("destinationUri")
        public var destinationUri: String?
        @Named("destinationUris")
        public var destinationUris: [String]?
        @Named("fieldDelimiter")
        public var fieldDelimiter: String?
        @Named("modelExtractOptions")
        public var modelExtractOptions: Google.Bigquery.ModelExtractOptions?
        @Named("nativeGeographyExportEnabled")
        public var nativeGeographyExportEnabled: Bool?
        @Named("printHeader")
        public var printHeader: Bool?
        @Named("secureContext")
        public var secureContext: Google.Bigquery.SecureContext?
        @Named("sourceModel")
        public var sourceModel: Google.Bigquery.ModelReference?
        @Named("sourceTable")
        public var sourceTable: Google.Bigquery.TableReference?
        @Named("useAvroLogicalTypes")
        public var useAvroLogicalTypes: Bool?

        public init(
            compression: String? = nil,
            destinationFormat: String? = nil,
            destinationUri: String? = nil,
            destinationUris: [String]? = nil,
            fieldDelimiter: String? = nil,
            modelExtractOptions: Google.Bigquery.ModelExtractOptions? = nil,
            nativeGeographyExportEnabled: Bool? = nil,
            printHeader: Bool? = nil,
            secureContext: Google.Bigquery.SecureContext? = nil,
            sourceModel: Google.Bigquery.ModelReference? = nil,
            sourceTable: Google.Bigquery.TableReference? = nil,
            useAvroLogicalTypes: Bool? = nil
        ) {
            self.compression = compression
            self.destinationFormat = destinationFormat
            self.destinationUri = destinationUri
            self.destinationUris = destinationUris
            self.fieldDelimiter = fieldDelimiter
            self.modelExtractOptions = modelExtractOptions
            self.nativeGeographyExportEnabled = nativeGeographyExportEnabled
            self.printHeader = printHeader
            self.secureContext = secureContext
            self.sourceModel = sourceModel
            self.sourceTable = sourceTable
            self.useAvroLogicalTypes = useAvroLogicalTypes
        }
    }
}
