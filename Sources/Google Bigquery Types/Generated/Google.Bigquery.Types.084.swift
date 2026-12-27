import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalExplanation: Hashable, Sendable, JSON.Coded {
        @Named("classLabel")
        public var classLabel: String?
        public var explanations: [Google.Bigquery.Explanation]?

        public init(classLabel: String? = nil, explanations: [Google.Bigquery.Explanation]? = nil) {
            self.classLabel = classLabel
            self.explanations = explanations
        }
    }
}
