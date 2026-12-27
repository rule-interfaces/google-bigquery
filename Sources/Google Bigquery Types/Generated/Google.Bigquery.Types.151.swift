import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SparkStatistics: Hashable, Sendable, JSON.Coded {
        public var endpoints: [String: String]?
        @Named("gcsStagingBucket")
        public var gcsStagingBucket: String?
        @Named("kmsKeyName")
        public var kmsKeyName: String?
        @Named("loggingInfo")
        public var loggingInfo: Google.Bigquery.SparkLoggingInfo?
        @Named("sparkJobId")
        public var sparkJobId: String?
        @Named("sparkJobLocation")
        public var sparkJobLocation: String?

        public init(
            endpoints: [String: String]? = nil,
            gcsStagingBucket: String? = nil,
            kmsKeyName: String? = nil,
            loggingInfo: Google.Bigquery.SparkLoggingInfo? = nil,
            sparkJobId: String? = nil,
            sparkJobLocation: String? = nil
        ) {
            self.endpoints = endpoints
            self.gcsStagingBucket = gcsStagingBucket
            self.kmsKeyName = kmsKeyName
            self.loggingInfo = loggingInfo
            self.sparkJobId = sparkJobId
            self.sparkJobLocation = sparkJobLocation
        }
    }
}
