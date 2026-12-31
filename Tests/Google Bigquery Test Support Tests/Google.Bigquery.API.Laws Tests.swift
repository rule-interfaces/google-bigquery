import Google_Bigquery
import Google_Bigquery_Test_Support
import Testing

@Suite struct `Google.Bigquery.API.Laws Tests` {}

extension `Google.Bigquery.API.Laws Tests` {
    static let calls: [(call: Google.Bigquery.API.Call, method: HTTP.Method, target: String)] = [
        (.projects(.datasets(.get(.init(projectId: "p", datasetId: "d", .init())))), .get, "/bigquery/v2/projects/p/datasets/d"),
        (.projects(.datasets(.delete(.init(projectId: "p", datasetId: "d", .init())))), .delete, "/bigquery/v2/projects/p/datasets/d"),
        (.projects(.datasets(.tables(.list(.init(projectId: "p", datasetId: "d", .init(maxResults: 2)))))), .get, "/bigquery/v2/projects/p/datasets/d/tables?maxResults=2"),
        (.projects(.queries(.create(.init(projectId: "p", .init(), .init(query: "SELECT 1"))))), .post, "/bigquery/v2/projects/p/queries"),
        (.projects(.jobs(.cancel(.init(projectId: "p", jobId: "j", .init())))), .post, "/bigquery/v2/projects/p/jobs/j/cancel"),
    ]

    @Test(arguments: calls)
    func `a call type is named, sent to its address and read back through the public import`(
        call: Google.Bigquery.API.Call,
        method: HTTP.Method,
        target: String
    ) throws {
        let request = try Google.Bigquery.API.router.request(for: call)
        #expect(request.method == method)
        #expect(request.target.reference == target)
        #expect(try Google.Bigquery.API.Laws.reads(call))
    }
}
