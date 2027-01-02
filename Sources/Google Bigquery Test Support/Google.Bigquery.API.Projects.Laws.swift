public import Google_Bigquery

extension Google.Bigquery.API.Projects {
    public enum Laws {}
}

extension Google.Bigquery.API.Projects.Laws {
    public static func reads(_ call: Google.Bigquery.API.Projects.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Bigquery.API.Projects.router)
    }
}
