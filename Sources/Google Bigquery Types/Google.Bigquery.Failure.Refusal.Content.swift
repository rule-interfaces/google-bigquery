import JSON
import JSON_Macros

extension Google.Bigquery.Failure.Refusal {
    @Coded
    struct Content: JSON.Coded {
        var error: Google.Bigquery.Failure.Explanation
    }
}
