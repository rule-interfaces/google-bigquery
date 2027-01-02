public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrainingOptions: Hashable, Sendable, JSON.Coded {
        @Named("activationFn")
        public var activationFn: String?
        @Named("adjustStepChanges")
        public var adjustStepChanges: Bool?
        @Named("approxGlobalFeatureContrib")
        public var approxGlobalFeatureContrib: Bool?
        @Named("autoArima")
        public var autoArima: Bool?
        @Named("autoArimaMaxOrder")
        public var autoArimaMaxOrder: Coder::Coder.Text<Int64>?
        @Named("autoArimaMinOrder")
        public var autoArimaMinOrder: Coder::Coder.Text<Int64>?
        @Named("autoClassWeights")
        public var autoClassWeights: Bool?
        @Named("batchSize")
        public var batchSize: Coder::Coder.Text<Int64>?
        @Named("boosterType")
        public var boosterType: Google.Bigquery.TrainingOptions.BoosterType?
        @Named("budgetHours")
        public var budgetHours: Google.ProtocolBuffers.Floating?
        @Named("calculatePValues")
        public var calculatePValues: Bool?
        @Named("categoryEncodingMethod")
        public var categoryEncodingMethod: Google.Bigquery.TrainingOptions.CategoryEncodingMethod?
        @Named("cleanSpikesAndDips")
        public var cleanSpikesAndDips: Bool?
        @Named("colorSpace")
        public var colorSpace: Google.Bigquery.TrainingOptions.ColorSpace?
        @Named("colsampleBylevel")
        public var colsampleBylevel: Google.ProtocolBuffers.Floating?
        @Named("colsampleBynode")
        public var colsampleBynode: Google.ProtocolBuffers.Floating?
        @Named("colsampleBytree")
        public var colsampleBytree: Google.ProtocolBuffers.Floating?
        @Named("contributionMetric")
        public var contributionMetric: String?
        @Named("dartNormalizeType")
        public var dartNormalizeType: Google.Bigquery.TrainingOptions.DartNormalizeType?
        @Named("dataFrequency")
        public var dataFrequency: Google.Bigquery.TrainingOptions.DataFrequency?
        @Named("dataSplitColumn")
        public var dataSplitColumn: String?
        @Named("dataSplitEvalFraction")
        public var dataSplitEvalFraction: Google.ProtocolBuffers.Floating?
        @Named("dataSplitMethod")
        public var dataSplitMethod: Google.Bigquery.TrainingOptions.DataSplitMethod?
        @Named("decomposeTimeSeries")
        public var decomposeTimeSeries: Bool?
        @Named("dimensionIdColumns")
        public var dimensionIdColumns: [String]?
        @Named("distanceType")
        public var distanceType: Google.Bigquery.TrainingOptions.DistanceType?
        public var dropout: Google.ProtocolBuffers.Floating?
        @Named("earlyStop")
        public var earlyStop: Bool?
        @Named("enableGlobalExplain")
        public var enableGlobalExplain: Bool?
        @Named("endpointIdleTtl")
        public var endpointIdleTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("feedbackType")
        public var feedbackType: Google.Bigquery.TrainingOptions.FeedbackType?
        @Named("fitIntercept")
        public var fitIntercept: Bool?
        @Named("forecastLimitLowerBound")
        public var forecastLimitLowerBound: Google.ProtocolBuffers.Floating?
        @Named("forecastLimitUpperBound")
        public var forecastLimitUpperBound: Google.ProtocolBuffers.Floating?
        @Named("hiddenUnits")
        public var hiddenUnits: [Coder::Coder.Text<Int64>]?
        @Named("holidayRegion")
        public var holidayRegion: Google.Bigquery.TrainingOptions.HolidayRegion?
        @Named("holidayRegions")
        public var holidayRegions: [Google.Bigquery.TrainingOptions.HolidayRegions]?
        public var horizon: Coder::Coder.Text<Int64>?
        @Named("hparamTuningObjectives")
        public var hparamTuningObjectives: [Google.Bigquery.TrainingOptions.HparamTuningObjectives]?
        @Named("huggingFaceModelId")
        public var huggingFaceModelId: String?
        @Named("includeDrift")
        public var includeDrift: Bool?
        @Named("initialLearnRate")
        public var initialLearnRate: Google.ProtocolBuffers.Floating?
        @Named("inputLabelColumns")
        public var inputLabelColumns: [String]?
        @Named("instanceWeightColumn")
        public var instanceWeightColumn: String?
        @Named("integratedGradientsNumSteps")
        public var integratedGradientsNumSteps: Coder::Coder.Text<Int64>?
        @Named("isTestColumn")
        public var isTestColumn: String?
        @Named("itemColumn")
        public var itemColumn: String?
        @Named("kmeansInitializationColumn")
        public var kmeansInitializationColumn: String?
        @Named("kmeansInitializationMethod")
        public var kmeansInitializationMethod: Google.Bigquery.TrainingOptions.KmeansInitializationMethod?
        @Named("l1RegActivation")
        public var l1RegActivation: Google.ProtocolBuffers.Floating?
        @Named("l1Regularization")
        public var l1Regularization: Google.ProtocolBuffers.Floating?
        @Named("l2Regularization")
        public var l2Regularization: Google.ProtocolBuffers.Floating?
        @Named("labelClassWeights")
        public var labelClassWeights: [String: Google.ProtocolBuffers.Floating]?
        @Named("learnRate")
        public var learnRate: Google.ProtocolBuffers.Floating?
        @Named("learnRateStrategy")
        public var learnRateStrategy: Google.Bigquery.TrainingOptions.LearnRateStrategy?
        @Named("lossType")
        public var lossType: Google.Bigquery.TrainingOptions.LossType?
        @Named("machineType")
        public var machineType: String?
        @Named("maxIterations")
        public var maxIterations: Coder::Coder.Text<Int64>?
        @Named("maxParallelTrials")
        public var maxParallelTrials: Coder::Coder.Text<Int64>?
        @Named("maxReplicaCount")
        public var maxReplicaCount: Coder::Coder.Text<Int64>?
        @Named("maxTimeSeriesLength")
        public var maxTimeSeriesLength: Coder::Coder.Text<Int64>?
        @Named("maxTreeDepth")
        public var maxTreeDepth: Coder::Coder.Text<Int64>?
        @Named("minAprioriSupport")
        public var minAprioriSupport: Google.ProtocolBuffers.Floating?
        @Named("minRelativeProgress")
        public var minRelativeProgress: Google.ProtocolBuffers.Floating?
        @Named("minReplicaCount")
        public var minReplicaCount: Coder::Coder.Text<Int64>?
        @Named("minSplitLoss")
        public var minSplitLoss: Google.ProtocolBuffers.Floating?
        @Named("minTimeSeriesLength")
        public var minTimeSeriesLength: Coder::Coder.Text<Int64>?
        @Named("minTreeChildWeight")
        public var minTreeChildWeight: Coder::Coder.Text<Int64>?
        @Named("modelGardenModelName")
        public var modelGardenModelName: String?
        @Named("modelRegistry")
        public var modelRegistry: Google.Bigquery.TrainingOptions.ModelRegistry?
        @Named("modelUri")
        public var modelUri: String?
        @Named("nonSeasonalOrder")
        public var nonSeasonalOrder: Google.Bigquery.ArimaOrder?
        @Named("numClusters")
        public var numClusters: Coder::Coder.Text<Int64>?
        @Named("numFactors")
        public var numFactors: Coder::Coder.Text<Int64>?
        @Named("numParallelTree")
        public var numParallelTree: Coder::Coder.Text<Int64>?
        @Named("numPrincipalComponents")
        public var numPrincipalComponents: Coder::Coder.Text<Int64>?
        @Named("numTrials")
        public var numTrials: Coder::Coder.Text<Int64>?
        @Named("optimizationStrategy")
        public var optimizationStrategy: Google.Bigquery.TrainingOptions.OptimizationStrategy?
        public var optimizer: String?
        @Named("pcaExplainedVarianceRatio")
        public var pcaExplainedVarianceRatio: Google.ProtocolBuffers.Floating?
        @Named("pcaSolver")
        public var pcaSolver: Google.Bigquery.TrainingOptions.PcaSolver?
        @Named("reservationAffinityKey")
        public var reservationAffinityKey: String?
        @Named("reservationAffinityType")
        public var reservationAffinityType: Google.Bigquery.TrainingOptions.ReservationAffinityType?
        @Named("reservationAffinityValues")
        public var reservationAffinityValues: [String]?
        @Named("sampledShapleyNumPaths")
        public var sampledShapleyNumPaths: Coder::Coder.Text<Int64>?
        @Named("scaleFeatures")
        public var scaleFeatures: Bool?
        @Named("standardizeFeatures")
        public var standardizeFeatures: Bool?
        public var subsample: Google.ProtocolBuffers.Floating?
        @Named("tfVersion")
        public var tfVersion: String?
        @Named("timeSeriesDataColumn")
        public var timeSeriesDataColumn: String?
        @Named("timeSeriesIdColumn")
        public var timeSeriesIdColumn: String?
        @Named("timeSeriesIdColumns")
        public var timeSeriesIdColumns: [String]?
        @Named("timeSeriesLengthFraction")
        public var timeSeriesLengthFraction: Google.ProtocolBuffers.Floating?
        @Named("timeSeriesTimestampColumn")
        public var timeSeriesTimestampColumn: String?
        @Named("treeMethod")
        public var treeMethod: Google.Bigquery.TrainingOptions.TreeMethod?
        @Named("trendSmoothingWindowSize")
        public var trendSmoothingWindowSize: Coder::Coder.Text<Int64>?
        @Named("userColumn")
        public var userColumn: String?
        @Named("vertexAiModelVersionAliases")
        public var vertexAiModelVersionAliases: [String]?
        @Named("walsAlpha")
        public var walsAlpha: Google.ProtocolBuffers.Floating?
        @Named("warmStart")
        public var warmStart: Bool?
        @Named("xgboostVersion")
        public var xgboostVersion: String?

        @inline(never)
        public init(
            activationFn: String? = nil,
            adjustStepChanges: Bool? = nil,
            approxGlobalFeatureContrib: Bool? = nil,
            autoArima: Bool? = nil,
            autoArimaMaxOrder: Coder::Coder.Text<Int64>? = nil,
            autoArimaMinOrder: Coder::Coder.Text<Int64>? = nil,
            autoClassWeights: Bool? = nil,
            batchSize: Coder::Coder.Text<Int64>? = nil,
            boosterType: Google.Bigquery.TrainingOptions.BoosterType? = nil,
            budgetHours: Google.ProtocolBuffers.Floating? = nil,
            calculatePValues: Bool? = nil,
            categoryEncodingMethod: Google.Bigquery.TrainingOptions.CategoryEncodingMethod? = nil,
            cleanSpikesAndDips: Bool? = nil,
            colorSpace: Google.Bigquery.TrainingOptions.ColorSpace? = nil,
            colsampleBylevel: Google.ProtocolBuffers.Floating? = nil,
            colsampleBynode: Google.ProtocolBuffers.Floating? = nil,
            colsampleBytree: Google.ProtocolBuffers.Floating? = nil,
            contributionMetric: String? = nil,
            dartNormalizeType: Google.Bigquery.TrainingOptions.DartNormalizeType? = nil,
            dataFrequency: Google.Bigquery.TrainingOptions.DataFrequency? = nil,
            dataSplitColumn: String? = nil,
            dataSplitEvalFraction: Google.ProtocolBuffers.Floating? = nil,
            dataSplitMethod: Google.Bigquery.TrainingOptions.DataSplitMethod? = nil,
            decomposeTimeSeries: Bool? = nil,
            dimensionIdColumns: [String]? = nil,
            distanceType: Google.Bigquery.TrainingOptions.DistanceType? = nil,
            dropout: Google.ProtocolBuffers.Floating? = nil,
            earlyStop: Bool? = nil,
            enableGlobalExplain: Bool? = nil,
            endpointIdleTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            feedbackType: Google.Bigquery.TrainingOptions.FeedbackType? = nil,
            fitIntercept: Bool? = nil,
            forecastLimitLowerBound: Google.ProtocolBuffers.Floating? = nil,
            forecastLimitUpperBound: Google.ProtocolBuffers.Floating? = nil,
            hiddenUnits: [Coder::Coder.Text<Int64>]? = nil,
            holidayRegion: Google.Bigquery.TrainingOptions.HolidayRegion? = nil,
            holidayRegions: [Google.Bigquery.TrainingOptions.HolidayRegions]? = nil,
            horizon: Coder::Coder.Text<Int64>? = nil,
            hparamTuningObjectives: [Google.Bigquery.TrainingOptions.HparamTuningObjectives]? = nil,
            huggingFaceModelId: String? = nil,
            includeDrift: Bool? = nil,
            initialLearnRate: Google.ProtocolBuffers.Floating? = nil,
            inputLabelColumns: [String]? = nil,
            instanceWeightColumn: String? = nil,
            integratedGradientsNumSteps: Coder::Coder.Text<Int64>? = nil,
            isTestColumn: String? = nil,
            itemColumn: String? = nil,
            kmeansInitializationColumn: String? = nil,
            kmeansInitializationMethod: Google.Bigquery.TrainingOptions.KmeansInitializationMethod? = nil,
            l1RegActivation: Google.ProtocolBuffers.Floating? = nil,
            l1Regularization: Google.ProtocolBuffers.Floating? = nil,
            l2Regularization: Google.ProtocolBuffers.Floating? = nil,
            labelClassWeights: [String: Google.ProtocolBuffers.Floating]? = nil,
            learnRate: Google.ProtocolBuffers.Floating? = nil,
            learnRateStrategy: Google.Bigquery.TrainingOptions.LearnRateStrategy? = nil,
            lossType: Google.Bigquery.TrainingOptions.LossType? = nil,
            machineType: String? = nil,
            maxIterations: Coder::Coder.Text<Int64>? = nil,
            maxParallelTrials: Coder::Coder.Text<Int64>? = nil,
            maxReplicaCount: Coder::Coder.Text<Int64>? = nil,
            maxTimeSeriesLength: Coder::Coder.Text<Int64>? = nil,
            maxTreeDepth: Coder::Coder.Text<Int64>? = nil,
            minAprioriSupport: Google.ProtocolBuffers.Floating? = nil,
            minRelativeProgress: Google.ProtocolBuffers.Floating? = nil,
            minReplicaCount: Coder::Coder.Text<Int64>? = nil,
            minSplitLoss: Google.ProtocolBuffers.Floating? = nil,
            minTimeSeriesLength: Coder::Coder.Text<Int64>? = nil,
            minTreeChildWeight: Coder::Coder.Text<Int64>? = nil,
            modelGardenModelName: String? = nil,
            modelRegistry: Google.Bigquery.TrainingOptions.ModelRegistry? = nil,
            modelUri: String? = nil,
            nonSeasonalOrder: Google.Bigquery.ArimaOrder? = nil,
            numClusters: Coder::Coder.Text<Int64>? = nil,
            numFactors: Coder::Coder.Text<Int64>? = nil,
            numParallelTree: Coder::Coder.Text<Int64>? = nil,
            numPrincipalComponents: Coder::Coder.Text<Int64>? = nil,
            numTrials: Coder::Coder.Text<Int64>? = nil,
            optimizationStrategy: Google.Bigquery.TrainingOptions.OptimizationStrategy? = nil,
            optimizer: String? = nil,
            pcaExplainedVarianceRatio: Google.ProtocolBuffers.Floating? = nil,
            pcaSolver: Google.Bigquery.TrainingOptions.PcaSolver? = nil,
            reservationAffinityKey: String? = nil,
            reservationAffinityType: Google.Bigquery.TrainingOptions.ReservationAffinityType? = nil,
            reservationAffinityValues: [String]? = nil,
            sampledShapleyNumPaths: Coder::Coder.Text<Int64>? = nil,
            scaleFeatures: Bool? = nil,
            standardizeFeatures: Bool? = nil,
            subsample: Google.ProtocolBuffers.Floating? = nil,
            tfVersion: String? = nil,
            timeSeriesDataColumn: String? = nil,
            timeSeriesIdColumn: String? = nil,
            timeSeriesIdColumns: [String]? = nil,
            timeSeriesLengthFraction: Google.ProtocolBuffers.Floating? = nil,
            timeSeriesTimestampColumn: String? = nil,
            treeMethod: Google.Bigquery.TrainingOptions.TreeMethod? = nil,
            trendSmoothingWindowSize: Coder::Coder.Text<Int64>? = nil,
            userColumn: String? = nil,
            vertexAiModelVersionAliases: [String]? = nil,
            walsAlpha: Google.ProtocolBuffers.Floating? = nil,
            warmStart: Bool? = nil,
            xgboostVersion: String? = nil
        ) {
            self.activationFn = activationFn
            self.adjustStepChanges = adjustStepChanges
            self.approxGlobalFeatureContrib = approxGlobalFeatureContrib
            self.autoArima = autoArima
            self.autoArimaMaxOrder = autoArimaMaxOrder
            self.autoArimaMinOrder = autoArimaMinOrder
            self.autoClassWeights = autoClassWeights
            self.batchSize = batchSize
            self.boosterType = boosterType
            self.budgetHours = budgetHours
            self.calculatePValues = calculatePValues
            self.categoryEncodingMethod = categoryEncodingMethod
            self.cleanSpikesAndDips = cleanSpikesAndDips
            self.colorSpace = colorSpace
            self.colsampleBylevel = colsampleBylevel
            self.colsampleBynode = colsampleBynode
            self.colsampleBytree = colsampleBytree
            self.contributionMetric = contributionMetric
            self.dartNormalizeType = dartNormalizeType
            self.dataFrequency = dataFrequency
            self.dataSplitColumn = dataSplitColumn
            self.dataSplitEvalFraction = dataSplitEvalFraction
            self.dataSplitMethod = dataSplitMethod
            self.decomposeTimeSeries = decomposeTimeSeries
            self.dimensionIdColumns = dimensionIdColumns
            self.distanceType = distanceType
            self.dropout = dropout
            self.earlyStop = earlyStop
            self.enableGlobalExplain = enableGlobalExplain
            self.endpointIdleTtl = endpointIdleTtl
            self.feedbackType = feedbackType
            self.fitIntercept = fitIntercept
            self.forecastLimitLowerBound = forecastLimitLowerBound
            self.forecastLimitUpperBound = forecastLimitUpperBound
            self.hiddenUnits = hiddenUnits
            self.holidayRegion = holidayRegion
            self.holidayRegions = holidayRegions
            self.horizon = horizon
            self.hparamTuningObjectives = hparamTuningObjectives
            self.huggingFaceModelId = huggingFaceModelId
            self.includeDrift = includeDrift
            self.initialLearnRate = initialLearnRate
            self.inputLabelColumns = inputLabelColumns
            self.instanceWeightColumn = instanceWeightColumn
            self.integratedGradientsNumSteps = integratedGradientsNumSteps
            self.isTestColumn = isTestColumn
            self.itemColumn = itemColumn
            self.kmeansInitializationColumn = kmeansInitializationColumn
            self.kmeansInitializationMethod = kmeansInitializationMethod
            self.l1RegActivation = l1RegActivation
            self.l1Regularization = l1Regularization
            self.l2Regularization = l2Regularization
            self.labelClassWeights = labelClassWeights
            self.learnRate = learnRate
            self.learnRateStrategy = learnRateStrategy
            self.lossType = lossType
            self.machineType = machineType
            self.maxIterations = maxIterations
            self.maxParallelTrials = maxParallelTrials
            self.maxReplicaCount = maxReplicaCount
            self.maxTimeSeriesLength = maxTimeSeriesLength
            self.maxTreeDepth = maxTreeDepth
            self.minAprioriSupport = minAprioriSupport
            self.minRelativeProgress = minRelativeProgress
            self.minReplicaCount = minReplicaCount
            self.minSplitLoss = minSplitLoss
            self.minTimeSeriesLength = minTimeSeriesLength
            self.minTreeChildWeight = minTreeChildWeight
            self.modelGardenModelName = modelGardenModelName
            self.modelRegistry = modelRegistry
            self.modelUri = modelUri
            self.nonSeasonalOrder = nonSeasonalOrder
            self.numClusters = numClusters
            self.numFactors = numFactors
            self.numParallelTree = numParallelTree
            self.numPrincipalComponents = numPrincipalComponents
            self.numTrials = numTrials
            self.optimizationStrategy = optimizationStrategy
            self.optimizer = optimizer
            self.pcaExplainedVarianceRatio = pcaExplainedVarianceRatio
            self.pcaSolver = pcaSolver
            self.reservationAffinityKey = reservationAffinityKey
            self.reservationAffinityType = reservationAffinityType
            self.reservationAffinityValues = reservationAffinityValues
            self.sampledShapleyNumPaths = sampledShapleyNumPaths
            self.scaleFeatures = scaleFeatures
            self.standardizeFeatures = standardizeFeatures
            self.subsample = subsample
            self.tfVersion = tfVersion
            self.timeSeriesDataColumn = timeSeriesDataColumn
            self.timeSeriesIdColumn = timeSeriesIdColumn
            self.timeSeriesIdColumns = timeSeriesIdColumns
            self.timeSeriesLengthFraction = timeSeriesLengthFraction
            self.timeSeriesTimestampColumn = timeSeriesTimestampColumn
            self.treeMethod = treeMethod
            self.trendSmoothingWindowSize = trendSmoothingWindowSize
            self.userColumn = userColumn
            self.vertexAiModelVersionAliases = vertexAiModelVersionAliases
            self.walsAlpha = walsAlpha
            self.warmStart = warmStart
            self.xgboostVersion = xgboostVersion
        }
    }
}

