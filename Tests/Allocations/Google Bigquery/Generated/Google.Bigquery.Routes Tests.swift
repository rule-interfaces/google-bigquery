#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_Bigquery
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GoogleBigqueryContracts.API.Projects.Jobs.Upload.Multipart.route", expected: 3) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Jobs.Upload.Multipart.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Jobs.Upload.Create.route", expected: 3) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Jobs.Upload.Create.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Jobs.Metadata.Delete.route", expected: 4) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Jobs.Metadata.Delete.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Create.route", expected: 3) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Jobs.Resumable.Create.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Jobs.Cancel.route", expected: 4) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Jobs.Cancel.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Jobs.Get.route", expected: 3) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Jobs.Get.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Jobs.List.route", expected: 3) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Jobs.List.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Jobs.Create.route", expected: 3) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Jobs.Create.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Models.Get.route", expected: 4) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Models.Get.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Models.Update.route", expected: 4) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Models.Update.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Models.Delete.route", expected: 4) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Models.Delete.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Models.List.route", expected: 4) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Models.List.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Routines.Get.route", expected: 4) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Routines.Get.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Routines.Replace.route", expected: 4) {
                Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Routines.Replace.route)
            }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Routines.Delete.route", expected: 4) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Routines.Delete.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Routines.GetIamPolicy.route", expected: 4) {
                Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Routines.GetIamPolicy.route)
            }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Routines.List.route", expected: 4) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Routines.List.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Routines.Create.route", expected: 4) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Routines.Create.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Routines.SetIamPolicy.route", expected: 4) {
                Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Routines.SetIamPolicy.route)
            }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Routines.TestIamPermissions.route", expected: 4) {
                Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Routines.TestIamPermissions.route)
            }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.BatchDelete.route", expected: 5) {
                Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.BatchDelete.route)
            }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Get.route", expected: 5) {
                Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Get.route)
            }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Replace.route", expected: 5) {
                Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Replace.route)
            }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Delete.route", expected: 5) {
                Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Delete.route)
            }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.GetIamPolicy.route", expected: 5) {
                Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.GetIamPolicy.route)
            }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.List.route", expected: 5) {
                Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.List.route)
            }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Create.route", expected: 5) {
                Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Create.route)
            }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.TestIamPermissions.route", expected: 5) {
                Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.TestIamPermissions.route)
            }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Tables.Data.List.route", expected: 5) {
                Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Tables.Data.List.route)
            }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Tables.InsertAll.route", expected: 5) {
                Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Tables.InsertAll.route)
            }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Tables.Get.route", expected: 4) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Tables.Get.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Tables.Replace.route", expected: 4) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Tables.Replace.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Tables.Update.route", expected: 4) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Tables.Update.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Tables.Delete.route", expected: 4) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Tables.Delete.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Tables.GetIamPolicy.route", expected: 4) {
                Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Tables.GetIamPolicy.route)
            }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Tables.List.route", expected: 4) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Tables.List.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Tables.Create.route", expected: 4) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Tables.Create.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Tables.SetIamPolicy.route", expected: 4) {
                Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Tables.SetIamPolicy.route)
            }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Tables.TestIamPermissions.route", expected: 4) {
                Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Tables.TestIamPermissions.route)
            }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Get.route", expected: 3) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Get.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Replace.route", expected: 3) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Replace.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Update.route", expected: 3) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Update.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Delete.route", expected: 3) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Delete.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.List.route", expected: 3) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.List.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Create.route", expected: 3) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Create.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Datasets.Undelete.route", expected: 3) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Datasets.Undelete.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Queries.Get.route", expected: 3) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Queries.Get.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Queries.Create.route", expected: 3) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Queries.Create.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.Resumable.Jobs.Send.route", expected: 1) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.Resumable.Jobs.Send.route) }
            Self.record("GoogleBigqueryContracts.API.Projects.ServiceAccount.Get.route", expected: 3) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.ServiceAccount.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("GoogleBigqueryContracts.API.Projects.List.route", expected: 2) { Benchmark.consume(GoogleBigqueryContracts.API.Projects.List.route) }
        }
    }
#endif
