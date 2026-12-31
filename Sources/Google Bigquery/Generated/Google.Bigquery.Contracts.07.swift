public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_Bigquery_Types
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RowAccessPolicies: RowAccessPolicies.Interface, Sendable {
        public protocol Interface {
            func getIamPolicy(
                projectId: String,
                datasetId: String,
                tableId: String,
                policyId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.GetIamPolicyQuery,
                _ request: GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.GetIamPolicy
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Policy
            func testIamPermissions(
                projectId: String,
                datasetId: String,
                tableId: String,
                policyId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.TestIamPermissionsQuery,
                _ request: GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.TestIamPermissions
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.TestIamPermissionsResponse
            func batchDelete(
                projectId: String,
                datasetId: String,
                tableId: String,
                _ request: GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.BatchDelete
            ) async throws(Google.Bigquery.Failure)
            func get(
                projectId: String,
                datasetId: String,
                tableId: String,
                policyId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.GetQuery
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.RowAccessPolicy
            func replace(
                projectId: String,
                datasetId: String,
                tableId: String,
                policyId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.ReplaceQuery,
                _ request: GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.Replace
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.RowAccessPolicy
            func delete(
                projectId: String,
                datasetId: String,
                tableId: String,
                policyId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.DeleteQuery
            ) async throws(Google.Bigquery.Failure)
            func list(
                projectId: String,
                datasetId: String,
                tableId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.ListQuery
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.ListRowAccessPoliciesResponse
            func create(
                projectId: String,
                datasetId: String,
                tableId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.CreateQuery,
                _ request: GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.Create
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.RowAccessPolicy
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies: HTTP.Interface {}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.BatchDelete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "tables"
        \.tableId
        "rowAccessPolicies:batchDelete"
        HTTP.Body.json(GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.BatchDelete.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "tables"
        \.tableId
        "rowAccessPolicies"
        \.policyId
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.GetQuery.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "tables"
        \.tableId
        "rowAccessPolicies"
        \.policyId
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.Replace.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "tables"
        \.tableId
        "rowAccessPolicies"
        \.policyId
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.DeleteQuery.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.GetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "tables"
        \.tableId
        "rowAccessPolicies"
        HTTP.Segment.Value<String>(ending: ":getIamPolicy")
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.GetIamPolicyQuery.self)
        HTTP.Body.json(GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.GetIamPolicy.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "tables"
        \.tableId
        "rowAccessPolicies"
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.ListQuery.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "tables"
        \.tableId
        "rowAccessPolicies"
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.CreateQuery.self)
        HTTP.Body.json(GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.Create.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.TestIamPermissions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "tables"
        \.tableId
        "rowAccessPolicies"
        HTTP.Segment.Value<String>(ending: ":testIamPermissions")
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.TestIamPermissionsQuery.self)
        HTTP.Body.json(GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request.TestIamPermissions.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies {
    public enum Request {}
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchDelete: Hashable, Sendable, JSON.Coded {
        @Named("policyIds")
        public var policyIds: [String]
        public var force: Bool?

        public init(policyIds: [String], force: Bool? = nil) {
            self.policyIds = policyIds
            self.force = force
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("creationTime")
        public var creationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var etag: String?
        @Named("filterPredicate")
        public var filterPredicate: String?
        public var grantees: [String]?
        @Named("lastModifiedTime")
        public var lastModifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("rowAccessPolicyReference")
        public var rowAccessPolicyReference: Google.Bigquery.RowAccessPolicyReference?

        public init(
            creationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            etag: String? = nil,
            filterPredicate: String? = nil,
            grantees: [String]? = nil,
            lastModifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            rowAccessPolicyReference: Google.Bigquery.RowAccessPolicyReference? = nil
        ) {
            self.creationTime = creationTime
            self.etag = etag
            self.filterPredicate = filterPredicate
            self.grantees = grantees
            self.lastModifiedTime = lastModifiedTime
            self.rowAccessPolicyReference = rowAccessPolicyReference
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIamPolicyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIamPolicy: Hashable, Sendable, JSON.Coded {
        public var options: Google.Bigquery.GetPolicyOptions?

        public init(options: Google.Bigquery.GetPolicyOptions? = nil) {
            self.options = options
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("creationTime")
        public var creationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var etag: String?
        @Named("filterPredicate")
        public var filterPredicate: String?
        public var grantees: [String]?
        @Named("lastModifiedTime")
        public var lastModifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("rowAccessPolicyReference")
        public var rowAccessPolicyReference: Google.Bigquery.RowAccessPolicyReference?

        public init(
            creationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            etag: String? = nil,
            filterPredicate: String? = nil,
            grantees: [String]? = nil,
            lastModifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            rowAccessPolicyReference: Google.Bigquery.RowAccessPolicyReference? = nil
        ) {
            self.creationTime = creationTime
            self.etag = etag
            self.filterPredicate = filterPredicate
            self.grantees = grantees
            self.lastModifiedTime = lastModifiedTime
            self.rowAccessPolicyReference = rowAccessPolicyReference
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TestIamPermissionsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestIamPermissions: Hashable, Sendable, JSON.Coded {
        public var permissions: [String]?

        public init(permissions: [String]? = nil) {
            self.permissions = permissions
        }
    }
}
