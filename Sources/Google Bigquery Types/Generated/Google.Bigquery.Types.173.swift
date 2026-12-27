public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableCell: Hashable, Sendable, JSON.Coded {
        public var v: JSON?

        public init(v: JSON? = nil) {
            self.v = v
        }
    }
}
