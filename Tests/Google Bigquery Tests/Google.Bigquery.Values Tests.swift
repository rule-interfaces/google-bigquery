import Byte
import Google_Bigquery
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import JSON
import Testing

@Suite struct `Google.Bigquery.Values Tests` {}

extension `Google.Bigquery.Values Tests` {
    static func answering(_ status: HTTP.Status, _ body: String) -> Google.Bigquery.Path {
        Google.Bigquery.Path(
            Google.Bigquery.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `the rows of a query come as arrays of cells, empty, plain and nested`() async throws {
        let bigquery = Self.answering(
            .ok,
            """
            {"jobComplete": true, "totalRows": "2", "schema": {"fields": [{"name": "name", "type": "STRING"},
              {"name": "tags", "type": "STRING", "mode": "REPEATED"}]},
             "rows": [{"f": [{"v": "alice"}, {"v": [{"v": "a"}, {"v": "b"}]}]},
                      {"f": [{"v": null}, {"v": []}]}]}
            """
        )
        let reply = try await bigquery.project("p").queries.create(query: "SELECT name, tags FROM d.t", useLegacySql: false)
        #expect(reply.totalRows?.value == 2)
        #expect(reply.schema?.fields?.map(\.name) == ["name", "tags"])
        let rows = try #require(reply.rows)
        #expect(rows.count == 2)
        #expect(rows.map { $0.f?.count } == [2, 2])
        #expect(rows.first?.f?.first?.v == JSON.string("alice"))
        #expect(rows.first?.f?.last?.v?.array?.count == 2)
        #expect(rows.last?.f?.last?.v?.array?.isEmpty == true)
    }

    @Test
    func `a row is written and read again`() throws {
        let row = Google.Bigquery.TableRow(f: [.init(v: .string("1")), .init(v: .string("x"))])
        let again = try Google.Bigquery.TableRow.coder.parse(json: try Google.Bigquery.TableRow.coder.json(row))
        #expect(again == row)
    }
}
