import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RowLevelSecurityStatistics: Hashable, Sendable, JSON.Coded {
        @Named("rowLevelSecurityApplied")
        public var rowLevelSecurityApplied: Bool?

        public init(rowLevelSecurityApplied: Bool? = nil) {
            self.rowLevelSecurityApplied = rowLevelSecurityApplied
        }
    }
}