extension Google.Bigquery.TrainingOptions.BoosterType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BOOSTER_TYPE_UNSPECIFIED": .boosterTypeUnspecified
            case "GBTREE": .gbtree
            case "DART": .dart
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .boosterTypeUnspecified: "BOOSTER_TYPE_UNSPECIFIED"
        case .gbtree: "GBTREE"
        case .dart: "DART"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.TrainingOptions.CategoryEncodingMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENCODING_METHOD_UNSPECIFIED": .encodingMethodUnspecified
            case "ONE_HOT_ENCODING": .oneHotEncoding
            case "LABEL_ENCODING": .labelEncoding
            case "DUMMY_ENCODING": .dummyEncoding
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .encodingMethodUnspecified: "ENCODING_METHOD_UNSPECIFIED"
        case .oneHotEncoding: "ONE_HOT_ENCODING"
        case .labelEncoding: "LABEL_ENCODING"
        case .dummyEncoding: "DUMMY_ENCODING"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.TrainingOptions.ColorSpace {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COLOR_SPACE_UNSPECIFIED": .colorSpaceUnspecified
            case "RGB": .rgb
            case "HSV": .hsv
            case "YIQ": .yiq
            case "YUV": .yuv
            case "GRAYSCALE": .grayscale
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .colorSpaceUnspecified: "COLOR_SPACE_UNSPECIFIED"
        case .rgb: "RGB"
        case .hsv: "HSV"
        case .yiq: "YIQ"
        case .yuv: "YUV"
        case .grayscale: "GRAYSCALE"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.TrainingOptions.DartNormalizeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DART_NORMALIZE_TYPE_UNSPECIFIED": .dartNormalizeTypeUnspecified
            case "TREE": .tree
            case "FOREST": .forest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dartNormalizeTypeUnspecified: "DART_NORMALIZE_TYPE_UNSPECIFIED"
        case .tree: "TREE"
        case .forest: "FOREST"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.TrainingOptions.DataFrequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATA_FREQUENCY_UNSPECIFIED": .dataFrequencyUnspecified
            case "AUTO_FREQUENCY": .autoFrequency
            case "YEARLY": .yearly
            case "QUARTERLY": .quarterly
            case "MONTHLY": .monthly
            case "WEEKLY": .weekly
            case "DAILY": .daily
            case "HOURLY": .hourly
            case "PER_MINUTE": .perMinute
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataFrequencyUnspecified: "DATA_FREQUENCY_UNSPECIFIED"
        case .autoFrequency: "AUTO_FREQUENCY"
        case .yearly: "YEARLY"
        case .quarterly: "QUARTERLY"
        case .monthly: "MONTHLY"
        case .weekly: "WEEKLY"
        case .daily: "DAILY"
        case .hourly: "HOURLY"
        case .perMinute: "PER_MINUTE"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.TrainingOptions.DataSplitMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATA_SPLIT_METHOD_UNSPECIFIED": .dataSplitMethodUnspecified
            case "RANDOM": .random
            case "CUSTOM": .custom
            case "SEQUENTIAL": .sequential
            case "NO_SPLIT": .noSplit
            case "AUTO_SPLIT": .autoSplit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataSplitMethodUnspecified: "DATA_SPLIT_METHOD_UNSPECIFIED"
        case .random: "RANDOM"
        case .custom: "CUSTOM"
        case .sequential: "SEQUENTIAL"
        case .noSplit: "NO_SPLIT"
        case .autoSplit: "AUTO_SPLIT"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.TrainingOptions.DistanceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISTANCE_TYPE_UNSPECIFIED": .distanceTypeUnspecified
            case "EUCLIDEAN": .euclidean
            case "COSINE": .cosine
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .distanceTypeUnspecified: "DISTANCE_TYPE_UNSPECIFIED"
        case .euclidean: "EUCLIDEAN"
        case .cosine: "COSINE"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.TrainingOptions.FeedbackType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FEEDBACK_TYPE_UNSPECIFIED": .feedbackTypeUnspecified
            case "IMPLICIT": .implicit
            case "EXPLICIT": .explicit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .feedbackTypeUnspecified: "FEEDBACK_TYPE_UNSPECIFIED"
        case .implicit: "IMPLICIT"
        case .explicit: "EXPLICIT"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.TrainingOptions.HolidayRegion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HOLIDAY_REGION_UNSPECIFIED": .holidayRegionUnspecified
            case "GLOBAL": .global
            case "NA": .na
            case "JAPAC": .japac
            case "EMEA": .emea
            case "LAC": .lac
            case "AE": .ae
            case "AR": .ar
            case "AT": .at
            case "AU": .au
            case "BE": .be
            case "BR": .br
            case "CA": .ca
            case "CH": .ch
            case "CL": .cl
            case "CN": .cn
            case "CO": .co
            case "CS": .cs
            case "CZ": .cz
            case "DE": .de
            case "DK": .dk
            case "DZ": .dz
            case "EC": .ec
            case "EE": .ee
            case "EG": .eg
            case "ES": .es
            case "FI": .fi
            case "FR": .fr
            case "GB": .gb
            case "GR": .gr
            case "HK": .hk
            case "HU": .hu
            case "ID": .id
            case "IE": .ie
            case "IL": .il
            case "IN": .`in`
            case "IR": .ir
            case "IT": .it
            case "JP": .jp
            case "KR": .kr
            case "LV": .lv
            case "MA": .ma
            case "MX": .mx
            case "MY": .my
            case "NG": .ng
            case "NL": .nl
            case "NO": .no
            case "NZ": .nz
            case "PE": .pe
            case "PH": .ph
            case "PK": .pk
            case "PL": .pl
            case "PT": .pt
            case "RO": .ro
            case "RS": .rs
            case "RU": .ru
            case "SA": .sa
            case "SE": .se
            case "SG": .sg
            case "SI": .si
            case "SK": .sk
            case "TH": .th
            case "TR": .tr
            case "TW": .tw
            case "UA": .ua
            case "US": .us
            case "VE": .ve
            case "VN": .vn
            case "ZA": .za
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .holidayRegionUnspecified: "HOLIDAY_REGION_UNSPECIFIED"
        case .global: "GLOBAL"
        case .na: "NA"
        case .japac: "JAPAC"
        case .emea: "EMEA"
        case .lac: "LAC"
        case .ae: "AE"
        case .ar: "AR"
        case .at: "AT"
        case .au: "AU"
        case .be: "BE"
        case .br: "BR"
        case .ca: "CA"
        case .ch: "CH"
        case .cl: "CL"
        case .cn: "CN"
        case .co: "CO"
        case .cs: "CS"
        case .cz: "CZ"
        case .de: "DE"
        case .dk: "DK"
        case .dz: "DZ"
        case .ec: "EC"
        case .ee: "EE"
        case .eg: "EG"
        case .es: "ES"
        case .fi: "FI"
        case .fr: "FR"
        case .gb: "GB"
        case .gr: "GR"
        case .hk: "HK"
        case .hu: "HU"
        case .id: "ID"
        case .ie: "IE"
        case .il: "IL"
        case .`in`: "IN"
        case .ir: "IR"
        case .it: "IT"
        case .jp: "JP"
        case .kr: "KR"
        case .lv: "LV"
        case .ma: "MA"
        case .mx: "MX"
        case .my: "MY"
        case .ng: "NG"
        case .nl: "NL"
        case .no: "NO"
        case .nz: "NZ"
        case .pe: "PE"
        case .ph: "PH"
        case .pk: "PK"
        case .pl: "PL"
        case .pt: "PT"
        case .ro: "RO"
        case .rs: "RS"
        case .ru: "RU"
        case .sa: "SA"
        case .se: "SE"
        case .sg: "SG"
        case .si: "SI"
        case .sk: "SK"
        case .th: "TH"
        case .tr: "TR"
        case .tw: "TW"
        case .ua: "UA"
        case .us: "US"
        case .ve: "VE"
        case .vn: "VN"
        case .za: "ZA"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.TrainingOptions.HolidayRegions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HOLIDAY_REGION_UNSPECIFIED": .holidayRegionUnspecified
            case "GLOBAL": .global
            case "NA": .na
            case "JAPAC": .japac
            case "EMEA": .emea
            case "LAC": .lac
            case "AE": .ae
            case "AR": .ar
            case "AT": .at
            case "AU": .au
            case "BE": .be
            case "BR": .br
            case "CA": .ca
            case "CH": .ch
            case "CL": .cl
            case "CN": .cn
            case "CO": .co
            case "CS": .cs
            case "CZ": .cz
            case "DE": .de
            case "DK": .dk
            case "DZ": .dz
            case "EC": .ec
            case "EE": .ee
            case "EG": .eg
            case "ES": .es
            case "FI": .fi
            case "FR": .fr
            case "GB": .gb
            case "GR": .gr
            case "HK": .hk
            case "HU": .hu
            case "ID": .id
            case "IE": .ie
            case "IL": .il
            case "IN": .`in`
            case "IR": .ir
            case "IT": .it
            case "JP": .jp
            case "KR": .kr
            case "LV": .lv
            case "MA": .ma
            case "MX": .mx
            case "MY": .my
            case "NG": .ng
            case "NL": .nl
            case "NO": .no
            case "NZ": .nz
            case "PE": .pe
            case "PH": .ph
            case "PK": .pk
            case "PL": .pl
            case "PT": .pt
            case "RO": .ro
            case "RS": .rs
            case "RU": .ru
            case "SA": .sa
            case "SE": .se
            case "SG": .sg
            case "SI": .si
            case "SK": .sk
            case "TH": .th
            case "TR": .tr
            case "TW": .tw
            case "UA": .ua
            case "US": .us
            case "VE": .ve
            case "VN": .vn
            case "ZA": .za
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .holidayRegionUnspecified: "HOLIDAY_REGION_UNSPECIFIED"
        case .global: "GLOBAL"
        case .na: "NA"
        case .japac: "JAPAC"
        case .emea: "EMEA"
        case .lac: "LAC"
        case .ae: "AE"
        case .ar: "AR"
        case .at: "AT"
        case .au: "AU"
        case .be: "BE"
        case .br: "BR"
        case .ca: "CA"
        case .ch: "CH"
        case .cl: "CL"
        case .cn: "CN"
        case .co: "CO"
        case .cs: "CS"
        case .cz: "CZ"
        case .de: "DE"
        case .dk: "DK"
        case .dz: "DZ"
        case .ec: "EC"
        case .ee: "EE"
        case .eg: "EG"
        case .es: "ES"
        case .fi: "FI"
        case .fr: "FR"
        case .gb: "GB"
        case .gr: "GR"
        case .hk: "HK"
        case .hu: "HU"
        case .id: "ID"
        case .ie: "IE"
        case .il: "IL"
        case .`in`: "IN"
        case .ir: "IR"
        case .it: "IT"
        case .jp: "JP"
        case .kr: "KR"
        case .lv: "LV"
        case .ma: "MA"
        case .mx: "MX"
        case .my: "MY"
        case .ng: "NG"
        case .nl: "NL"
        case .no: "NO"
        case .nz: "NZ"
        case .pe: "PE"
        case .ph: "PH"
        case .pk: "PK"
        case .pl: "PL"
        case .pt: "PT"
        case .ro: "RO"
        case .rs: "RS"
        case .ru: "RU"
        case .sa: "SA"
        case .se: "SE"
        case .sg: "SG"
        case .si: "SI"
        case .sk: "SK"
        case .th: "TH"
        case .tr: "TR"
        case .tw: "TW"
        case .ua: "UA"
        case .us: "US"
        case .ve: "VE"
        case .vn: "VN"
        case .za: "ZA"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.TrainingOptions.HparamTuningObjectives {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HPARAM_TUNING_OBJECTIVE_UNSPECIFIED": .hparamTuningObjectiveUnspecified
            case "MEAN_ABSOLUTE_ERROR": .meanAbsoluteError
            case "MEAN_SQUARED_ERROR": .meanSquaredError
            case "MEAN_SQUARED_LOG_ERROR": .meanSquaredLogError
            case "MEDIAN_ABSOLUTE_ERROR": .medianAbsoluteError
            case "R_SQUARED": .rSquared
            case "EXPLAINED_VARIANCE": .explainedVariance
            case "PRECISION": .precision
            case "RECALL": .recall
            case "ACCURACY": .accuracy
            case "F1_SCORE": .f1Score
            case "LOG_LOSS": .logLoss
            case "ROC_AUC": .rocAuc
            case "DAVIES_BOULDIN_INDEX": .daviesBouldinIndex
            case "MEAN_AVERAGE_PRECISION": .meanAveragePrecision
            case "NORMALIZED_DISCOUNTED_CUMULATIVE_GAIN": .normalizedDiscountedCumulativeGain
            case "AVERAGE_RANK": .averageRank
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hparamTuningObjectiveUnspecified: "HPARAM_TUNING_OBJECTIVE_UNSPECIFIED"
        case .meanAbsoluteError: "MEAN_ABSOLUTE_ERROR"
        case .meanSquaredError: "MEAN_SQUARED_ERROR"
        case .meanSquaredLogError: "MEAN_SQUARED_LOG_ERROR"
        case .medianAbsoluteError: "MEDIAN_ABSOLUTE_ERROR"
        case .rSquared: "R_SQUARED"
        case .explainedVariance: "EXPLAINED_VARIANCE"
        case .precision: "PRECISION"
        case .recall: "RECALL"
        case .accuracy: "ACCURACY"
        case .f1Score: "F1_SCORE"
        case .logLoss: "LOG_LOSS"
        case .rocAuc: "ROC_AUC"
        case .daviesBouldinIndex: "DAVIES_BOULDIN_INDEX"
        case .meanAveragePrecision: "MEAN_AVERAGE_PRECISION"
        case .normalizedDiscountedCumulativeGain: "NORMALIZED_DISCOUNTED_CUMULATIVE_GAIN"
        case .averageRank: "AVERAGE_RANK"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.TrainingOptions.KmeansInitializationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KMEANS_INITIALIZATION_METHOD_UNSPECIFIED": .kmeansInitializationMethodUnspecified
            case "RANDOM": .random
            case "CUSTOM": .custom
            case "KMEANS_PLUS_PLUS": .kmeansPlusPlus
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .kmeansInitializationMethodUnspecified: "KMEANS_INITIALIZATION_METHOD_UNSPECIFIED"
        case .random: "RANDOM"
        case .custom: "CUSTOM"
        case .kmeansPlusPlus: "KMEANS_PLUS_PLUS"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.TrainingOptions.LearnRateStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LEARN_RATE_STRATEGY_UNSPECIFIED": .learnRateStrategyUnspecified
            case "LINE_SEARCH": .lineSearch
            case "CONSTANT": .constant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .learnRateStrategyUnspecified: "LEARN_RATE_STRATEGY_UNSPECIFIED"
        case .lineSearch: "LINE_SEARCH"
        case .constant: "CONSTANT"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.TrainingOptions.LossType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LOSS_TYPE_UNSPECIFIED": .lossTypeUnspecified
            case "MEAN_SQUARED_LOSS": .meanSquaredLoss
            case "MEAN_LOG_LOSS": .meanLogLoss
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lossTypeUnspecified: "LOSS_TYPE_UNSPECIFIED"
        case .meanSquaredLoss: "MEAN_SQUARED_LOSS"
        case .meanLogLoss: "MEAN_LOG_LOSS"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.TrainingOptions.ModelRegistry {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MODEL_REGISTRY_UNSPECIFIED": .modelRegistryUnspecified
            case "VERTEX_AI": .vertexAi
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .modelRegistryUnspecified: "MODEL_REGISTRY_UNSPECIFIED"
        case .vertexAi: "VERTEX_AI"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.TrainingOptions.OptimizationStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPTIMIZATION_STRATEGY_UNSPECIFIED": .optimizationStrategyUnspecified
            case "BATCH_GRADIENT_DESCENT": .batchGradientDescent
            case "NORMAL_EQUATION": .normalEquation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .optimizationStrategyUnspecified: "OPTIMIZATION_STRATEGY_UNSPECIFIED"
        case .batchGradientDescent: "BATCH_GRADIENT_DESCENT"
        case .normalEquation: "NORMAL_EQUATION"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.TrainingOptions.PcaSolver {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNSPECIFIED": .unspecified
            case "FULL": .full
            case "RANDOMIZED": .randomized
            case "AUTO": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unspecified: "UNSPECIFIED"
        case .full: "FULL"
        case .randomized: "RANDOMIZED"
        case .auto: "AUTO"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.TrainingOptions.ReservationAffinityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RESERVATION_AFFINITY_TYPE_UNSPECIFIED": .reservationAffinityTypeUnspecified
            case "NO_RESERVATION": .noReservation
            case "ANY_RESERVATION": .anyReservation
            case "SPECIFIC_RESERVATION": .specificReservation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .reservationAffinityTypeUnspecified: "RESERVATION_AFFINITY_TYPE_UNSPECIFIED"
        case .noReservation: "NO_RESERVATION"
        case .anyReservation: "ANY_RESERVATION"
        case .specificReservation: "SPECIFIC_RESERVATION"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.TrainingOptions.TreeMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TREE_METHOD_UNSPECIFIED": .treeMethodUnspecified
            case "AUTO": .auto
            case "EXACT": .exact
            case "APPROX": .approx
            case "HIST": .hist
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .treeMethodUnspecified: "TREE_METHOD_UNSPECIFIED"
        case .auto: "AUTO"
        case .exact: "EXACT"
        case .approx: "APPROX"
        case .hist: "HIST"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.TrainingOptions {
    public enum BoosterType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boosterTypeUnspecified
        case gbtree
        case dart
        case other(String)
    }
}

extension Google.Bigquery.TrainingOptions {
    public enum CategoryEncodingMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encodingMethodUnspecified
        case oneHotEncoding
        case labelEncoding
        case dummyEncoding
        case other(String)
    }
}

extension Google.Bigquery.TrainingOptions {
    public enum ColorSpace: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case colorSpaceUnspecified
        case rgb
        case hsv
        case yiq
        case yuv
        case grayscale
        case other(String)
    }
}

extension Google.Bigquery.TrainingOptions {
    public enum DartNormalizeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dartNormalizeTypeUnspecified
        case tree
        case forest
        case other(String)
    }
}

