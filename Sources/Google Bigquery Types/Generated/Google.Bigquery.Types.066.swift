import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedDatasetSource: Hashable, Sendable, JSON.Coded {
        @Named("sourceDataset")
        public var sourceDataset: Google.Bigquery.DatasetReference?

        public init(sourceDataset: Google.Bigquery.DatasetReference? = nil) {
            self.sourceDataset = sourceDataset
        }
    }
}
