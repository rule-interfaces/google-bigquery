public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobStatistics: Hashable, Sendable, JSON.Coded {
        @Named("completionRatio")
        public var completionRatio: Google.ProtocolBuffers.Floating?
        public var copy: Google.Bigquery.JobStatistics5?
        @Named("creationTime")
        public var creationTime: Coder::Coder.Text<Int64>?
        @Named("dataMaskingStatistics")
        public var dataMaskingStatistics: Google.Bigquery.DataMaskingStatistics?
        public var edition: Google.Bigquery.JobStatistics.Edition?
        @Named("endTime")
        public var endTime: Coder::Coder.Text<Int64>?
        public var extract: Google.Bigquery.JobStatistics4?
        @Named("finalExecutionDurationMs")
        public var finalExecutionDurationMs: Coder::Coder.Text<Int64>?
        @Named("globalQueryRemoteRegions")
        public var globalQueryRemoteRegions: [String]?
        public var load: Google.Bigquery.JobStatistics3?
        @Named("numChildJobs")
        public var numChildJobs: Coder::Coder.Text<Int64>?
        @Named("parentGlobalQueryJob")
        public var parentGlobalQueryJob: Google.Bigquery.JobReference?
        @Named("parentJobId")
        public var parentJobId: String?
        public var query: Google.Bigquery.JobStatistics2?
        @Named("quotaDeferments")
        public var quotaDeferments: [String]?
        @Named("reservationGroupPath")
        public var reservationGroupPath: [String]?
        @Named("reservationUsage")
        public var reservationUsage: [Google.Bigquery.JobStatistics.ReservationUsage]?
        public var reservationId: String?
        @Named("rowLevelSecurityStatistics")
        public var rowLevelSecurityStatistics: Google.Bigquery.RowLevelSecurityStatistics?
        @Named("scriptStatistics")
        public var scriptStatistics: Google.Bigquery.ScriptStatistics?
        @Named("sessionInfo")
        public var sessionInfo: Google.Bigquery.SessionInfo?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<Int64>?
        @Named("totalBytesProcessed")
        public var totalBytesProcessed: Coder::Coder.Text<Int64>?
        @Named("totalSlotMs")
        public var totalSlotMs: Coder::Coder.Text<Int64>?
        @Named("transactionInfo")
        public var transactionInfo: Google.Bigquery.TransactionInfo?

        @inline(never)
        public init(
            completionRatio: Google.ProtocolBuffers.Floating? = nil,
            copy: Google.Bigquery.JobStatistics5? = nil,
            creationTime: Coder::Coder.Text<Int64>? = nil,
            dataMaskingStatistics: Google.Bigquery.DataMaskingStatistics? = nil,
            edition: Google.Bigquery.JobStatistics.Edition? = nil,
            endTime: Coder::Coder.Text<Int64>? = nil,
            extract: Google.Bigquery.JobStatistics4? = nil,
            finalExecutionDurationMs: Coder::Coder.Text<Int64>? = nil,
            globalQueryRemoteRegions: [String]? = nil,
            load: Google.Bigquery.JobStatistics3? = nil,
            numChildJobs: Coder::Coder.Text<Int64>? = nil,
            parentGlobalQueryJob: Google.Bigquery.JobReference? = nil,
            parentJobId: String? = nil,
            query: Google.Bigquery.JobStatistics2? = nil,
            quotaDeferments: [String]? = nil,
            reservationGroupPath: [String]? = nil,
            reservationUsage: [Google.Bigquery.JobStatistics.ReservationUsage]? = nil,
            reservationId: String? = nil,
            rowLevelSecurityStatistics: Google.Bigquery.RowLevelSecurityStatistics? = nil,
            scriptStatistics: Google.Bigquery.ScriptStatistics? = nil,
            sessionInfo: Google.Bigquery.SessionInfo? = nil,
            startTime: Coder::Coder.Text<Int64>? = nil,
            totalBytesProcessed: Coder::Coder.Text<Int64>? = nil,
            totalSlotMs: Coder::Coder.Text<Int64>? = nil,
            transactionInfo: Google.Bigquery.TransactionInfo? = nil
        ) {
            self.completionRatio = completionRatio
            self.copy = copy
            self.creationTime = creationTime
            self.dataMaskingStatistics = dataMaskingStatistics
            self.edition = edition
            self.endTime = endTime
            self.extract = extract
            self.finalExecutionDurationMs = finalExecutionDurationMs
            self.globalQueryRemoteRegions = globalQueryRemoteRegions
            self.load = load
            self.numChildJobs = numChildJobs
            self.parentGlobalQueryJob = parentGlobalQueryJob
            self.parentJobId = parentJobId
            self.query = query
            self.quotaDeferments = quotaDeferments
            self.reservationGroupPath = reservationGroupPath
            self.reservationUsage = reservationUsage
            self.reservationId = reservationId
            self.rowLevelSecurityStatistics = rowLevelSecurityStatistics
            self.scriptStatistics = scriptStatistics
            self.sessionInfo = sessionInfo
            self.startTime = startTime
            self.totalBytesProcessed = totalBytesProcessed
            self.totalSlotMs = totalSlotMs
            self.transactionInfo = transactionInfo
        }
    }
}

extension Google.Bigquery.JobStatistics.Edition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RESERVATION_EDITION_UNSPECIFIED": .reservationEditionUnspecified
            case "STANDARD": .standard
            case "ENTERPRISE": .enterprise
            case "ENTERPRISE_PLUS": .enterprisePlus
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .reservationEditionUnspecified: "RESERVATION_EDITION_UNSPECIFIED"
        case .standard: "STANDARD"
        case .enterprise: "ENTERPRISE"
        case .enterprisePlus: "ENTERPRISE_PLUS"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.JobStatistics {
    public enum Edition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reservationEditionUnspecified
        case standard
        case enterprise
        case enterprisePlus
        case other(String)
    }
}

extension Google.Bigquery.JobStatistics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReservationUsage: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("slotMs")
        public var slotMs: Coder::Coder.Text<Int64>?

        public init(name: String? = nil, slotMs: Coder::Coder.Text<Int64>? = nil) {
            self.name = name
            self.slotMs = slotMs
        }
    }
}
