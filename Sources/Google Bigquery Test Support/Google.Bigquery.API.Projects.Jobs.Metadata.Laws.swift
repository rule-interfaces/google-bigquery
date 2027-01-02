public import Google_Bigquery

extension Google.Bigquery.API.Projects.Jobs.Metadata {
    public enum Laws {}
}

extension Google.Bigquery.API.Projects.Jobs.Metadata.Laws {
    public static func reads(_ call: Google.Bigquery.API.Projects.Jobs.Metadata.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Bigquery.API.Projects.Jobs.Metadata.router)
    }
}
