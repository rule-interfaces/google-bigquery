public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BigQueryModelTraining: Hashable, Sendable, JSON.Coded {
        @Named("currentIteration")
        public var currentIteration: Int32?
        @Named("expectedTotalIterations")
        public var expectedTotalIterations: Coder::Coder.Text<Int64>?

        public init(currentIteration: Int32? = nil, expectedTotalIterations: Coder::Coder.Text<Int64>? = nil) {
            self.currentIteration = currentIteration
            self.expectedTotalIterations = expectedTotalIterations
        }
    }
}
