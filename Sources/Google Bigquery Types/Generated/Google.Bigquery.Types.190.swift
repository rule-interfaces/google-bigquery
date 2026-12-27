import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArimaModelInfo: Hashable, Sendable, JSON.Coded {
        @Named("arimaCoefficients")
        public var arimaCoefficients: Google.Bigquery.ArimaCoefficients?
        @Named("arimaFittingMetrics")
        public var arimaFittingMetrics: Google.Bigquery.ArimaFittingMetrics?
        @Named("hasDrift")
        public var hasDrift: Bool?
        @Named("hasHolidayEffect")
        public var hasHolidayEffect: Bool?
        @Named("hasSpikesAndDips")
        public var hasSpikesAndDips: Bool?
        @Named("hasStepChanges")
        public var hasStepChanges: Bool?
        @Named("nonSeasonalOrder")
        public var nonSeasonalOrder: Google.Bigquery.ArimaOrder?
        @Named("seasonalPeriods")
        public var seasonalPeriods: [Google.Bigquery.ArimaModelInfo.SeasonalPeriods]?
        @Named("timeSeriesId")
        public var timeSeriesId: String?
        @Named("timeSeriesIds")
        public var timeSeriesIds: [String]?

        public init(
            arimaCoefficients: Google.Bigquery.ArimaCoefficients? = nil,
            arimaFittingMetrics: Google.Bigquery.ArimaFittingMetrics? = nil,
            hasDrift: Bool? = nil,
            hasHolidayEffect: Bool? = nil,
            hasSpikesAndDips: Bool? = nil,
            hasStepChanges: Bool? = nil,
            nonSeasonalOrder: Google.Bigquery.ArimaOrder? = nil,
            seasonalPeriods: [Google.Bigquery.ArimaModelInfo.SeasonalPeriods]? = nil,
            timeSeriesId: String? = nil,
            timeSeriesIds: [String]? = nil
        ) {
            self.arimaCoefficients = arimaCoefficients
            self.arimaFittingMetrics = arimaFittingMetrics
            self.hasDrift = hasDrift
            self.hasHolidayEffect = hasHolidayEffect
            self.hasSpikesAndDips = hasSpikesAndDips
            self.hasStepChanges = hasStepChanges
            self.nonSeasonalOrder = nonSeasonalOrder
            self.seasonalPeriods = seasonalPeriods
            self.timeSeriesId = timeSeriesId
            self.timeSeriesIds = timeSeriesIds
        }
    }
}

extension Google.Bigquery.ArimaModelInfo.SeasonalPeriods {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SEASONAL_PERIOD_TYPE_UNSPECIFIED": .seasonalPeriodTypeUnspecified
            case "NO_SEASONALITY": .noSeasonality
            case "DAILY": .daily
            case "WEEKLY": .weekly
            case "MONTHLY": .monthly
            case "QUARTERLY": .quarterly
            case "YEARLY": .yearly
            case "HOURLY": .hourly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .seasonalPeriodTypeUnspecified: "SEASONAL_PERIOD_TYPE_UNSPECIFIED"
        case .noSeasonality: "NO_SEASONALITY"
        case .daily: "DAILY"
        case .weekly: "WEEKLY"
        case .monthly: "MONTHLY"
        case .quarterly: "QUARTERLY"
        case .yearly: "YEARLY"
        case .hourly: "HOURLY"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.ArimaModelInfo {
    public enum SeasonalPeriods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case seasonalPeriodTypeUnspecified
        case noSeasonality
        case daily
        case weekly
        case monthly
        case quarterly
        case yearly
        case hourly
        case other(String)
    }
}
