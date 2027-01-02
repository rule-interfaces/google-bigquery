public import Google_Bigquery

extension Google.Bigquery.API.Projects.Datasets.Routines {
    public enum Laws {}
}

extension Google.Bigquery.API.Projects.Datasets.Routines.Laws {
    public static func reads(_ call: Google.Bigquery.API.Projects.Datasets.Routines.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Bigquery.API.Projects.Datasets.Routines.router)
    }
}
