import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableConstraints: Hashable, Sendable, JSON.Coded {
        @Named("foreignKeys")
        public var foreignKeys: [Google.Bigquery.TableConstraints.ForeignKeys]?
        @Named("primaryKey")
        public var primaryKey: Google.Bigquery.TableConstraints.PrimaryKey?

        public init(foreignKeys: [Google.Bigquery.TableConstraints.ForeignKeys]? = nil, primaryKey: Google.Bigquery.TableConstraints.PrimaryKey? = nil) {
            self.foreignKeys = foreignKeys
            self.primaryKey = primaryKey
        }
    }
}

extension Google.Bigquery.TableConstraints.ForeignKeys {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ColumnReferences: Hashable, Sendable, JSON.Coded {
        @Named("referencedColumn")
        public var referencedColumn: String?
        @Named("referencingColumn")
        public var referencingColumn: String?

        public init(referencedColumn: String? = nil, referencingColumn: String? = nil) {
            self.referencedColumn = referencedColumn
            self.referencingColumn = referencingColumn
        }
    }
}

extension Google.Bigquery.TableConstraints.ForeignKeys {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReferencedTable: Hashable, Sendable, JSON.Coded {
        @Named("datasetId")
        public var datasetId: String?
        @Named("projectId")
        public var projectId: String?
        @Named("tableId")
        public var tableId: String?

        public init(datasetId: String? = nil, projectId: String? = nil, tableId: String? = nil) {
            self.datasetId = datasetId
            self.projectId = projectId
            self.tableId = tableId
        }
    }
}

extension Google.Bigquery.TableConstraints {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForeignKeys: Hashable, Sendable, JSON.Coded {
        @Named("columnReferences")
        public var columnReferences: [Google.Bigquery.TableConstraints.ForeignKeys.ColumnReferences]?
        public var name: String?
        @Named("referencedTable")
        public var referencedTable: Google.Bigquery.TableConstraints.ForeignKeys.ReferencedTable?

        public init(
            columnReferences: [Google.Bigquery.TableConstraints.ForeignKeys.ColumnReferences]? = nil,
            name: String? = nil,
            referencedTable: Google.Bigquery.TableConstraints.ForeignKeys.ReferencedTable? = nil
        ) {
            self.columnReferences = columnReferences
            self.name = name
            self.referencedTable = referencedTable
        }
    }
}

extension Google.Bigquery.TableConstraints {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrimaryKey: Hashable, Sendable, JSON.Coded {
        public var columns: [String]?

        public init(columns: [String]? = nil) {
            self.columns = columns
        }
    }
}
