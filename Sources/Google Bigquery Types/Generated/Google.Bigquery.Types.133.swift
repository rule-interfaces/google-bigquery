public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryTimelineSample: Hashable, Sendable, JSON.Coded {
        @Named("activeUnits")
        public var activeUnits: Coder::Coder.Text<Int64>?
        @Named("completedUnits")
        public var completedUnits: Coder::Coder.Text<Int64>?
        @Named("elapsedMs")
        public var elapsedMs: Coder::Coder.Text<Int64>?
        @Named("estimatedRunnableUnits")
        public var estimatedRunnableUnits: Coder::Coder.Text<Int64>?
        @Named("pendingUnits")
        public var pendingUnits: Coder::Coder.Text<Int64>?
        @Named("shuffleRamUsageRatio")
        public var shuffleRamUsageRatio: Google.ProtocolBuffers.Floating?
        @Named("totalSlotMs")
        public var totalSlotMs: Coder::Coder.Text<Int64>?

        public init(
            activeUnits: Coder::Coder.Text<Int64>? = nil,
            completedUnits: Coder::Coder.Text<Int64>? = nil,
            elapsedMs: Coder::Coder.Text<Int64>? = nil,
            estimatedRunnableUnits: Coder::Coder.Text<Int64>? = nil,
            pendingUnits: Coder::Coder.Text<Int64>? = nil,
            shuffleRamUsageRatio: Google.ProtocolBuffers.Floating? = nil,
            totalSlotMs: Coder::Coder.Text<Int64>? = nil
        ) {
            self.activeUnits = activeUnits
            self.completedUnits = completedUnits
            self.elapsedMs = elapsedMs
            self.estimatedRunnableUnits = estimatedRunnableUnits
            self.pendingUnits = pendingUnits
            self.shuffleRamUsageRatio = shuffleRamUsageRatio
            self.totalSlotMs = totalSlotMs
        }
    }
}
