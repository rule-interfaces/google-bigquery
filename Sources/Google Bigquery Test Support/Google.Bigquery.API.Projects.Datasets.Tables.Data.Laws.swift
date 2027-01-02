public import Google_Bigquery

extension Google.Bigquery.API.Projects.Datasets.Tables.Data {
    public enum Laws {}
}

extension Google.Bigquery.API.Projects.Datasets.Tables.Data.Laws {
    public static func reads(_ call: Google.Bigquery.API.Projects.Datasets.Tables.Data.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Bigquery.API.Projects.Datasets.Tables.Data.router)
    }
}
