public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncrementalResultStats: Hashable, Sendable, JSON.Coded {
        @Named("disabledReason")
        public var disabledReason: Google.Bigquery.IncrementalResultStats.DisabledReason?
        @Named("disabledReasonDetails")
        public var disabledReasonDetails: String?
        @Named("firstIncrementalRowTime")
        public var firstIncrementalRowTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("incrementalRowCount")
        public var incrementalRowCount: Coder::Coder.Text<Int64>?
        @Named("lastIncrementalRowTime")
        public var lastIncrementalRowTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("resultSetLastModifyTime")
        public var resultSetLastModifyTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("resultSetLastReplaceTime")
        public var resultSetLastReplaceTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            disabledReason: Google.Bigquery.IncrementalResultStats.DisabledReason? = nil,
            disabledReasonDetails: String? = nil,
            firstIncrementalRowTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            incrementalRowCount: Coder::Coder.Text<Int64>? = nil,
            lastIncrementalRowTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            resultSetLastModifyTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            resultSetLastReplaceTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.disabledReason = disabledReason
            self.disabledReasonDetails = disabledReasonDetails
            self.firstIncrementalRowTime = firstIncrementalRowTime
            self.incrementalRowCount = incrementalRowCount
            self.lastIncrementalRowTime = lastIncrementalRowTime
            self.resultSetLastModifyTime = resultSetLastModifyTime
            self.resultSetLastReplaceTime = resultSetLastReplaceTime
        }
    }
}

extension Google.Bigquery.IncrementalResultStats.DisabledReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLED_REASON_UNSPECIFIED": .disabledReasonUnspecified
            case "OTHER": .other
            case "UNSUPPORTED_OPERATOR": .unsupportedOperator
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabledReasonUnspecified: "DISABLED_REASON_UNSPECIFIED"
        case .other: "OTHER"
        case .unsupportedOperator: "UNSUPPORTED_OPERATOR"
        case .otherValue(let value): value
        }
    }
}

extension Google.Bigquery.IncrementalResultStats {
    public enum DisabledReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabledReasonUnspecified
        case other
        case unsupportedOperator
        case otherValue(String)
    }
}
