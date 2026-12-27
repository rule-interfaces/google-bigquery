public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DoubleRange: Hashable, Sendable, JSON.Coded {
        public var max: Double?
        public var min: Double?

        public init(max: Double? = nil, min: Double? = nil) {
            self.max = max
            self.min = min
        }
    }
}
