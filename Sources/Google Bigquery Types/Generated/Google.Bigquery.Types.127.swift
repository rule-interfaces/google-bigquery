public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DmlStatistics: Hashable, Sendable, JSON.Coded {
        @Named("deletedRowCount")
        public var deletedRowCount: Coder::Coder.Text<Int64>?
        @Named("dmlMode")
        public var dmlMode: Google.Bigquery.DmlStatistics.DmlMode?
        @Named("fineGrainedDmlUnusedReason")
        public var fineGrainedDmlUnusedReason: Google.Bigquery.DmlStatistics.FineGrainedDmlUnusedReason?
        @Named("insertedRowCount")
        public var insertedRowCount: Coder::Coder.Text<Int64>?
        @Named("updatedRowCount")
        public var updatedRowCount: Coder::Coder.Text<Int64>?

        public init(
            deletedRowCount: Coder::Coder.Text<Int64>? = nil,
            dmlMode: Google.Bigquery.DmlStatistics.DmlMode? = nil,
            fineGrainedDmlUnusedReason: Google.Bigquery.DmlStatistics.FineGrainedDmlUnusedReason? = nil,
            insertedRowCount: Coder::Coder.Text<Int64>? = nil,
            updatedRowCount: Coder::Coder.Text<Int64>? = nil
        ) {
            self.deletedRowCount = deletedRowCount
            self.dmlMode = dmlMode
            self.fineGrainedDmlUnusedReason = fineGrainedDmlUnusedReason
            self.insertedRowCount = insertedRowCount
            self.updatedRowCount = updatedRowCount
        }
    }
}

extension Google.Bigquery.DmlStatistics.DmlMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DML_MODE_UNSPECIFIED": .dmlModeUnspecified
            case "COARSE_GRAINED_DML": .coarseGrainedDml
            case "FINE_GRAINED_DML": .fineGrainedDml
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dmlModeUnspecified: "DML_MODE_UNSPECIFIED"
        case .coarseGrainedDml: "COARSE_GRAINED_DML"
        case .fineGrainedDml: "FINE_GRAINED_DML"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.DmlStatistics.FineGrainedDmlUnusedReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FINE_GRAINED_DML_UNUSED_REASON_UNSPECIFIED": .fineGrainedDmlUnusedReasonUnspecified
            case "MAX_PARTITION_SIZE_EXCEEDED": .maxPartitionSizeExceeded
            case "TABLE_NOT_ENROLLED": .tableNotEnrolled
            case "DML_IN_MULTI_STATEMENT_TRANSACTION": .dmlInMultiStatementTransaction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fineGrainedDmlUnusedReasonUnspecified: "FINE_GRAINED_DML_UNUSED_REASON_UNSPECIFIED"
        case .maxPartitionSizeExceeded: "MAX_PARTITION_SIZE_EXCEEDED"
        case .tableNotEnrolled: "TABLE_NOT_ENROLLED"
        case .dmlInMultiStatementTransaction: "DML_IN_MULTI_STATEMENT_TRANSACTION"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.DmlStatistics {
    public enum DmlMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dmlModeUnspecified
        case coarseGrainedDml
        case fineGrainedDml
        case other(String)
    }
}

extension Google.Bigquery.DmlStatistics {
    public enum FineGrainedDmlUnusedReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fineGrainedDmlUnusedReasonUnspecified
        case maxPartitionSizeExceeded
        case tableNotEnrolled
        case dmlInMultiStatementTransaction
        case other(String)
    }
}
