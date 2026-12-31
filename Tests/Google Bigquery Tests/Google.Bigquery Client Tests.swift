#if HTTPClient
    import Byte
    import Google_Bigquery
    import Google_Bigquery_HTTP_Client
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_6750
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Google.Bigquery Client Tests` {}

    extension `Google.Bigquery Client Tests` {
        static func client(
            origin: String?,
            answering body: String,
            asked: @escaping @Sendable (HTTP.Router.Request) -> Void
        ) throws -> HTTP.Client {
            let network = HTTP.Client.answered { request in
                asked(request)
                return HTTP.Router.Response(status: .ok, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            }
            let access = try IETF.RFC.`6750`.Bearer(token: "invented")
            guard let origin else { return try Google.Bigquery.client(access: access, over: network) }
            return try Google.Bigquery.client(access: access, origin: IETF.RFC.`3986`.URI(origin), over: network)
        }

        @Test(
            arguments: [
                (origin: nil, address: "https://bigquery.googleapis.com"),
                (origin: "https://bigquery.europe-west3.rep.googleapis.com", address: "https://bigquery.europe-west3.rep.googleapis.com"),
            ] as [(origin: String?, address: String)]
        )
        func `a query is one request with its method, address, token and body`(origin: String?, address: String) async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let client = try Self.client(origin: origin, answering: #"{"jobComplete":true}"#) { request in
                asked.withLock { $0.append(request) }
            }

            let reply = try await Google.Bigquery.Path(Google.Bigquery.API(over: client)).project("p").queries
                .create(query: "SELECT 1", useLegacySql: false)

            #expect(reply.jobComplete == true)
            let request = try #require(asked.withLock { $0.first })
            #expect(asked.withLock { $0.count } == 1)
            #expect(request.method == .post)
            #expect(request.target.reference == address + "/bigquery/v2/projects/p/queries")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer invented"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(
                String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == #"{"query":"SELECT 1","useLegacySql":false}"#
            )
        }

        @Test
        func `a load job is uploaded as a session for its settings and a send of its data`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let session = "https://bigquery.googleapis.com/upload/bigquery/v2/projects/p/jobs?uploadType=resumable&upload_id=1"
            let network = HTTP.Client.answered { request in
                let count = asked.withLock {
                    $0.append(request)
                    return $0.count
                }
                if count == 1 {
                    return HTTP.Router.Response(status: .ok, headers: [.init(name: .location, value: .init(unchecked: session))], content: [])
                }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"id":"p:US.job_1"}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try Google.Bigquery.client(access: IETF.RFC.`6750`.Bearer(token: "invented"), over: network)
            let bigquery = Google.Bigquery.Path(Google.Bigquery.API(over: client))
            let data = [Byte](utf8: "a,1\nb,2\n")

            let started = try await bigquery.project("p").jobs.resumable.createReply(
                configuration: .init(load: .init(destinationTable: .init(datasetId: "d", projectId: "p", tableId: "t"), sourceFormat: "CSV")),
                xUploadContentType: "application/octet-stream",
                xUploadContentLength: Int64(data.count)
            )
            let location = started.headers.location
            let finished = try await bigquery.projects.resumable.jobs.send(
                url: IETF.RFC.`3986`.URI(location),
                .init(contentRange: "bytes 0-7/8"),
                .init(data)
            )

            guard case .ok(let job) = finished else {
                Issue.record("the upload did not finish with the job")
                return
            }
            #expect(job.id == "p:US.job_1")
            let requests = asked.withLock { $0 }
            #expect(requests.map(\.method) == [.post, .put])
            #expect(
                requests.first?.target.reference == "https://bigquery.googleapis.com/resumable/upload/bigquery/v2/projects/p/jobs?uploadType=resumable"
            )
            #expect(requests.first?.headers[.authorization].map(\.text) == ["Bearer invented"])
            let settings = String(decoding: (requests.first?.content ?? []).map(\.bitPattern), as: UTF8.self)
            #expect(settings.contains(#""destinationTable":{"datasetId":"d","projectId":"p","tableId":"t"}"#))
            #expect(requests.last?.target.reference == session)
            #expect(requests.last?.headers[.contentType].map(\.text) == ["application/octet-stream"])
            #expect(requests.last?.content == data)
        }

        @Test
        func `a load job is one request with its configuration and its data`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let client = try Self.client(origin: nil, answering: #"{"id":"p:US.job_1"}"#) { request in
                asked.withLock { $0.append(request) }
            }
            let bigquery = Google.Bigquery.Path(Google.Bigquery.API(over: client))
            let data = [Byte](utf8: "a,1\nb,2\n")

            let job = try await bigquery.project("p").jobs.upload.multipart(
                .init(),
                .init(
                    root: .init(configuration: .init(load: .init(destinationTable: .init(datasetId: "d", projectId: "p", tableId: "t"), sourceFormat: "CSV"))),
                    media: .init(content: data)
                )
            )

            #expect(job.id == "p:US.job_1")
            let request = try #require(asked.withLock { $0.first })
            #expect(asked.withLock { $0.count } == 1)
            #expect(request.method == .post)
            #expect(request.target.reference == "https://bigquery.googleapis.com/upload/bigquery/v2/projects/p/jobs?uploadType=multipart")
            #expect(request.headers[.contentType].map(\.text) == ["multipart/related; boundary=related-boundary"])
            #expect(
                String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == "--related-boundary\r\nContent-Type: application/json\r\n\r\n"
                    + #"{"configuration":{"load":{"destinationTable":{"datasetId":"d","projectId":"p","tableId":"t"},"sourceFormat":"CSV"}}}"#
                    + "\r\n--related-boundary\r\nContent-Type: application/octet-stream\r\n\r\na,1\nb,2\n\r\n--related-boundary--\r\n"
            )
        }
    }
#endif
