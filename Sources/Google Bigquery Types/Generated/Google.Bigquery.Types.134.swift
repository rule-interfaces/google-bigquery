import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArimaForecastingMetrics: Hashable, Sendable, JSON.Coded {
        @Named("arimaFittingMetrics")
        public var arimaFittingMetrics: [Google.Bigquery.ArimaFittingMetrics]?
        @Named("arimaSingleModelForecastingMetrics")
        public var arimaSingleModelForecastingMetrics: [Google.Bigquery.ArimaSingleModelForecastingMetrics]?
        @Named("hasDrift")
        public var hasDrift: [Bool]?
        @Named("nonSeasonalOrder")
        public var nonSeasonalOrder: [Google.Bigquery.ArimaOrder]?
        @Named("seasonalPeriods")
        public var seasonalPeriods: [Google.Bigquery.ArimaForecastingMetrics.SeasonalPeriods]?
        @Named("timeSeriesId")
        public var timeSeriesId: [String]?

        public init(
            arimaFittingMetrics: [Google.Bigquery.ArimaFittingMetrics]? = nil,
            arimaSingleModelForecastingMetrics: [Google.Bigquery.ArimaSingleModelForecastingMetrics]? = nil,
            hasDrift: [Bool]? = nil,
            nonSeasonalOrder: [Google.Bigquery.ArimaOrder]? = nil,
            seasonalPeriods: [Google.Bigquery.ArimaForecastingMetrics.SeasonalPeriods]? = nil,
            timeSeriesId: [String]? = nil
        ) {
            self.arimaFittingMetrics = arimaFittingMetrics
            self.arimaSingleModelForecastingMetrics = arimaSingleModelForecastingMetrics
            self.hasDrift = hasDrift
            self.nonSeasonalOrder = nonSeasonalOrder
            self.seasonalPeriods = seasonalPeriods
            self.timeSeriesId = timeSeriesId
        }
    }
}

extension Google.Bigquery.ArimaForecastingMetrics.SeasonalPeriods {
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

extension Google.Bigquery.ArimaForecastingMetrics {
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
