public import Google_Bigquery

extension Google.Bigquery.API.Projects.ServiceAccount {
    public enum Laws {}
}

extension Google.Bigquery.API.Projects.ServiceAccount.Laws {
    public static func reads(_ call: Google.Bigquery.API.Projects.ServiceAccount.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Bigquery.API.Projects.ServiceAccount.router)
    }
}
