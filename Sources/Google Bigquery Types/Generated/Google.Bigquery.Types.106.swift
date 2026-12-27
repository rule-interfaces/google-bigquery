public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableRow: Hashable, Sendable, JSON.Coded {
        public var f: [Google.Bigquery.TableCell]?

        public init(f: [Google.Bigquery.TableCell]? = nil) {
            self.f = f
        }
    }
}
