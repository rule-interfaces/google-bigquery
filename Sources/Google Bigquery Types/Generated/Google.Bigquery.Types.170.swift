public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlStatistics: Hashable, Sendable, JSON.Coded {
        @Named("hparamTrials")
        public var hparamTrials: [Google.Bigquery.HparamTuningTrial]?
        @Named("iterationResults")
        public var iterationResults: [Google.Bigquery.IterationResult]?
        @Named("maxIterations")
        public var maxIterations: Coder::Coder.Text<Int64>?
        @Named("modelType")
        public var modelType: Google.Bigquery.MlStatistics.ModelType?
        @Named("trainingType")
        public var trainingType: Google.Bigquery.MlStatistics.TrainingType?

        public init(
            hparamTrials: [Google.Bigquery.HparamTuningTrial]? = nil,
            iterationResults: [Google.Bigquery.IterationResult]? = nil,
            maxIterations: Coder::Coder.Text<Int64>? = nil,
            modelType: Google.Bigquery.MlStatistics.ModelType? = nil,
            trainingType: Google.Bigquery.MlStatistics.TrainingType? = nil
        ) {
            self.hparamTrials = hparamTrials
            self.iterationResults = iterationResults
            self.maxIterations = maxIterations
            self.modelType = modelType
            self.trainingType = trainingType
        }
    }
}

extension Google.Bigquery.MlStatistics.ModelType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MODEL_TYPE_UNSPECIFIED": .modelTypeUnspecified
            case "LINEAR_REGRESSION": .linearRegression
            case "LOGISTIC_REGRESSION": .logisticRegression
            case "KMEANS": .kmeans
            case "MATRIX_FACTORIZATION": .matrixFactorization
            case "DNN_CLASSIFIER": .dnnClassifier
            case "TENSORFLOW": .tensorflow
            case "DNN_REGRESSOR": .dnnRegressor
            case "XGBOOST": .xgboost
            case "BOOSTED_TREE_REGRESSOR": .boostedTreeRegressor
            case "BOOSTED_TREE_CLASSIFIER": .boostedTreeClassifier
            case "ARIMA": .arima
            case "AUTOML_REGRESSOR": .automlRegressor
            case "AUTOML_CLASSIFIER": .automlClassifier
            case "PCA": .pca
            case "DNN_LINEAR_COMBINED_CLASSIFIER": .dnnLinearCombinedClassifier
            case "DNN_LINEAR_COMBINED_REGRESSOR": .dnnLinearCombinedRegressor
            case "AUTOENCODER": .autoencoder
            case "ARIMA_PLUS": .arimaPlus
            case "ARIMA_PLUS_XREG": .arimaPlusXreg
            case "RANDOM_FOREST_REGRESSOR": .randomForestRegressor
            case "RANDOM_FOREST_CLASSIFIER": .randomForestClassifier
            case "TENSORFLOW_LITE": .tensorflowLite
            case "ONNX": .onnx
            case "TRANSFORM_ONLY": .transformOnly
            case "CONTRIBUTION_ANALYSIS": .contributionAnalysis
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .modelTypeUnspecified: "MODEL_TYPE_UNSPECIFIED"
        case .linearRegression: "LINEAR_REGRESSION"
        case .logisticRegression: "LOGISTIC_REGRESSION"
        case .kmeans: "KMEANS"
        case .matrixFactorization: "MATRIX_FACTORIZATION"
        case .dnnClassifier: "DNN_CLASSIFIER"
        case .tensorflow: "TENSORFLOW"
        case .dnnRegressor: "DNN_REGRESSOR"
        case .xgboost: "XGBOOST"
        case .boostedTreeRegressor: "BOOSTED_TREE_REGRESSOR"
        case .boostedTreeClassifier: "BOOSTED_TREE_CLASSIFIER"
        case .arima: "ARIMA"
        case .automlRegressor: "AUTOML_REGRESSOR"
        case .automlClassifier: "AUTOML_CLASSIFIER"
        case .pca: "PCA"
        case .dnnLinearCombinedClassifier: "DNN_LINEAR_COMBINED_CLASSIFIER"
        case .dnnLinearCombinedRegressor: "DNN_LINEAR_COMBINED_REGRESSOR"
        case .autoencoder: "AUTOENCODER"
        case .arimaPlus: "ARIMA_PLUS"
        case .arimaPlusXreg: "ARIMA_PLUS_XREG"
        case .randomForestRegressor: "RANDOM_FOREST_REGRESSOR"
        case .randomForestClassifier: "RANDOM_FOREST_CLASSIFIER"
        case .tensorflowLite: "TENSORFLOW_LITE"
        case .onnx: "ONNX"
        case .transformOnly: "TRANSFORM_ONLY"
        case .contributionAnalysis: "CONTRIBUTION_ANALYSIS"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.MlStatistics.TrainingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TRAINING_TYPE_UNSPECIFIED": .trainingTypeUnspecified
            case "SINGLE_TRAINING": .singleTraining
            case "HPARAM_TUNING": .hparamTuning
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trainingTypeUnspecified: "TRAINING_TYPE_UNSPECIFIED"
        case .singleTraining: "SINGLE_TRAINING"
        case .hparamTuning: "HPARAM_TUNING"
        case .other(let value): value
        }
    }
}

extension Google.Bigquery.MlStatistics {
    public enum ModelType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case modelTypeUnspecified
        case linearRegression
        case logisticRegression
        case kmeans
        case matrixFactorization
        case dnnClassifier
        case tensorflow
        case dnnRegressor
        case xgboost
        case boostedTreeRegressor
        case boostedTreeClassifier
        case arima
        case automlRegressor
        case automlClassifier
        case pca
        case dnnLinearCombinedClassifier
        case dnnLinearCombinedRegressor
        case autoencoder
        case arimaPlus
        case arimaPlusXreg
        case randomForestRegressor
        case randomForestClassifier
        case tensorflowLite
        case onnx
        case transformOnly
        case contributionAnalysis
        case other(String)
    }
}

extension Google.Bigquery.MlStatistics {
    public enum TrainingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trainingTypeUnspecified
        case singleTraining
        case hparamTuning
        case other(String)
    }
}
