public import Google_Bigquery

extension Google.Bigquery.API.Projects.Datasets.Tables.RowAccessPolicies {
    public enum Laws {}
}

extension Google.Bigquery.API.Projects.Datasets.Tables.RowAccessPolicies.Laws {
    public static func reads(_ call: Google.Bigquery.API.Projects.Datasets.Tables.RowAccessPolicies.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Bigquery.API.Projects.Datasets.Tables.RowAccessPolicies.router)
    }
}
