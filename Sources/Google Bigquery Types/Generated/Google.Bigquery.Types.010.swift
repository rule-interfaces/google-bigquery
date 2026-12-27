import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EncryptionConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("kmsKeyName")
        public var kmsKeyName: String?

        public init(kmsKeyName: String? = nil) {
            self.kmsKeyName = kmsKeyName
        }
    }
}

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardSqlField: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var type: Google.Bigquery.StandardSqlDataType?

        public init(name: String? = nil, type: Google.Bigquery.StandardSqlDataType? = nil) {
            self.name = name
            self.type = type
        }
    }
}
