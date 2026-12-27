import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataSplitResult: Hashable, Sendable, JSON.Coded {
        @Named("evaluationTable")
        public var evaluationTable: Google.Bigquery.TableReference?
        @Named("testTable")
        public var testTable: Google.Bigquery.TableReference?
        @Named("trainingTable")
        public var trainingTable: Google.Bigquery.TableReference?

        public init(evaluationTable: Google.Bigquery.TableReference? = nil, testTable: Google.Bigquery.TableReference? = nil, trainingTable: Google.Bigquery.TableReference? = nil) {
            self.evaluationTable = evaluationTable
            self.testTable = testTable
            self.trainingTable = trainingTable
        }
    }
}
