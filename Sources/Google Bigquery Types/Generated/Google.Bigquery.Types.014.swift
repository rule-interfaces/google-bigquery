public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoteModelInfo: Hashable, Sendable, JSON.Coded {
        public var connection: String?
        public var endpoint: String?
        @Named("maxBatchingRows")
        public var maxBatchingRows: Coder::Coder.Text<Int64>?
        @Named("remoteModelVersion")
        public var remoteModelVersion: String?
        @Named("remoteServiceType")
        public var remoteServiceType: Google.Bigquery.RemoteModelInfo.RemoteServiceType?
        @Named("speechRecognizer")
        public var speechRecognizer: String?

        public init(
            connection: String? = nil,
            endpoint: String? = nil,
            maxBatchingRows: Coder::Coder.Text<Int64>? = nil,
            remoteModelVersion: String? = nil,
            remoteServiceType: Google.Bigquery.RemoteModelInfo.RemoteServiceType? = nil,
            speechRecognizer: String? = nil
        ) {
            self.connection = connection
            self.endpoint = endpoint
            self.maxBatchingRows = maxBatchingRows
            self.remoteModelVersion = remoteModelVersion
            self.remoteServiceType = remoteServiceType
            self.speechRecognizer = speechRecognizer
        }
    }
}

extension Google.Bigquery.RemoteModelInfo.RemoteServiceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REMOTE_SERVICE_TYPE_UNSPECIFIED": .remoteServiceTypeUnspecified
            case "CLOUD_AI_TRANSLATE_V3": .cloudAiTranslateV3
            case "CLOUD_AI_VISION_V1": .cloudAiVisionV1
            case "CLOUD_AI_NATURAL_LANGUAGE_V1": .cloudAiNaturalLanguageV1
            case "CLOUD_AI_SPEECH_TO_TEXT_V2": .cloudAiSpeechToTextV2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .remoteServiceTypeUnspecified: "REMOTE_SERVICE_TYPE_UNSPECIFIED"
        case .cloudAiTranslateV3: "CLOUD_AI_TRANSLATE_V3"
        case .cloudAiVisionV1: "CLOUD_AI_VISION_V1"
        case .cloudAiNaturalLanguageV1: "CLOUD_AI_NATURAL_LANGUAGE_V1"
        case .cloudAiSpeechToTextV2: "CLOUD_AI_SPEECH_TO_TEXT_V2"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.RemoteModelInfo {
    public enum RemoteServiceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case remoteServiceTypeUnspecified
        case cloudAiTranslateV3
        case cloudAiVisionV1
        case cloudAiNaturalLanguageV1
        case cloudAiSpeechToTextV2
        case other(String)
    }
}
