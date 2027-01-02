import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregateClassificationMetrics: Hashable, Sendable, JSON.Coded {
        public var accuracy: Google.ProtocolBuffers.Floating?
        @Named("f1Score")
        public var f1Score: Google.ProtocolBuffers.Floating?
        @Named("logLoss")
        public var logLoss: Google.ProtocolBuffers.Floating?
        public var precision: Google.ProtocolBuffers.Floating?
        public var recall: Google.ProtocolBuffers.Floating?
        @Named("rocAuc")
        public var rocAuc: Google.ProtocolBuffers.Floating?
        public var threshold: Google.ProtocolBuffers.Floating?

        public init(
            accuracy: Google.ProtocolBuffers.Floating? = nil,
            f1Score: Google.ProtocolBuffers.Floating? = nil,
            logLoss: Google.ProtocolBuffers.Floating? = nil,
            precision: Google.ProtocolBuffers.Floating? = nil,
            recall: Google.ProtocolBuffers.Floating? = nil,
            rocAuc: Google.ProtocolBuffers.Floating? = nil,
            threshold: Google.ProtocolBuffers.Floating? = nil
        ) {
            self.accuracy = accuracy
            self.f1Score = f1Score
            self.logLoss = logLoss
            self.precision = precision
            self.recall = recall
            self.rocAuc = rocAuc
            self.threshold = threshold
        }
    }
}
