public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExplainQueryStage: Hashable, Sendable, JSON.Coded {
        @Named("completedParallelInputs")
        public var completedParallelInputs: Coder::Coder.Text<Int64>?
        @Named("computeMode")
        public var computeMode: Google.Bigquery.ExplainQueryStage.ComputeMode?
        @Named("computeMsAvg")
        public var computeMsAvg: Coder::Coder.Text<Int64>?
        @Named("computeMsMax")
        public var computeMsMax: Coder::Coder.Text<Int64>?
        @Named("computeRatioAvg")
        public var computeRatioAvg: Google.ProtocolBuffers.Floating?
        @Named("computeRatioMax")
        public var computeRatioMax: Google.ProtocolBuffers.Floating?
        @Named("endMs")
        public var endMs: Coder::Coder.Text<Int64>?
        public var id: Coder::Coder.Text<Int64>?
        @Named("inputStages")
        public var inputStages: [Coder::Coder.Text<Int64>]?
        public var name: String?
        @Named("parallelInputs")
        public var parallelInputs: Coder::Coder.Text<Int64>?
        @Named("readMsAvg")
        public var readMsAvg: Coder::Coder.Text<Int64>?
        @Named("readMsMax")
        public var readMsMax: Coder::Coder.Text<Int64>?
        @Named("readRatioAvg")
        public var readRatioAvg: Google.ProtocolBuffers.Floating?
        @Named("readRatioMax")
        public var readRatioMax: Google.ProtocolBuffers.Floating?
        @Named("recordsRead")
        public var recordsRead: Coder::Coder.Text<Int64>?
        @Named("recordsWritten")
        public var recordsWritten: Coder::Coder.Text<Int64>?
        @Named("shuffleOutputBytes")
        public var shuffleOutputBytes: Coder::Coder.Text<Int64>?
        @Named("shuffleOutputBytesSpilled")
        public var shuffleOutputBytesSpilled: Coder::Coder.Text<Int64>?
        @Named("slotMs")
        public var slotMs: Coder::Coder.Text<Int64>?
        @Named("startMs")
        public var startMs: Coder::Coder.Text<Int64>?
        public var status: String?
        public var steps: [Google.Bigquery.ExplainQueryStep]?
        @Named("waitMsAvg")
        public var waitMsAvg: Coder::Coder.Text<Int64>?
        @Named("waitMsMax")
        public var waitMsMax: Coder::Coder.Text<Int64>?
        @Named("waitRatioAvg")
        public var waitRatioAvg: Google.ProtocolBuffers.Floating?
        @Named("waitRatioMax")
        public var waitRatioMax: Google.ProtocolBuffers.Floating?
        @Named("writeMsAvg")
        public var writeMsAvg: Coder::Coder.Text<Int64>?
        @Named("writeMsMax")
        public var writeMsMax: Coder::Coder.Text<Int64>?
        @Named("writeRatioAvg")
        public var writeRatioAvg: Google.ProtocolBuffers.Floating?
        @Named("writeRatioMax")
        public var writeRatioMax: Google.ProtocolBuffers.Floating?

        public init(
            completedParallelInputs: Coder::Coder.Text<Int64>? = nil,
            computeMode: Google.Bigquery.ExplainQueryStage.ComputeMode? = nil,
            computeMsAvg: Coder::Coder.Text<Int64>? = nil,
            computeMsMax: Coder::Coder.Text<Int64>? = nil,
            computeRatioAvg: Google.ProtocolBuffers.Floating? = nil,
            computeRatioMax: Google.ProtocolBuffers.Floating? = nil,
            endMs: Coder::Coder.Text<Int64>? = nil,
            id: Coder::Coder.Text<Int64>? = nil,
            inputStages: [Coder::Coder.Text<Int64>]? = nil,
            name: String? = nil,
            parallelInputs: Coder::Coder.Text<Int64>? = nil,
            readMsAvg: Coder::Coder.Text<Int64>? = nil,
            readMsMax: Coder::Coder.Text<Int64>? = nil,
            readRatioAvg: Google.ProtocolBuffers.Floating? = nil,
            readRatioMax: Google.ProtocolBuffers.Floating? = nil,
            recordsRead: Coder::Coder.Text<Int64>? = nil,
            recordsWritten: Coder::Coder.Text<Int64>? = nil,
            shuffleOutputBytes: Coder::Coder.Text<Int64>? = nil,
            shuffleOutputBytesSpilled: Coder::Coder.Text<Int64>? = nil,
            slotMs: Coder::Coder.Text<Int64>? = nil,
            startMs: Coder::Coder.Text<Int64>? = nil,
            status: String? = nil,
            steps: [Google.Bigquery.ExplainQueryStep]? = nil,
            waitMsAvg: Coder::Coder.Text<Int64>? = nil,
            waitMsMax: Coder::Coder.Text<Int64>? = nil,
            waitRatioAvg: Google.ProtocolBuffers.Floating? = nil,
            waitRatioMax: Google.ProtocolBuffers.Floating? = nil,
            writeMsAvg: Coder::Coder.Text<Int64>? = nil,
            writeMsMax: Coder::Coder.Text<Int64>? = nil,
            writeRatioAvg: Google.ProtocolBuffers.Floating? = nil,
            writeRatioMax: Google.ProtocolBuffers.Floating? = nil
        ) {
            self.completedParallelInputs = completedParallelInputs
            self.computeMode = computeMode
            self.computeMsAvg = computeMsAvg
            self.computeMsMax = computeMsMax
            self.computeRatioAvg = computeRatioAvg
            self.computeRatioMax = computeRatioMax
            self.endMs = endMs
            self.id = id
            self.inputStages = inputStages
            self.name = name
            self.parallelInputs = parallelInputs
            self.readMsAvg = readMsAvg
            self.readMsMax = readMsMax
            self.readRatioAvg = readRatioAvg
            self.readRatioMax = readRatioMax
            self.recordsRead = recordsRead
            self.recordsWritten = recordsWritten
            self.shuffleOutputBytes = shuffleOutputBytes
            self.shuffleOutputBytesSpilled = shuffleOutputBytesSpilled
            self.slotMs = slotMs
            self.startMs = startMs
            self.status = status
            self.steps = steps
            self.waitMsAvg = waitMsAvg
            self.waitMsMax = waitMsMax
            self.waitRatioAvg = waitRatioAvg
            self.waitRatioMax = waitRatioMax
            self.writeMsAvg = writeMsAvg
            self.writeMsMax = writeMsMax
            self.writeRatioAvg = writeRatioAvg
            self.writeRatioMax = writeRatioMax
        }
    }
}

extension Google.Bigquery.ExplainQueryStage.ComputeMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPUTE_MODE_UNSPECIFIED": .computeModeUnspecified
            case "BIGQUERY": .bigquery
            case "BI_ENGINE": .biEngine
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .computeModeUnspecified: "COMPUTE_MODE_UNSPECIFIED"
        case .bigquery: "BIGQUERY"
        case .biEngine: "BI_ENGINE"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.ExplainQueryStage {
    public enum ComputeMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case computeModeUnspecified
        case bigquery
        case biEngine
        case other(String)
    }
}