extension Google.Bigquery.TrainingOptions {
    public enum DataFrequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataFrequencyUnspecified
        case autoFrequency
        case yearly
        case quarterly
        case monthly
        case weekly
        case daily
        case hourly
        case perMinute
        case other(String)
    }
}

extension Google.Bigquery.TrainingOptions {
    public enum DataSplitMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataSplitMethodUnspecified
        case random
        case custom
        case sequential
        case noSplit
        case autoSplit
        case other(String)
    }
}

extension Google.Bigquery.TrainingOptions {
    public enum DistanceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case distanceTypeUnspecified
        case euclidean
        case cosine
        case other(String)
    }
}

extension Google.Bigquery.TrainingOptions {
    public enum FeedbackType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case feedbackTypeUnspecified
        case implicit
        case explicit
        case other(String)
    }
}

extension Google.Bigquery.TrainingOptions {
    public enum HolidayRegion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case holidayRegionUnspecified
        case global
        case na
        case japac
        case emea
        case lac
        case ae
        case ar
        case at
        case au
        case be
        case br
        case ca
        case ch
        case cl
        case cn
        case co
        case cs
        case cz
        case de
        case dk
        case dz
        case ec
        case ee
        case eg
        case es
        case fi
        case fr
        case gb
        case gr
        case hk
        case hu
        case id
        case ie
        case il
        case `in`
        case ir
        case it
        case jp
        case kr
        case lv
        case ma
        case mx
        case my
        case ng
        case nl
        case no
        case nz
        case pe
        case ph
        case pk
        case pl
        case pt
        case ro
        case rs
        case ru
        case sa
        case se
        case sg
        case si
        case sk
        case th
        case tr
        case tw
        case ua
        case us
        case ve
        case vn
        case za
        case other(String)
    }
}

