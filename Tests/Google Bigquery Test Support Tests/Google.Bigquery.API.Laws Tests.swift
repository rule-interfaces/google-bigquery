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

    @Test
    func `each nested interface reads back a call through its own router`() throws {
        #expect(try Google.Bigquery.API.Projects.Laws.reads(.list(.init(.init()))))
        #expect(try Google.Bigquery.API.Projects.Datasets.Laws.reads(.list(.init(projectId: "x", .init()))))
        #expect(try Google.Bigquery.API.Projects.Datasets.Models.Laws.reads(.delete(.init(projectId: "x", datasetId: "x", modelId: "x"))))
        #expect(try Google.Bigquery.API.Projects.Datasets.Routines.Laws.reads(.delete(.init(projectId: "x", datasetId: "x", routineId: "x"))))
        #expect(try Google.Bigquery.API.Projects.Datasets.Tables.Laws.reads(.delete(.init(projectId: "x", datasetId: "x", tableId: "x"))))
        #expect(try Google.Bigquery.API.Projects.Datasets.Tables.Data.Laws.reads(.list(.init(projectId: "x", datasetId: "x", tableId: "x", .init()))))
        #expect(try Google.Bigquery.API.Projects.Datasets.Tables.RowAccessPolicies.Laws.reads(.list(.init(projectId: "x", datasetId: "x", tableId: "x", .init()))))
        #expect(try Google.Bigquery.API.Projects.Jobs.Laws.reads(.list(.init(projectId: "x", .init()))))
        #expect(try Google.Bigquery.API.Projects.Jobs.Metadata.Laws.reads(.delete(.init(projectId: "x", jobId: "x", .init()))))
        #expect(try Google.Bigquery.API.Projects.Jobs.Resumable.Laws.reads(.create(.init(projectId: "x", .init(), .init(), .init()))))
        #expect(try Google.Bigquery.API.Projects.Jobs.Upload.Laws.reads(.multipart(.init(projectId: "x", .init(), .init(root: .init(), media: .init(content: []))))))
        #expect(try Google.Bigquery.API.Projects.Queries.Laws.reads(.get(.init(projectId: "x", jobId: "x", .init()))))
        #expect(try Google.Bigquery.API.Projects.Resumable.Laws.reads(.jobs(.send(.init(url: .init(unchecked: "https://example.com/upload"), .init(), .init([]))))))
        #expect(try Google.Bigquery.API.Projects.Resumable.Jobs.Laws.reads(.send(.init(url: .init(unchecked: "https://example.com/upload"), .init(), .init([])))))
        #expect(try Google.Bigquery.API.Projects.ServiceAccount.Laws.reads(.get(.init(projectId: "x", .init()))))
    }
}
