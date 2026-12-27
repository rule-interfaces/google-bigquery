public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PerformanceInsights: Hashable, Sendable, JSON.Coded {
        @Named("avgPreviousExecutionMs")
        public var avgPreviousExecutionMs: Coder::Coder.Text<Int64>?
        @Named("stagePerformanceChangeInsights")
        public var stagePerformanceChangeInsights: [Google.Bigquery.StagePerformanceChangeInsight]?
        @Named("stagePerformanceStandaloneInsights")
        public var stagePerformanceStandaloneInsights: [Google.Bigquery.StagePerformanceStandaloneInsight]?
        @Named("tableChangeInsights")
        public var tableChangeInsights: [Google.Bigquery.TableChangeInsight]?

        public init(
            avgPreviousExecutionMs: Coder::Coder.Text<Int64>? = nil,
            stagePerformanceChangeInsights: [Google.Bigquery.StagePerformanceChangeInsight]? = nil,
            stagePerformanceStandaloneInsights: [Google.Bigquery.StagePerformanceStandaloneInsight]? = nil,
            tableChangeInsights: [Google.Bigquery.TableChangeInsight]? = nil
        ) {
            self.avgPreviousExecutionMs = avgPreviousExecutionMs
            self.stagePerformanceChangeInsights = stagePerformanceChangeInsights
            self.stagePerformanceStandaloneInsights = stagePerformanceStandaloneInsights
            self.tableChangeInsights = tableChangeInsights
        }
    }
}
