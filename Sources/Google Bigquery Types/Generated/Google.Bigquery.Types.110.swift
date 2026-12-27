public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsvOptions: Hashable, Sendable, JSON.Coded {
        @Named("allowJaggedRows")
        public var allowJaggedRows: Bool?
        @Named("allowQuotedNewlines")
        public var allowQuotedNewlines: Bool?
        public var encoding: String?
        @Named("fieldDelimiter")
        public var fieldDelimiter: String?
        @Named("nullMarker")
        public var nullMarker: String?
        @Named("nullMarkers")
        public var nullMarkers: [String]?
        @Named("preserveAsciiControlCharacters")
        public var preserveAsciiControlCharacters: Bool?
        public var quote: String?
        @Named("skipLeadingRows")
        public var skipLeadingRows: Coder::Coder.Text<Int64>?
        @Named("sourceColumnMatch")
        public var sourceColumnMatch: String?

        public init(
            allowJaggedRows: Bool? = nil,
            allowQuotedNewlines: Bool? = nil,
            encoding: String? = nil,
            fieldDelimiter: String? = nil,
            nullMarker: String? = nil,
            nullMarkers: [String]? = nil,
            preserveAsciiControlCharacters: Bool? = nil,
            quote: String? = nil,
            skipLeadingRows: Coder::Coder.Text<Int64>? = nil,
            sourceColumnMatch: String? = nil
        ) {
            self.allowJaggedRows = allowJaggedRows
            self.allowQuotedNewlines = allowQuotedNewlines
            self.encoding = encoding
            self.fieldDelimiter = fieldDelimiter
            self.nullMarker = nullMarker
            self.nullMarkers = nullMarkers
            self.preserveAsciiControlCharacters = preserveAsciiControlCharacters
            self.quote = quote
            self.skipLeadingRows = skipLeadingRows
            self.sourceColumnMatch = sourceColumnMatch
        }
    }
}
