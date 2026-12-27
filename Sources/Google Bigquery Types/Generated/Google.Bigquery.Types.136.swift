public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalServiceCost: Hashable, Sendable, JSON.Coded {
        @Named("billingMethod")
        public var billingMethod: String?
        @Named("bytesBilled")
        public var bytesBilled: Coder::Coder.Text<Int64>?
        @Named("bytesProcessed")
        public var bytesProcessed: Coder::Coder.Text<Int64>?
        @Named("externalService")
        public var externalService: String?
        @Named("reservedSlotCount")
        public var reservedSlotCount: Coder::Coder.Text<Int64>?
        @Named("slotMs")
        public var slotMs: Coder::Coder.Text<Int64>?

        public init(
            billingMethod: String? = nil,
            bytesBilled: Coder::Coder.Text<Int64>? = nil,
            bytesProcessed: Coder::Coder.Text<Int64>? = nil,
            externalService: String? = nil,
            reservedSlotCount: Coder::Coder.Text<Int64>? = nil,
            slotMs: Coder::Coder.Text<Int64>? = nil
        ) {
            self.billingMethod = billingMethod
            self.bytesBilled = bytesBilled
            self.bytesProcessed = bytesProcessed
            self.externalService = externalService
            self.reservedSlotCount = reservedSlotCount
            self.slotMs = slotMs
        }
    }
}
