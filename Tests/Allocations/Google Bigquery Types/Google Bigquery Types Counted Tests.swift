#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_Bigquery_Types
    import Testing

    extension Allocations {
        @Test
        func `The box of a type that contains itself`() {
            Self.record("Google.Bigquery.Indirect.init(_:)", expected: 1) {
                Benchmark.consume(Google.Bigquery.Indirect(Google.Bigquery.TableCell()))
            }
        }
    }
#endif
