import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BigtableOptions: Hashable, Sendable, JSON.Coded {
        @Named("columnFamilies")
        public var columnFamilies: [Google.Bigquery.BigtableColumnFamily]?
        @Named("ignoreUnspecifiedColumnFamilies")
        public var ignoreUnspecifiedColumnFamilies: Bool?
        @Named("outputColumnFamiliesAsJson")
        public var outputColumnFamiliesAsJson: Bool?
        @Named("readRowkeyAsString")
        public var readRowkeyAsString: Bool?

        public init(
            columnFamilies: [Google.Bigquery.BigtableColumnFamily]? = nil,
            ignoreUnspecifiedColumnFamilies: Bool? = nil,
            outputColumnFamiliesAsJson: Bool? = nil,
            readRowkeyAsString: Bool? = nil
        ) {
            self.columnFamilies = columnFamilies
            self.ignoreUnspecifiedColumnFamilies = ignoreUnspecifiedColumnFamilies
            self.outputColumnFamiliesAsJson = outputColumnFamiliesAsJson
            self.readRowkeyAsString = readRowkeyAsString
        }
    }
}
