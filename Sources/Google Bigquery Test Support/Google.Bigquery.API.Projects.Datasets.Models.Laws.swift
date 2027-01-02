public import Google_Bigquery

extension Google.Bigquery.API.Projects.Datasets.Models {
    public enum Laws {}
}

extension Google.Bigquery.API.Projects.Datasets.Models.Laws {
    public static func reads(_ call: Google.Bigquery.API.Projects.Datasets.Models.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Bigquery.API.Projects.Datasets.Models.router)
    }
}
