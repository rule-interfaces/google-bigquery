public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobStatistics2: Hashable, Sendable, JSON.Coded {
        @Named("biEngineStatistics")
        public var biEngineStatistics: Google.Bigquery.BiEngineStatistics?
        @Named("billingTier")
        public var billingTier: Int32?
        @Named("cacheHit")
        public var cacheHit: Bool?
        @Named("dclTargetDataset")
        public var dclTargetDataset: Google.Bigquery.DatasetReference?
        @Named("dclTargetTable")
        public var dclTargetTable: Google.Bigquery.TableReference?
        @Named("dclTargetView")
        public var dclTargetView: Google.Bigquery.TableReference?
        @Named("ddlAffectedRowAccessPolicyCount")
        public var ddlAffectedRowAccessPolicyCount: Coder::Coder.Text<Int64>?
        @Named("ddlDestinationTable")
        public var ddlDestinationTable: Google.Bigquery.TableReference?
        @Named("ddlOperationPerformed")
        public var ddlOperationPerformed: String?
        @Named("ddlTargetDataset")
        public var ddlTargetDataset: Google.Bigquery.DatasetReference?
        @Named("ddlTargetRoutine")
        public var ddlTargetRoutine: Google.Bigquery.RoutineReference?
        @Named("ddlTargetRowAccessPolicy")
        public var ddlTargetRowAccessPolicy: Google.Bigquery.RowAccessPolicyReference?
        @Named("ddlTargetTable")
        public var ddlTargetTable: Google.Bigquery.TableReference?
        @Named("dmlStats")
        public var dmlStats: Google.Bigquery.DmlStatistics?
        @Named("estimatedBytesProcessed")
        public var estimatedBytesProcessed: Coder::Coder.Text<Int64>?
        @Named("exportDataStatistics")
        public var exportDataStatistics: Google.Bigquery.ExportDataStatistics?
        @Named("externalServiceCosts")
        public var externalServiceCosts: [Google.Bigquery.ExternalServiceCost]?
        @Named("genAiStats")
        public var genAiStats: Google.Bigquery.GenAiStats?
        @Named("incrementalResultStats")
        public var incrementalResultStats: Google.Bigquery.IncrementalResultStats?
        @Named("loadQueryStatistics")
        public var loadQueryStatistics: Google.Bigquery.LoadQueryStatistics?
        @Named("materializedViewStatistics")
        public var materializedViewStatistics: Google.Bigquery.MaterializedViewStatistics?
        @Named("metadataCacheStatistics")
        public var metadataCacheStatistics: Google.Bigquery.MetadataCacheStatistics?
        @Named("mlStatistics")
        public var mlStatistics: Google.Bigquery.MlStatistics?
        @Named("modelTraining")
        public var modelTraining: Google.Bigquery.BigQueryModelTraining?
        @Named("modelTrainingCurrentIteration")
        public var modelTrainingCurrentIteration: Int32?
        @Named("modelTrainingExpectedTotalIteration")
        public var modelTrainingExpectedTotalIteration: Coder::Coder.Text<Int64>?
        @Named("numDmlAffectedRows")
        public var numDmlAffectedRows: Coder::Coder.Text<Int64>?
        @Named("objectStorageStats")
        public var objectStorageStats: [Google.Bigquery.ObjectStorageStats]?
        @Named("performanceInsights")
        public var performanceInsights: Google.Bigquery.PerformanceInsights?
        @Named("queryInfo")
        public var queryInfo: Google.Bigquery.QueryInfo?
        @Named("queryPlan")
        public var queryPlan: [Google.Bigquery.ExplainQueryStage]?
        @Named("referencedLogicalViews")
        public var referencedLogicalViews: [Google.Bigquery.TableReference]?
        @Named("referencedPropertyGraphs")
        public var referencedPropertyGraphs: [Google.Bigquery.PropertyGraphReference]?
        @Named("referencedRoutines")
        public var referencedRoutines: [Google.Bigquery.RoutineReference]?
        @Named("referencedTables")
        public var referencedTables: [Google.Bigquery.TableReference]?
        @Named("reservationUsage")
        public var reservationUsage: [Google.Bigquery.JobStatistics2.ReservationUsage]?
        public var schema: Google.Bigquery.TableSchema?
        @Named("searchIndexingStats")
        public var searchIndexingStats: Google.Bigquery.SearchIndexingStats?
        @Named("searchStatistics")
        public var searchStatistics: Google.Bigquery.SearchStatistics?
        @Named("sparkStatistics")
        public var sparkStatistics: Google.Bigquery.SparkStatistics?
        @Named("statementType")
        public var statementType: String?
        public var timeline: [Google.Bigquery.QueryTimelineSample]?
        @Named("totalBytesBilled")
        public var totalBytesBilled: Coder::Coder.Text<Int64>?
        @Named("totalBytesProcessed")
        public var totalBytesProcessed: Coder::Coder.Text<Int64>?
        @Named("totalBytesProcessedAccuracy")
        public var totalBytesProcessedAccuracy: String?
        @Named("totalPartitionsProcessed")
        public var totalPartitionsProcessed: Coder::Coder.Text<Int64>?
        @Named("totalServicesSkuSlotMs")
        public var totalServicesSkuSlotMs: Coder::Coder.Text<Int64>?
        @Named("totalSlotMs")
        public var totalSlotMs: Coder::Coder.Text<Int64>?
        @Named("transferredBytes")
        public var transferredBytes: Coder::Coder.Text<Int64>?
        @Named("undeclaredQueryParameters")
        public var undeclaredQueryParameters: [Google.Bigquery.QueryParameter]?
        @Named("vectorSearchIndexingStats")
        public var vectorSearchIndexingStats: Google.Bigquery.VectorSearchIndexingStats?
        @Named("vectorSearchStatistics")
        public var vectorSearchStatistics: Google.Bigquery.VectorSearchStatistics?

        @inline(never)
        public init(
            biEngineStatistics: Google.Bigquery.BiEngineStatistics? = nil,
            billingTier: Int32? = nil,
            cacheHit: Bool? = nil,
            dclTargetDataset: Google.Bigquery.DatasetReference? = nil,
            dclTargetTable: Google.Bigquery.TableReference? = nil,
            dclTargetView: Google.Bigquery.TableReference? = nil,
            ddlAffectedRowAccessPolicyCount: Coder::Coder.Text<Int64>? = nil,
            ddlDestinationTable: Google.Bigquery.TableReference? = nil,
            ddlOperationPerformed: String? = nil,
            ddlTargetDataset: Google.Bigquery.DatasetReference? = nil,
            ddlTargetRoutine: Google.Bigquery.RoutineReference? = nil,
            ddlTargetRowAccessPolicy: Google.Bigquery.RowAccessPolicyReference? = nil,
            ddlTargetTable: Google.Bigquery.TableReference? = nil,
            dmlStats: Google.Bigquery.DmlStatistics? = nil,
            estimatedBytesProcessed: Coder::Coder.Text<Int64>? = nil,
            exportDataStatistics: Google.Bigquery.ExportDataStatistics? = nil,
            externalServiceCosts: [Google.Bigquery.ExternalServiceCost]? = nil,
            genAiStats: Google.Bigquery.GenAiStats? = nil,
            incrementalResultStats: Google.Bigquery.IncrementalResultStats? = nil,
            loadQueryStatistics: Google.Bigquery.LoadQueryStatistics? = nil,
            materializedViewStatistics: Google.Bigquery.MaterializedViewStatistics? = nil,
            metadataCacheStatistics: Google.Bigquery.MetadataCacheStatistics? = nil,
            mlStatistics: Google.Bigquery.MlStatistics? = nil,
            modelTraining: Google.Bigquery.BigQueryModelTraining? = nil,
            modelTrainingCurrentIteration: Int32? = nil,
            modelTrainingExpectedTotalIteration: Coder::Coder.Text<Int64>? = nil,
            numDmlAffectedRows: Coder::Coder.Text<Int64>? = nil,
            objectStorageStats: [Google.Bigquery.ObjectStorageStats]? = nil,
            performanceInsights: Google.Bigquery.PerformanceInsights? = nil,
            queryInfo: Google.Bigquery.QueryInfo? = nil,
            queryPlan: [Google.Bigquery.ExplainQueryStage]? = nil,
            referencedLogicalViews: [Google.Bigquery.TableReference]? = nil,
            referencedPropertyGraphs: [Google.Bigquery.PropertyGraphReference]? = nil,
            referencedRoutines: [Google.Bigquery.RoutineReference]? = nil,
            referencedTables: [Google.Bigquery.TableReference]? = nil,
            reservationUsage: [Google.Bigquery.JobStatistics2.ReservationUsage]? = nil,
            schema: Google.Bigquery.TableSchema? = nil,
            searchIndexingStats: Google.Bigquery.SearchIndexingStats? = nil,
            searchStatistics: Google.Bigquery.SearchStatistics? = nil,
            sparkStatistics: Google.Bigquery.SparkStatistics? = nil,
            statementType: String? = nil,
            timeline: [Google.Bigquery.QueryTimelineSample]? = nil,
            totalBytesBilled: Coder::Coder.Text<Int64>? = nil,
            totalBytesProcessed: Coder::Coder.Text<Int64>? = nil,
            totalBytesProcessedAccuracy: String? = nil,
            totalPartitionsProcessed: Coder::Coder.Text<Int64>? = nil,
            totalServicesSkuSlotMs: Coder::Coder.Text<Int64>? = nil,
            totalSlotMs: Coder::Coder.Text<Int64>? = nil,
            transferredBytes: Coder::Coder.Text<Int64>? = nil,
            undeclaredQueryParameters: [Google.Bigquery.QueryParameter]? = nil,
            vectorSearchIndexingStats: Google.Bigquery.VectorSearchIndexingStats? = nil,
            vectorSearchStatistics: Google.Bigquery.VectorSearchStatistics? = nil
        ) {
            self.biEngineStatistics = biEngineStatistics
            self.billingTier = billingTier
            self.cacheHit = cacheHit
            self.dclTargetDataset = dclTargetDataset
            self.dclTargetTable = dclTargetTable
            self.dclTargetView = dclTargetView
            self.ddlAffectedRowAccessPolicyCount = ddlAffectedRowAccessPolicyCount
            self.ddlDestinationTable = ddlDestinationTable
            self.ddlOperationPerformed = ddlOperationPerformed
            self.ddlTargetDataset = ddlTargetDataset
            self.ddlTargetRoutine = ddlTargetRoutine
            self.ddlTargetRowAccessPolicy = ddlTargetRowAccessPolicy
            self.ddlTargetTable = ddlTargetTable
            self.dmlStats = dmlStats
            self.estimatedBytesProcessed = estimatedBytesProcessed
            self.exportDataStatistics = exportDataStatistics
            self.externalServiceCosts = externalServiceCosts
            self.genAiStats = genAiStats
            self.incrementalResultStats = incrementalResultStats
            self.loadQueryStatistics = loadQueryStatistics
            self.materializedViewStatistics = materializedViewStatistics
            self.metadataCacheStatistics = metadataCacheStatistics
            self.mlStatistics = mlStatistics
            self.modelTraining = modelTraining
            self.modelTrainingCurrentIteration = modelTrainingCurrentIteration
            self.modelTrainingExpectedTotalIteration = modelTrainingExpectedTotalIteration
            self.numDmlAffectedRows = numDmlAffectedRows
            self.objectStorageStats = objectStorageStats
            self.performanceInsights = performanceInsights
            self.queryInfo = queryInfo
            self.queryPlan = queryPlan
            self.referencedLogicalViews = referencedLogicalViews
            self.referencedPropertyGraphs = referencedPropertyGraphs
            self.referencedRoutines = referencedRoutines
            self.referencedTables = referencedTables
            self.reservationUsage = reservationUsage
            self.schema = schema
            self.searchIndexingStats = searchIndexingStats
            self.searchStatistics = searchStatistics
            self.sparkStatistics = sparkStatistics
            self.statementType = statementType
            self.timeline = timeline
            self.totalBytesBilled = totalBytesBilled
            self.totalBytesProcessed = totalBytesProcessed
            self.totalBytesProcessedAccuracy = totalBytesProcessedAccuracy
            self.totalPartitionsProcessed = totalPartitionsProcessed
            self.totalServicesSkuSlotMs = totalServicesSkuSlotMs
            self.totalSlotMs = totalSlotMs
            self.transferredBytes = transferredBytes
            self.undeclaredQueryParameters = undeclaredQueryParameters
            self.vectorSearchIndexingStats = vectorSearchIndexingStats
            self.vectorSearchStatistics = vectorSearchStatistics
        }
    }
}

extension Google.Bigquery.JobStatistics2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReservationUsage: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("slotMs")
        public var slotMs: Coder::Coder.Text<Int64>?

        public init(name: String? = nil, slotMs: Coder::Coder.Text<Int64>? = nil) {
            self.name = name
            self.slotMs = slotMs
        }
    }
}
