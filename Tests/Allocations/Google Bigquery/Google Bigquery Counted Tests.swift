#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_Bigquery
    import HTTP
    import HTTP_Router
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `The box of a type that contains itself`() {
            Self.record("Google.Bigquery.Indirect.init(_:)", expected: 1) {
                Benchmark.consume(Google.Bigquery.Indirect(Google.Bigquery.TableCell()))
            }
        }

        @Test
        func `Failures and the refusal coder`() {
            let refusal = Google.Bigquery.Failure.Refusal()
            let refused = HTTP.Router.Response(status: .notFound, headers: [], content: nil)
            Self.record("Google.Bigquery.Failure.unreachable(_:)", expected: 0) {
                Benchmark.consume(Google.Bigquery.Failure.unreachable(Google.Bigquery.Failure.unreadable))
            }
            Self.record("Google.Bigquery.Failure.unreadable(_:)", expected: 0) {
                Benchmark.consume(Google.Bigquery.Failure.unreadable(HTTP.Router.Error.mismatch))
            }
            Self.record("Google.Bigquery.Failure.Refusal.parse(_:)", expected: 0) {
                var response = refused
                do throws(HTTP.Router.Error) {
                    Benchmark.consume(try refusal.parse(&response))
                } catch {}
            }
            Self.record("Google.Bigquery.Failure.Refusal.serialize(_:into:)", expected: 0) {
                var response = refused
                do throws(HTTP.Router.Error) {
                    try refusal.serialize(.refused(.notFound, nil), into: &response)
                } catch {}
                Benchmark.consume(response)
            }
        }
    }
#endif
