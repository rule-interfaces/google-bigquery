public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobConfiguration: Hashable, Sendable, JSON.Coded {
        public var copy: Google.Bigquery.JobConfigurationTableCopy?
        @Named("dryRun")
        public var dryRun: Bool?
        public var extract: Google.Bigquery.JobConfigurationExtract?
        @Named("jobTimeoutMs")
        public var jobTimeoutMs: Coder::Coder.Text<Int64>?
        @Named("jobType")
        public var jobType: String?
        public var labels: [String: String]?
        public var load: Google.Bigquery.JobConfigurationLoad?
        @Named("maxSlots")
        public var maxSlots: Int32?
        public var query: Google.Bigquery.JobConfigurationQuery?
        public var reservation: String?

        @inline(never)
        public init(
            copy: Google.Bigquery.JobConfigurationTableCopy? = nil,
            dryRun: Bool? = nil,
            extract: Google.Bigquery.JobConfigurationExtract? = nil,
            jobTimeoutMs: Coder::Coder.Text<Int64>? = nil,
            jobType: String? = nil,
            labels: [String: String]? = nil,
            load: Google.Bigquery.JobConfigurationLoad? = nil,
            maxSlots: Int32? = nil,
            query: Google.Bigquery.JobConfigurationQuery? = nil,
            reservation: String? = nil
        ) {
            self.copy = copy
            self.dryRun = dryRun
            self.extract = extract
            self.jobTimeoutMs = jobTimeoutMs
            self.jobType = jobType
            self.labels = labels
            self.load = load
            self.maxSlots = maxSlots
            self.query = query
            self.reservation = reservation
        }
    }
}