extension Google.Bigquery.TrainingOptions {
    public enum HolidayRegions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case holidayRegionUnspecified
        case global
        case na
        case japac
        case emea
        case lac
        case ae
        case ar
        case at
        case au
        case be
        case br
        case ca
        case ch
        case cl
        case cn
        case co
        case cs
        case cz
        case de
        case dk
        case dz
        case ec
        case ee
        case eg
        case es
        case fi
        case fr
        case gb
        case gr
        case hk
        case hu
        case id
        case ie
        case il
        case `in`
        case ir
        case it
        case jp
        case kr
        case lv
        case ma
        case mx
        case my
        case ng
        case nl
        case no
        case nz
        case pe
        case ph
        case pk
        case pl
        case pt
        case ro
        case rs
        case ru
        case sa
        case se
        case sg
        case si
        case sk
        case th
        case tr
        case tw
        case ua
        case us
        case ve
        case vn
        case za
        case other(String)
    }
}

extension Google.Bigquery.TrainingOptions {
    public enum HparamTuningObjectives: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hparamTuningObjectiveUnspecified
        case meanAbsoluteError
        case meanSquaredError
        case meanSquaredLogError
        case medianAbsoluteError
        case rSquared
        case explainedVariance
        case precision
        case recall
        case accuracy
        case f1Score
        case logLoss
        case rocAuc
        case daviesBouldinIndex
        case meanAveragePrecision
        case normalizedDiscountedCumulativeGain
        case averageRank
        case other(String)
    }
}

