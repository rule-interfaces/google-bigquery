import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobConfigurationLoad: Hashable, Sendable, JSON.Coded {
        @Named("allowJaggedRows")
        public var allowJaggedRows: Bool?
        @Named("allowQuotedNewlines")
        public var allowQuotedNewlines: Bool?
        public var autodetect: Bool?
        public var clustering: Google.Bigquery.Clustering?
        @Named("columnNameCharacterMap")
        public var columnNameCharacterMap: Google.Bigquery.JobConfigurationLoad.ColumnNameCharacterMap?
        @Named("connectionProperties")
        public var connectionProperties: [Google.Bigquery.ConnectionProperty]?
        @Named("copyFilesOnly")
        public var copyFilesOnly: Bool?
        @Named("createDisposition")
        public var createDisposition: String?
        @Named("createSession")
        public var createSession: Bool?
        @Named("dateFormat")
        public var dateFormat: String?
        @Named("datetimeFormat")
        public var datetimeFormat: String?
        @Named("decimalTargetTypes")
        public var decimalTargetTypes: [Google.Bigquery.JobConfigurationLoad.DecimalTargetTypes]?
        @Named("destinationEncryptionConfiguration")
        public var destinationEncryptionConfiguration: Google.Bigquery.EncryptionConfiguration?
        @Named("destinationTable")
        public var destinationTable: Google.Bigquery.TableReference?
        @Named("destinationTableProperties")
        public var destinationTableProperties: Google.Bigquery.DestinationTableProperties?
        public var encoding: String?
        @Named("fieldDelimiter")
        public var fieldDelimiter: String?
        @Named("fileSetSpecType")
        public var fileSetSpecType: Google.Bigquery.JobConfigurationLoad.FileSetSpecType?
        @Named("hivePartitioningOptions")
        public var hivePartitioningOptions: Google.Bigquery.HivePartitioningOptions?
        @Named("ignoreUnknownValues")
        public var ignoreUnknownValues: Bool?
        @Named("jsonExtension")
        public var jsonExtension: Google.Bigquery.JobConfigurationLoad.JsonExtension?
        @Named("maxBadRecords")
        public var maxBadRecords: Int32?
        @Named("nullMarker")
        public var nullMarker: String?
        @Named("nullMarkers")
        public var nullMarkers: [String]?
        @Named("parquetOptions")
        public var parquetOptions: Google.Bigquery.ParquetOptions?
        @Named("preserveAsciiControlCharacters")
        public var preserveAsciiControlCharacters: Bool?
        @Named("projectionFields")
        public var projectionFields: [String]?
        public var quote: String?
        @Named("rangePartitioning")
        public var rangePartitioning: Google.Bigquery.RangePartitioning?
        @Named("referenceFileSchemaUri")
        public var referenceFileSchemaUri: String?
        public var schema: Google.Bigquery.TableSchema?
        @Named("schemaInline")
        public var schemaInline: String?
        @Named("schemaInlineFormat")
        public var schemaInlineFormat: String?
        @Named("schemaUpdateOptions")
        public var schemaUpdateOptions: [String]?
        @Named("skipLeadingRows")
        public var skipLeadingRows: Int32?
        @Named("sourceColumnMatch")
        public var sourceColumnMatch: Google.Bigquery.JobConfigurationLoad.SourceColumnMatch?
        @Named("sourceFormat")
        public var sourceFormat: String?
        @Named("sourceUris")
        public var sourceUris: [String]?
        @Named("timeFormat")
        public var timeFormat: String?
        @Named("timePartitioning")
        public var timePartitioning: Google.Bigquery.TimePartitioning?
        @Named("timeZone")
        public var timeZone: String?
        @Named("timestampFormat")
        public var timestampFormat: String?
        @Named("timestampTargetPrecision")
        public var timestampTargetPrecision: [Int32]?
        @Named("useAvroLogicalTypes")
        public var useAvroLogicalTypes: Bool?
        @Named("writeDisposition")
        public var writeDisposition: String?

        @inline(never)
        public init(
            allowJaggedRows: Bool? = nil,
            allowQuotedNewlines: Bool? = nil,
            autodetect: Bool? = nil,
            clustering: Google.Bigquery.Clustering? = nil,
            columnNameCharacterMap: Google.Bigquery.JobConfigurationLoad.ColumnNameCharacterMap? = nil,
            connectionProperties: [Google.Bigquery.ConnectionProperty]? = nil,
            copyFilesOnly: Bool? = nil,
            createDisposition: String? = nil,
            createSession: Bool? = nil,
            dateFormat: String? = nil,
            datetimeFormat: String? = nil,
            decimalTargetTypes: [Google.Bigquery.JobConfigurationLoad.DecimalTargetTypes]? = nil,
            destinationEncryptionConfiguration: Google.Bigquery.EncryptionConfiguration? = nil,
            destinationTable: Google.Bigquery.TableReference? = nil,
            destinationTableProperties: Google.Bigquery.DestinationTableProperties? = nil,
            encoding: String? = nil,
            fieldDelimiter: String? = nil,
            fileSetSpecType: Google.Bigquery.JobConfigurationLoad.FileSetSpecType? = nil,
            hivePartitioningOptions: Google.Bigquery.HivePartitioningOptions? = nil,
            ignoreUnknownValues: Bool? = nil,
            jsonExtension: Google.Bigquery.JobConfigurationLoad.JsonExtension? = nil,
            maxBadRecords: Int32? = nil,
            nullMarker: String? = nil,
            nullMarkers: [String]? = nil,
            parquetOptions: Google.Bigquery.ParquetOptions? = nil,
            preserveAsciiControlCharacters: Bool? = nil,
            projectionFields: [String]? = nil,
            quote: String? = nil,
            rangePartitioning: Google.Bigquery.RangePartitioning? = nil,
            referenceFileSchemaUri: String? = nil,
            schema: Google.Bigquery.TableSchema? = nil,
            schemaInline: String? = nil,
            schemaInlineFormat: String? = nil,
            schemaUpdateOptions: [String]? = nil,
            skipLeadingRows: Int32? = nil,
            sourceColumnMatch: Google.Bigquery.JobConfigurationLoad.SourceColumnMatch? = nil,
            sourceFormat: String? = nil,
            sourceUris: [String]? = nil,
            timeFormat: String? = nil,
            timePartitioning: Google.Bigquery.TimePartitioning? = nil,
            timeZone: String? = nil,
            timestampFormat: String? = nil,
            timestampTargetPrecision: [Int32]? = nil,
            useAvroLogicalTypes: Bool? = nil,
            writeDisposition: String? = nil
        ) {
            self.allowJaggedRows = allowJaggedRows
            self.allowQuotedNewlines = allowQuotedNewlines
            self.autodetect = autodetect
            self.clustering = clustering
            self.columnNameCharacterMap = columnNameCharacterMap
            self.connectionProperties = connectionProperties
            self.copyFilesOnly = copyFilesOnly
            self.createDisposition = createDisposition
            self.createSession = createSession
            self.dateFormat = dateFormat
            self.datetimeFormat = datetimeFormat
            self.decimalTargetTypes = decimalTargetTypes
            self.destinationEncryptionConfiguration = destinationEncryptionConfiguration
            self.destinationTable = destinationTable
            self.destinationTableProperties = destinationTableProperties
            self.encoding = encoding
            self.fieldDelimiter = fieldDelimiter
            self.fileSetSpecType = fileSetSpecType
            self.hivePartitioningOptions = hivePartitioningOptions
            self.ignoreUnknownValues = ignoreUnknownValues
            self.jsonExtension = jsonExtension
            self.maxBadRecords = maxBadRecords
            self.nullMarker = nullMarker
            self.nullMarkers = nullMarkers
            self.parquetOptions = parquetOptions
            self.preserveAsciiControlCharacters = preserveAsciiControlCharacters
            self.projectionFields = projectionFields
            self.quote = quote
            self.rangePartitioning = rangePartitioning
            self.referenceFileSchemaUri = referenceFileSchemaUri
            self.schema = schema
            self.schemaInline = schemaInline
            self.schemaInlineFormat = schemaInlineFormat
            self.schemaUpdateOptions = schemaUpdateOptions
            self.skipLeadingRows = skipLeadingRows
            self.sourceColumnMatch = sourceColumnMatch
            self.sourceFormat = sourceFormat
            self.sourceUris = sourceUris
            self.timeFormat = timeFormat
            self.timePartitioning = timePartitioning
            self.timeZone = timeZone
            self.timestampFormat = timestampFormat
            self.timestampTargetPrecision = timestampTargetPrecision
            self.useAvroLogicalTypes = useAvroLogicalTypes
            self.writeDisposition = writeDisposition
        }
    }
}

