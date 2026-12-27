import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedDatasetMetadata: Hashable, Sendable, JSON.Coded {
        @Named("linkState")
        public var linkState: Google.Bigquery.LinkedDatasetMetadata.LinkState?

        public init(linkState: Google.Bigquery.LinkedDatasetMetadata.LinkState? = nil) {
            self.linkState = linkState
        }
    }
}

extension Google.Bigquery.LinkedDatasetMetadata.LinkState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LINK_STATE_UNSPECIFIED": .linkStateUnspecified
            case "LINKED": .linked
            case "UNLINKED": .unlinked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .linkStateUnspecified: "LINK_STATE_UNSPECIFIED"
        case .linked: "LINKED"
        case .unlinked: "UNLINKED"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.LinkedDatasetMetadata {
    public enum LinkState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case linkStateUnspecified
        case linked
        case unlinked
        case other(String)
    }
}