extension Google.Bigquery.TrainingOptions {
    public enum KmeansInitializationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case kmeansInitializationMethodUnspecified
        case random
        case custom
        case kmeansPlusPlus
        case other(String)
    }
}

extension Google.Bigquery.TrainingOptions {
    public enum LearnRateStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case learnRateStrategyUnspecified
        case lineSearch
        case constant
        case other(String)
    }
}

extension Google.Bigquery.TrainingOptions {
    public enum LossType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lossTypeUnspecified
        case meanSquaredLoss
        case meanLogLoss
        case other(String)
    }
}

extension Google.Bigquery.TrainingOptions {
    public enum ModelRegistry: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case modelRegistryUnspecified
        case vertexAi
        case other(String)
    }
}

extension Google.Bigquery.TrainingOptions {
    public enum OptimizationStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optimizationStrategyUnspecified
        case batchGradientDescent
        case normalEquation
        case other(String)
    }
}

extension Google.Bigquery.TrainingOptions {
    public enum PcaSolver: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unspecified
        case full
        case randomized
        case auto
        case other(String)
    }
}

extension Google.Bigquery.TrainingOptions {
    public enum ReservationAffinityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reservationAffinityTypeUnspecified
        case noReservation
        case anyReservation
        case specificReservation
        case other(String)
    }
}

extension Google.Bigquery.TrainingOptions {
    public enum TreeMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case treeMethodUnspecified
        case auto
        case exact
        case approx
        case hist
        case other(String)
    }
}
