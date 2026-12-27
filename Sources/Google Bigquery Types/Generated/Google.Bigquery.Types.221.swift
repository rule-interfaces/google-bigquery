import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CategoricalValue: Hashable, Sendable, JSON.Coded {
        @Named("categoryCounts")
        public var categoryCounts: [Google.Bigquery.CategoryCount]?

        public init(categoryCounts: [Google.Bigquery.CategoryCount]? = nil) {
            self.categoryCounts = categoryCounts
        }
    }
}
