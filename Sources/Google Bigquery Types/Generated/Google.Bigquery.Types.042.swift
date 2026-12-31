import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalDataConfiguration: Hashable, Sendable, JSON.Coded {
        public var autodetect: Bool?
        @Named("avroOptions")
        public var avroOptions: Google.Bigquery.AvroOptions?
        @Named("bigtableOptions")
        public var bigtableOptions: Google.Bigquery.BigtableOptions?
        public var compression: String?
        @Named("connectionId")
        public var connectionId: String?
        @Named("csvOptions")
        public var csvOptions: Google.Bigquery.CsvOptions?
        @Named("dateFormat")
        public var dateFormat: String?
        @Named("datetimeFormat")
        public var datetimeFormat: String?
        @Named("decimalTargetTypes")
        public var decimalTargetTypes: [Google.Bigquery.ExternalDataConfiguration.DecimalTargetTypes]?
        @Named("fileSetSpecType")
        public var fileSetSpecType: Google.Bigquery.ExternalDataConfiguration.FileSetSpecType?
        @Named("googleSheetsOptions")
        public var googleSheetsOptions: Google.Bigquery.GoogleSheetsOptions?
        @Named("hivePartitioningOptions")
        public var hivePartitioningOptions: Google.Bigquery.HivePartitioningOptions?
        @Named("ignoreUnknownValues")
        public var ignoreUnknownValues: Bool?
        @Named("jsonExtension")
        public var jsonExtension: Google.Bigquery.ExternalDataConfiguration.JsonExtension?
        @Named("jsonOptions")
        public var jsonOptions: Google.Bigquery.JsonOptions?
        @Named("maxBadRecords")
        public var maxBadRecords: Int32?
        @Named("metadataCacheMode")
        public var metadataCacheMode: Google.Bigquery.ExternalDataConfiguration.MetadataCacheMode?
        @Named("objectMetadata")
        public var objectMetadata: Google.Bigquery.ExternalDataConfiguration.ObjectMetadata?
        @Named("parquetOptions")
        public var parquetOptions: Google.Bigquery.ParquetOptions?
        @Named("referenceFileSchemaUri")
        public var referenceFileSchemaUri: String?
        public var schema: Google.Bigquery.TableSchema?
        @Named("sourceFormat")
        public var sourceFormat: String?
        @Named("sourceUris")
        public var sourceUris: [String]?
        @Named("timeFormat")
        public var timeFormat: String?
        @Named("timeZone")
        public var timeZone: String?
        @Named("timestampFormat")
        public var timestampFormat: String?
        @Named("timestampTargetPrecision")
        public var timestampTargetPrecision: [Int32]?

        @inline(never)
        public init(
            autodetect: Bool? = nil,
            avroOptions: Google.Bigquery.AvroOptions? = nil,
            bigtableOptions: Google.Bigquery.BigtableOptions? = nil,
            compression: String? = nil,
            connectionId: String? = nil,
            csvOptions: Google.Bigquery.CsvOptions? = nil,
            dateFormat: String? = nil,
            datetimeFormat: String? = nil,
            decimalTargetTypes: [Google.Bigquery.ExternalDataConfiguration.DecimalTargetTypes]? = nil,
            fileSetSpecType: Google.Bigquery.ExternalDataConfiguration.FileSetSpecType? = nil,
            googleSheetsOptions: Google.Bigquery.GoogleSheetsOptions? = nil,
            hivePartitioningOptions: Google.Bigquery.HivePartitioningOptions? = nil,
            ignoreUnknownValues: Bool? = nil,
            jsonExtension: Google.Bigquery.ExternalDataConfiguration.JsonExtension? = nil,
            jsonOptions: Google.Bigquery.JsonOptions? = nil,
            maxBadRecords: Int32? = nil,
            metadataCacheMode: Google.Bigquery.ExternalDataConfiguration.MetadataCacheMode? = nil,
            objectMetadata: Google.Bigquery.ExternalDataConfiguration.ObjectMetadata? = nil,
            parquetOptions: Google.Bigquery.ParquetOptions? = nil,
            referenceFileSchemaUri: String? = nil,
            schema: Google.Bigquery.TableSchema? = nil,
            sourceFormat: String? = nil,
            sourceUris: [String]? = nil,
            timeFormat: String? = nil,
            timeZone: String? = nil,
            timestampFormat: String? = nil,
            timestampTargetPrecision: [Int32]? = nil
        ) {
            self.autodetect = autodetect
            self.avroOptions = avroOptions
            self.bigtableOptions = bigtableOptions
            self.compression = compression
            self.connectionId = connectionId
            self.csvOptions = csvOptions
            self.dateFormat = dateFormat
            self.datetimeFormat = datetimeFormat
            self.decimalTargetTypes = decimalTargetTypes
            self.fileSetSpecType = fileSetSpecType
            self.googleSheetsOptions = googleSheetsOptions
            self.hivePartitioningOptions = hivePartitioningOptions
            self.ignoreUnknownValues = ignoreUnknownValues
            self.jsonExtension = jsonExtension
            self.jsonOptions = jsonOptions
            self.maxBadRecords = maxBadRecords
            self.metadataCacheMode = metadataCacheMode
            self.objectMetadata = objectMetadata
            self.parquetOptions = parquetOptions
            self.referenceFileSchemaUri = referenceFileSchemaUri
            self.schema = schema
            self.sourceFormat = sourceFormat
            self.sourceUris = sourceUris
            self.timeFormat = timeFormat
            self.timeZone = timeZone
            self.timestampFormat = timestampFormat
            self.timestampTargetPrecision = timestampTargetPrecision
        }
    }
}

extension Google.Bigquery.ExternalDataConfiguration.DecimalTargetTypes {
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

extension Google.Bigquery.ExternalDataConfiguration.FileSetSpecType {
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

extension Google.Bigquery.ExternalDataConfiguration.JsonExtension {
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

extension Google.Bigquery.ExternalDataConfiguration.MetadataCacheMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "METADATA_CACHE_MODE_UNSPECIFIED": .metadataCacheModeUnspecified
            case "AUTOMATIC": .automatic
            case "MANUAL": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .metadataCacheModeUnspecified: "METADATA_CACHE_MODE_UNSPECIFIED"
        case .automatic: "AUTOMATIC"
        case .manual: "MANUAL"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.ExternalDataConfiguration.ObjectMetadata {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OBJECT_METADATA_UNSPECIFIED": .objectMetadataUnspecified
            case "DIRECTORY": .directory
            case "SIMPLE": .simple
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .objectMetadataUnspecified: "OBJECT_METADATA_UNSPECIFIED"
        case .directory: "DIRECTORY"
        case .simple: "SIMPLE"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.ExternalDataConfiguration {
    public enum DecimalTargetTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case decimalTargetTypeUnspecified
        case numeric
        case bignumeric
        case string
        case other(String)
    }
}

extension Google.Bigquery.ExternalDataConfiguration {
    public enum FileSetSpecType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fileSetSpecTypeFileSystemMatch
        case fileSetSpecTypeNewLineDelimitedManifest
        case other(String)
    }
}

extension Google.Bigquery.ExternalDataConfiguration {
    public enum JsonExtension: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case jsonExtensionUnspecified
        case geojson
        case other(String)
    }
}

extension Google.Bigquery.ExternalDataConfiguration {
    public enum MetadataCacheMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metadataCacheModeUnspecified
        case automatic
        case manual
        case other(String)
    }
}

extension Google.Bigquery.ExternalDataConfiguration {
    public enum ObjectMetadata: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case objectMetadataUnspecified
        case directory
        case simple
        case other(String)
    }
}
