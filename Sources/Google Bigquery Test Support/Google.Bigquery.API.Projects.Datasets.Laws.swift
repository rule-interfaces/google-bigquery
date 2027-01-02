public import Google_Bigquery

extension Google.Bigquery.API.Projects.Datasets {
    public enum Laws {}
}

extension Google.Bigquery.API.Projects.Datasets.Laws {
    public static func reads(_ call: Google.Bigquery.API.Projects.Datasets.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Bigquery.API.Projects.Datasets.router)
    }
}
