public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalRuntimeOptions: Hashable, Sendable, JSON.Coded {
        @Named("containerCpu")
        public var containerCpu: Google.ProtocolBuffers.Floating?
        @Named("containerMemory")
        public var containerMemory: String?
        @Named("containerRequestConcurrency")
        public var containerRequestConcurrency: Coder::Coder.Text<Int64>?
        @Named("maxBatchingRows")
        public var maxBatchingRows: Coder::Coder.Text<Int64>?
        @Named("runtimeConnection")
        public var runtimeConnection: String?
        @Named("runtimeVersion")
        public var runtimeVersion: String?
        @Named("volumeMounts")
        public var volumeMounts: [Google.Bigquery.ExternalVolumeMount]?

        public init(
            containerCpu: Google.ProtocolBuffers.Floating? = nil,
            containerMemory: String? = nil,
            containerRequestConcurrency: Coder::Coder.Text<Int64>? = nil,
            maxBatchingRows: Coder::Coder.Text<Int64>? = nil,
            runtimeConnection: String? = nil,
            runtimeVersion: String? = nil,
            volumeMounts: [Google.Bigquery.ExternalVolumeMount]? = nil
        ) {
            self.containerCpu = containerCpu
            self.containerMemory = containerMemory
            self.containerRequestConcurrency = containerRequestConcurrency
            self.maxBatchingRows = maxBatchingRows
            self.runtimeConnection = runtimeConnection
            self.runtimeVersion = runtimeVersion
            self.volumeMounts = volumeMounts
        }
    }
}
