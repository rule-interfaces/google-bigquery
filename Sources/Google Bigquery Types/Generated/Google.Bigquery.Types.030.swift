import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BigLakeConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("connectionId")
        public var connectionId: String?
        @Named("fileFormat")
        public var fileFormat: Google.Bigquery.BigLakeConfiguration.FileFormat?
        @Named("metadataExportMode")
        public var metadataExportMode: Google.Bigquery.BigLakeConfiguration.MetadataExportMode?
        @Named("storageUri")
        public var storageUri: String?
        @Named("tableFormat")
        public var tableFormat: Google.Bigquery.BigLakeConfiguration.TableFormat?
        @Named("tableFormatVersion")
        public var tableFormatVersion: String?

        public init(
            connectionId: String? = nil,
            fileFormat: Google.Bigquery.BigLakeConfiguration.FileFormat? = nil,
            metadataExportMode: Google.Bigquery.BigLakeConfiguration.MetadataExportMode? = nil,
            storageUri: String? = nil,
            tableFormat: Google.Bigquery.BigLakeConfiguration.TableFormat? = nil,
            tableFormatVersion: String? = nil
        ) {
            self.connectionId = connectionId
            self.fileFormat = fileFormat
            self.metadataExportMode = metadataExportMode
            self.storageUri = storageUri
            self.tableFormat = tableFormat
            self.tableFormatVersion = tableFormatVersion
        }
    }
}

extension Google.Bigquery.BigLakeConfiguration.FileFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FILE_FORMAT_UNSPECIFIED": .fileFormatUnspecified
            case "PARQUET": .parquet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fileFormatUnspecified: "FILE_FORMAT_UNSPECIFIED"
        case .parquet: "PARQUET"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.BigLakeConfiguration.MetadataExportMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "METADATA_EXPORT_MODE_UNSPECIFIED": .metadataExportModeUnspecified
            case "ASYNC": .async
            case "MANUAL": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .metadataExportModeUnspecified: "METADATA_EXPORT_MODE_UNSPECIFIED"
        case .async: "ASYNC"
        case .manual: "MANUAL"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.BigLakeConfiguration.TableFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TABLE_FORMAT_UNSPECIFIED": .tableFormatUnspecified
            case "ICEBERG": .iceberg
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tableFormatUnspecified: "TABLE_FORMAT_UNSPECIFIED"
        case .iceberg: "ICEBERG"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.BigLakeConfiguration {
    public enum FileFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fileFormatUnspecified
        case parquet
        case other(String)
    }
}

extension Google.Bigquery.BigLakeConfiguration {
    public enum MetadataExportMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metadataExportModeUnspecified
        case async
        case manual
        case other(String)
    }
}

extension Google.Bigquery.BigLakeConfiguration {
    public enum TableFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tableFormatUnspecified
        case iceberg
        case other(String)
    }
}
