public import Google_Bigquery

extension Google.Bigquery.API.Projects.Queries {
    public enum Laws {}
}

extension Google.Bigquery.API.Projects.Queries.Laws {
    public static func reads(_ call: Google.Bigquery.API.Projects.Queries.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Bigquery.API.Projects.Queries.router)
    }
}
