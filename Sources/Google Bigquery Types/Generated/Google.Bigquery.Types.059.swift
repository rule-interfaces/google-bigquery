public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replica: Hashable, Sendable, JSON.Coded {
        @Named("backfillCompletionTime")
        public var backfillCompletionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("creationTime")
        public var creationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("failoverReservationUri")
        public var failoverReservationUri: String?
        public var id: String?
        public var location: String?
        @Named("primaryAssignmentCompletionTime")
        public var primaryAssignmentCompletionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("primaryAssignmentTime")
        public var primaryAssignmentTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("replicaOptions")
        public var replicaOptions: Google.Bigquery.ReplicaOptions?
        @Named("replicaState")
        public var replicaState: Google.Bigquery.Replica.ReplicaState?

        public init(
            backfillCompletionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            creationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            failoverReservationUri: String? = nil,
            id: String? = nil,
            location: String? = nil,
            primaryAssignmentCompletionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            primaryAssignmentTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            replicaOptions: Google.Bigquery.ReplicaOptions? = nil,
            replicaState: Google.Bigquery.Replica.ReplicaState? = nil
        ) {
            self.backfillCompletionTime = backfillCompletionTime
            self.creationTime = creationTime
            self.failoverReservationUri = failoverReservationUri
            self.id = id
            self.location = location
            self.primaryAssignmentCompletionTime = primaryAssignmentCompletionTime
            self.primaryAssignmentTime = primaryAssignmentTime
            self.replicaOptions = replicaOptions
            self.replicaState = replicaState
        }
    }
}

extension Google.Bigquery.Replica.ReplicaState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REPLICA_STATE_UNSPECIFIED": .replicaStateUnspecified
            case "PRIMARY": .primary
            case "SECONDARY": .secondary
            case "ASSIGNED_PRIMARY": .assignedPrimary
            case "PREVIOUSLY_ASSIGNED_PRIMARY": .previouslyAssignedPrimary
            case "BACKFILLING": .backfilling
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .replicaStateUnspecified: "REPLICA_STATE_UNSPECIFIED"
        case .primary: "PRIMARY"
        case .secondary: "SECONDARY"
        case .assignedPrimary: "ASSIGNED_PRIMARY"
        case .previouslyAssignedPrimary: "PREVIOUSLY_ASSIGNED_PRIMARY"
        case .backfilling: "BACKFILLING"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.Replica {
    public enum ReplicaState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case replicaStateUnspecified
        case primary
        case secondary
        case assignedPrimary
        case previouslyAssignedPrimary
        case backfilling
        case other(String)
    }
}
