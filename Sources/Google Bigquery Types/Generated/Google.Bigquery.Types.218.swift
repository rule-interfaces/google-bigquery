import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureValue: Hashable, Sendable, JSON.Coded {
        @Named("categoricalValue")
        public var categoricalValue: Google.Bigquery.CategoricalValue?
        @Named("featureColumn")
        public var featureColumn: String?
        @Named("numericalValue")
        public var numericalValue: Google.ProtocolBuffers.Floating?

        public init(categoricalValue: Google.Bigquery.CategoricalValue? = nil, featureColumn: String? = nil, numericalValue: Google.ProtocolBuffers.Floating? = nil) {
            self.categoricalValue = categoricalValue
            self.featureColumn = featureColumn
            self.numericalValue = numericalValue
        }
    }
}
