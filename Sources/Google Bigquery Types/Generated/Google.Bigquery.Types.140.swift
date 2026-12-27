import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaterializedViewStatistics: Hashable, Sendable, JSON.Coded {
        @Named("materializedView")
        public var materializedView: [Google.Bigquery.MaterializedView]?

        public init(materializedView: [Google.Bigquery.MaterializedView]? = nil) {
            self.materializedView = materializedView
        }
    }
}
