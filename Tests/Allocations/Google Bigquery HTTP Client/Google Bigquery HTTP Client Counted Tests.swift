#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_Bigquery
    import Google_Bigquery_HTTP_Client
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_6750
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Client with an access token`() throws {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let access = try IETF.RFC.`6750`.Bearer(token: "invented")
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://bigquery.googleapis.com")
            Self.record("Google.Bigquery.client(access:origin:over:)", expected: 14) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Google.Bigquery.client(access: access, origin: origin, over: network))
                } catch {}
            }
        }
    }
#endif
