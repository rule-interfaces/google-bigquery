public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModalityTokenCount: Hashable, Sendable, JSON.Coded {
        public var modality: Google.Bigquery.ModalityTokenCount.Modality?
        @Named("tokenCount")
        public var tokenCount: Coder::Coder.Text<Int64>?

        public init(modality: Google.Bigquery.ModalityTokenCount.Modality? = nil, tokenCount: Coder::Coder.Text<Int64>? = nil) {
            self.modality = modality
            self.tokenCount = tokenCount
        }
    }
}

extension Google.Bigquery.ModalityTokenCount.Modality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MODALITY_UNSPECIFIED": .modalityUnspecified
            case "TEXT": .text
            case "IMAGE": .image
            case "VIDEO": .video
            case "AUDIO": .audio
            case "DOCUMENT": .document
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .modalityUnspecified: "MODALITY_UNSPECIFIED"
        case .text: "TEXT"
        case .image: "IMAGE"
        case .video: "VIDEO"
        case .audio: "AUDIO"
        case .document: "DOCUMENT"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.ModalityTokenCount {
    public enum Modality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case modalityUnspecified
        case text
        case image
        case video
        case audio
        case document
        case other(String)
    }
}
