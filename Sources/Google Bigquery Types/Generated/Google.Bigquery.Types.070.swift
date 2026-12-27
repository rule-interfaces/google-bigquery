import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArrowSerializationOptions: Hashable, Sendable, JSON.Coded {
        @Named("bufferCompression")
        public var bufferCompression: Google.Bigquery.ArrowSerializationOptions.BufferCompression?
        @Named("picosTimestampPrecision")
        public var picosTimestampPrecision: Google.Bigquery.ArrowSerializationOptions.PicosTimestampPrecision?

        public init(
            bufferCompression: Google.Bigquery.ArrowSerializationOptions.BufferCompression? = nil,
            picosTimestampPrecision: Google.Bigquery.ArrowSerializationOptions.PicosTimestampPrecision? = nil
        ) {
            self.bufferCompression = bufferCompression
            self.picosTimestampPrecision = picosTimestampPrecision
        }
    }
}

extension Google.Bigquery.ArrowSerializationOptions.BufferCompression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPRESSION_UNSPECIFIED": .compressionUnspecified
            case "LZ4_FRAME": .lz4Frame
            case "ZSTD": .zstd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .compressionUnspecified: "COMPRESSION_UNSPECIFIED"
        case .lz4Frame: "LZ4_FRAME"
        case .zstd: "ZSTD"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.ArrowSerializationOptions.PicosTimestampPrecision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PICOS_TIMESTAMP_PRECISION_UNSPECIFIED": .picosTimestampPrecisionUnspecified
            case "TIMESTAMP_PRECISION_MICROS": .timestampPrecisionMicros
            case "TIMESTAMP_PRECISION_NANOS": .timestampPrecisionNanos
            case "TIMESTAMP_PRECISION_PICOS": .timestampPrecisionPicos
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .picosTimestampPrecisionUnspecified: "PICOS_TIMESTAMP_PRECISION_UNSPECIFIED"
        case .timestampPrecisionMicros: "TIMESTAMP_PRECISION_MICROS"
        case .timestampPrecisionNanos: "TIMESTAMP_PRECISION_NANOS"
        case .timestampPrecisionPicos: "TIMESTAMP_PRECISION_PICOS"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.ArrowSerializationOptions {
    public enum BufferCompression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case compressionUnspecified
        case lz4Frame
        case zstd
        case other(String)
    }
}

extension Google.Bigquery.ArrowSerializationOptions {
    public enum PicosTimestampPrecision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case picosTimestampPrecisionUnspecified
        case timestampPrecisionMicros
        case timestampPrecisionNanos
        case timestampPrecisionPicos
        case other(String)
    }
}
