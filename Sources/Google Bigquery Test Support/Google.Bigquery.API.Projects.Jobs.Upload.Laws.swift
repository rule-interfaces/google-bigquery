public import Google_Bigquery

extension Google.Bigquery.API.Projects.Jobs.Upload {
    public enum Laws {}
}

extension Google.Bigquery.API.Projects.Jobs.Upload.Laws {
    public static func reads(_ call: Google.Bigquery.API.Projects.Jobs.Upload.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Bigquery.API.Projects.Jobs.Upload.router)
    }
}
