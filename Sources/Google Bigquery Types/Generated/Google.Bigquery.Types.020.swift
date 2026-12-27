public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoutineBuildStatus: Hashable, Sendable, JSON.Coded {
        @Named("buildDuration")
        public var buildDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("buildState")
        public var buildState: Google.Bigquery.RoutineBuildStatus.BuildState?
        @Named("buildStateUpdateTime")
        public var buildStateUpdateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("errorResult")
        public var errorResult: Google.Bigquery.ErrorProto?
        @Named("imageSizeBytes")
        public var imageSizeBytes: Coder::Coder.Text<Int64>?
        @Named("installedPackages")
        public var installedPackages: [Google.Bigquery.InstalledPackage]?

        public init(
            buildDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            buildState: Google.Bigquery.RoutineBuildStatus.BuildState? = nil,
            buildStateUpdateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            errorResult: Google.Bigquery.ErrorProto? = nil,
            imageSizeBytes: Coder::Coder.Text<Int64>? = nil,
            installedPackages: [Google.Bigquery.InstalledPackage]? = nil
        ) {
            self.buildDuration = buildDuration
            self.buildState = buildState
            self.buildStateUpdateTime = buildStateUpdateTime
            self.errorResult = errorResult
            self.imageSizeBytes = imageSizeBytes
            self.installedPackages = installedPackages
        }
    }
}

extension Google.Bigquery.RoutineBuildStatus.BuildState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUILD_STATE_UNSPECIFIED": .buildStateUnspecified
            case "IN_PROGRESS": .inProgress
            case "SUCCEEDED": .succeeded
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buildStateUnspecified: "BUILD_STATE_UNSPECIFIED"
        case .inProgress: "IN_PROGRESS"
        case .succeeded: "SUCCEEDED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.RoutineBuildStatus {
    public enum BuildState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildStateUnspecified
        case inProgress
        case succeeded
        case failed
        case other(String)
    }
}
