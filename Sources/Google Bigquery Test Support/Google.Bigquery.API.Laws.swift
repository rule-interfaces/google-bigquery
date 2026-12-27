public import Google_Bigquery

extension Google.Bigquery.API {
    public enum Laws {}
}

extension Google.Bigquery.API.Laws {
    public static func reads(_ call: Google.Bigquery.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Bigquery.API.router)
    }
}
