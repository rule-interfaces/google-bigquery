import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableSchema: Hashable, Sendable, JSON.Coded {
        public var fields: [Google.Bigquery.TableFieldSchema]?
        @Named("foreignTypeInfo")
        public var foreignTypeInfo: Google.Bigquery.ForeignTypeInfo?

        public init(fields: [Google.Bigquery.TableFieldSchema]? = nil, foreignTypeInfo: Google.Bigquery.ForeignTypeInfo? = nil) {
            self.fields = fields
            self.foreignTypeInfo = foreignTypeInfo
        }
    }
}
