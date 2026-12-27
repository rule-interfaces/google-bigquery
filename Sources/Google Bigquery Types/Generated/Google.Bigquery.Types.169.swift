import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArimaResult: Hashable, Sendable, JSON.Coded {
        @Named("arimaModelInfo")
        public var arimaModelInfo: [Google.Bigquery.ArimaModelInfo]?
        @Named("seasonalPeriods")
        public var seasonalPeriods: [Google.Bigquery.ArimaResult.SeasonalPeriods]?

        public init(arimaModelInfo: [Google.Bigquery.ArimaModelInfo]? = nil, seasonalPeriods: [Google.Bigquery.ArimaResult.SeasonalPeriods]? = nil) {
            self.arimaModelInfo = arimaModelInfo
            self.seasonalPeriods = seasonalPeriods
        }
    }
}

extension Google.Bigquery.ArimaResult.SeasonalPeriods {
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

extension Google.Bigquery.ArimaResult {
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