extension Google.Bigquery.JobConfigurationLoad.ColumnNameCharacterMap {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COLUMN_NAME_CHARACTER_MAP_UNSPECIFIED": .columnNameCharacterMapUnspecified
            case "STRICT": .strict
            case "V1": .v1
            case "V2": .v2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .columnNameCharacterMapUnspecified: "COLUMN_NAME_CHARACTER_MAP_UNSPECIFIED"
        case .strict: "STRICT"
        case .v1: "V1"
        case .v2: "V2"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.JobConfigurationLoad.DecimalTargetTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DECIMAL_TARGET_TYPE_UNSPECIFIED": .decimalTargetTypeUnspecified
            case "NUMERIC": .numeric
            case "BIGNUMERIC": .bignumeric
            case "STRING": .string
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .decimalTargetTypeUnspecified: "DECIMAL_TARGET_TYPE_UNSPECIFIED"
        case .numeric: "NUMERIC"
        case .bignumeric: "BIGNUMERIC"
        case .string: "STRING"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.JobConfigurationLoad.FileSetSpecType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FILE_SET_SPEC_TYPE_FILE_SYSTEM_MATCH": .fileSetSpecTypeFileSystemMatch
            case "FILE_SET_SPEC_TYPE_NEW_LINE_DELIMITED_MANIFEST": .fileSetSpecTypeNewLineDelimitedManifest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fileSetSpecTypeFileSystemMatch: "FILE_SET_SPEC_TYPE_FILE_SYSTEM_MATCH"
        case .fileSetSpecTypeNewLineDelimitedManifest: "FILE_SET_SPEC_TYPE_NEW_LINE_DELIMITED_MANIFEST"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.JobConfigurationLoad.JsonExtension {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "JSON_EXTENSION_UNSPECIFIED": .jsonExtensionUnspecified
            case "GEOJSON": .geojson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .jsonExtensionUnspecified: "JSON_EXTENSION_UNSPECIFIED"
        case .geojson: "GEOJSON"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.JobConfigurationLoad.SourceColumnMatch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SOURCE_COLUMN_MATCH_UNSPECIFIED": .sourceColumnMatchUnspecified
            case "POSITION": .position
            case "NAME": .name
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sourceColumnMatchUnspecified: "SOURCE_COLUMN_MATCH_UNSPECIFIED"
        case .position: "POSITION"
        case .name: "NAME"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.JobConfigurationLoad {
    public enum ColumnNameCharacterMap: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case columnNameCharacterMapUnspecified
        case strict
        case v1
        case v2
        case other(String)
    }
}

extension Google.Bigquery.JobConfigurationLoad {
    public enum DecimalTargetTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case decimalTargetTypeUnspecified
        case numeric
        case bignumeric
        case string
        case other(String)
    }
}

extension Google.Bigquery.JobConfigurationLoad {
    public enum FileSetSpecType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fileSetSpecTypeFileSystemMatch
        case fileSetSpecTypeNewLineDelimitedManifest
        case other(String)
    }
}

extension Google.Bigquery.JobConfigurationLoad {
    public enum JsonExtension: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case jsonExtensionUnspecified
        case geojson
        case other(String)
    }
}

extension Google.Bigquery.JobConfigurationLoad {
    public enum SourceColumnMatch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sourceColumnMatchUnspecified
        case position
        case name
        case other(String)
    }
}
