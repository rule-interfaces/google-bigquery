public import Google_Bigquery

extension Google.Bigquery.API.Projects.Resumable.Jobs {
    public enum Laws {}
}

extension Google.Bigquery.API.Projects.Resumable.Jobs.Laws {
    public static func reads(_ call: Google.Bigquery.API.Projects.Resumable.Jobs.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Bigquery.API.Projects.Resumable.Jobs.router)
    }
}
