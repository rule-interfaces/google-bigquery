public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointGenAiStats: Hashable, Sendable, JSON.Coded {
        @Named("cacheTokensDetails")
        public var cacheTokensDetails: [Google.Bigquery.ModalityTokenCount]?
        @Named("candidatesTokensDetails")
        public var candidatesTokensDetails: [Google.Bigquery.ModalityTokenCount]?
        public var endpoint: String?
        @Named("promptTokensDetails")
        public var promptTokensDetails: [Google.Bigquery.ModalityTokenCount]?
        @Named("thoughtsTokenCount")
        public var thoughtsTokenCount: Coder::Coder.Text<Int64>?
        @Named("trafficType")
        public var trafficType: Google.Bigquery.EndpointGenAiStats.TrafficType?

        public init(
            cacheTokensDetails: [Google.Bigquery.ModalityTokenCount]? = nil,
            candidatesTokensDetails: [Google.Bigquery.ModalityTokenCount]? = nil,
            endpoint: String? = nil,
            promptTokensDetails: [Google.Bigquery.ModalityTokenCount]? = nil,
            thoughtsTokenCount: Coder::Coder.Text<Int64>? = nil,
            trafficType: Google.Bigquery.EndpointGenAiStats.TrafficType? = nil
        ) {
            self.cacheTokensDetails = cacheTokensDetails
            self.candidatesTokensDetails = candidatesTokensDetails
            self.endpoint = endpoint
            self.promptTokensDetails = promptTokensDetails
            self.thoughtsTokenCount = thoughtsTokenCount
            self.trafficType = trafficType
        }
    }
}

extension Google.Bigquery.EndpointGenAiStats.TrafficType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TRAFFIC_TYPE_UNSPECIFIED": .trafficTypeUnspecified
            case "ON_DEMAND": .onDemand
            case "PROVISIONED_THROUGHPUT": .provisionedThroughput
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trafficTypeUnspecified: "TRAFFIC_TYPE_UNSPECIFIED"
        case .onDemand: "ON_DEMAND"
        case .provisionedThroughput: "PROVISIONED_THROUGHPUT"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.EndpointGenAiStats {
    public enum TrafficType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trafficTypeUnspecified
        case onDemand
        case provisionedThroughput
        case other(String)
    }
}
