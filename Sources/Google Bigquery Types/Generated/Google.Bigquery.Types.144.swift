public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectStorageStats: Hashable, Sendable, JSON.Coded {
        @Named("cacheBytesRead")
        public var cacheBytesRead: Coder::Coder.Text<Int64>?
        @Named("cloudProvider")
        public var cloudProvider: Google.Bigquery.ObjectStorageStats.CloudProvider?
        @Named("objectStorageBytesRead")
        public var objectStorageBytesRead: Coder::Coder.Text<Int64>?

        public init(cacheBytesRead: Coder::Coder.Text<Int64>? = nil, cloudProvider: Google.Bigquery.ObjectStorageStats.CloudProvider? = nil, objectStorageBytesRead: Coder::Coder.Text<Int64>? = nil) {
            self.cacheBytesRead = cacheBytesRead
            self.cloudProvider = cloudProvider
            self.objectStorageBytesRead = objectStorageBytesRead
        }
    }
}

extension Google.Bigquery.ObjectStorageStats.CloudProvider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CLOUD_PROVIDER_UNSPECIFIED": .cloudProviderUnspecified
            case "GCP": .gcp
            case "AWS": .aws
            case "AZURE": .azure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cloudProviderUnspecified: "CLOUD_PROVIDER_UNSPECIFIED"
        case .gcp: "GCP"
        case .aws: "AWS"
        case .azure: "AZURE"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.ObjectStorageStats {
    public enum CloudProvider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cloudProviderUnspecified
        case gcp
        case aws
        case azure
        case other(String)
    }
}
