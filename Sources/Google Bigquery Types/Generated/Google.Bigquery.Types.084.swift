public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobStatistics4: Hashable, Sendable, JSON.Coded {
        @Named("destinationUriFileCounts")
        public var destinationUriFileCounts: [Coder::Coder.Text<Int64>]?
        @Named("inputBytes")
        public var inputBytes: Coder::Coder.Text<Int64>?
        public var timeline: [Google.Bigquery.QueryTimelineSample]?

        public init(destinationUriFileCounts: [Coder::Coder.Text<Int64>]? = nil, inputBytes: Coder::Coder.Text<Int64>? = nil, timeline: [Google.Bigquery.QueryTimelineSample]? = nil) {
            self.destinationUriFileCounts = destinationUriFileCounts
            self.inputBytes = inputBytes
            self.timeline = timeline
        }
    }
}
