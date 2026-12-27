import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BiEngineStatistics: Hashable, Sendable, JSON.Coded {
        @Named("accelerationMode")
        public var accelerationMode: Google.Bigquery.BiEngineStatistics.AccelerationMode?
        @Named("biEngineMode")
        public var biEngineMode: Google.Bigquery.BiEngineStatistics.BiEngineMode?
        @Named("biEngineReasons")
        public var biEngineReasons: [Google.Bigquery.BiEngineReason]?

        public init(
            accelerationMode: Google.Bigquery.BiEngineStatistics.AccelerationMode? = nil,
            biEngineMode: Google.Bigquery.BiEngineStatistics.BiEngineMode? = nil,
            biEngineReasons: [Google.Bigquery.BiEngineReason]? = nil
        ) {
            self.accelerationMode = accelerationMode
            self.biEngineMode = biEngineMode
            self.biEngineReasons = biEngineReasons
        }
    }
}

extension Google.Bigquery.BiEngineStatistics.AccelerationMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BI_ENGINE_ACCELERATION_MODE_UNSPECIFIED": .biEngineAccelerationModeUnspecified
            case "BI_ENGINE_DISABLED": .biEngineDisabled
            case "PARTIAL_INPUT": .partialInput
            case "FULL_INPUT": .fullInput
            case "FULL_QUERY": .fullQuery
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .biEngineAccelerationModeUnspecified: "BI_ENGINE_ACCELERATION_MODE_UNSPECIFIED"
        case .biEngineDisabled: "BI_ENGINE_DISABLED"
        case .partialInput: "PARTIAL_INPUT"
        case .fullInput: "FULL_INPUT"
        case .fullQuery: "FULL_QUERY"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.BiEngineStatistics.BiEngineMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCELERATION_MODE_UNSPECIFIED": .accelerationModeUnspecified
            case "DISABLED": .disabled
            case "PARTIAL": .partial
            case "FULL": .full
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accelerationModeUnspecified: "ACCELERATION_MODE_UNSPECIFIED"
        case .disabled: "DISABLED"
        case .partial: "PARTIAL"
        case .full: "FULL"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.BiEngineStatistics {
    public enum AccelerationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case biEngineAccelerationModeUnspecified
        case biEngineDisabled
        case partialInput
        case fullInput
        case fullQuery
        case other(String)
    }
}

extension Google.Bigquery.BiEngineStatistics {
    public enum BiEngineMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accelerationModeUnspecified
        case disabled
        case partial
        case full
        case other(String)
    }
}
