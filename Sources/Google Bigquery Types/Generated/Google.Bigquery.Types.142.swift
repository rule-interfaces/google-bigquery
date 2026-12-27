import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Explanation: Hashable, Sendable, JSON.Coded {
        public var attribution: Double?
        @Named("featureName")
        public var featureName: String?

        public init(attribution: Double? = nil, featureName: String? = nil) {
            self.attribution = attribution
            self.featureName = featureName
        }
    }
}
