public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StagePerformanceStandaloneInsight: Hashable, Sendable, JSON.Coded {
        @Named("biEngineReasons")
        public var biEngineReasons: [Google.Bigquery.BiEngineReason]?
        @Named("highCardinalityJoins")
        public var highCardinalityJoins: [Google.Bigquery.HighCardinalityJoin]?
        @Named("insufficientShuffleQuota")
        public var insufficientShuffleQuota: Bool?
        @Named("partitionSkew")
        public var partitionSkew: Google.Bigquery.PartitionSkew?
        @Named("slotContention")
        public var slotContention: Bool?
        @Named("stageId")
        public var stageId: Coder::Coder.Text<Int64>?

        public init(
            biEngineReasons: [Google.Bigquery.BiEngineReason]? = nil,
            highCardinalityJoins: [Google.Bigquery.HighCardinalityJoin]? = nil,
            insufficientShuffleQuota: Bool? = nil,
            partitionSkew: Google.Bigquery.PartitionSkew? = nil,
            slotContention: Bool? = nil,
            stageId: Coder::Coder.Text<Int64>? = nil
        ) {
            self.biEngineReasons = biEngineReasons
            self.highCardinalityJoins = highCardinalityJoins
            self.insufficientShuffleQuota = insufficientShuffleQuota
            self.partitionSkew = partitionSkew
            self.slotContention = slotContention
            self.stageId = stageId
        }
    }
}
