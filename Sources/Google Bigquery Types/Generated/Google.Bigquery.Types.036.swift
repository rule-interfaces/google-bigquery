import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableDataInsertAllResponse: Hashable, Sendable, JSON.Coded {
        @Named("insertErrors")
        public var insertErrors: [Google.Bigquery.TableDataInsertAllResponse.InsertErrors]?
        public var kind: String?

        public init(insertErrors: [Google.Bigquery.TableDataInsertAllResponse.InsertErrors]? = nil, kind: String? = nil) {
            self.insertErrors = insertErrors
            self.kind = kind
        }
    }
}

extension Google.Bigquery.TableDataInsertAllResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsertErrors: Hashable, Sendable, JSON.Coded {
        public var errors: [Google.Bigquery.ErrorProto]?
        public var index: UInt32?

        public init(errors: [Google.Bigquery.ErrorProto]? = nil, index: UInt32? = nil) {
            self.errors = errors
            self.index = index
        }
    }
}
