public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import Google_Bigquery_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleBigqueryContracts.API.Projects.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Models: Models.Interface, Sendable {
        public protocol Interface {
            func get(
                projectId: String,
                datasetId: String,
                modelId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Models.Request.GetQuery
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Model
            func update(
                projectId: String,
                datasetId: String,
                modelId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Models.Request.UpdateQuery,
                _ request: GoogleBigqueryContracts.API.Projects.Datasets.Models.Request.Update
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.Model
            func delete(projectId: String, datasetId: String, modelId: String) async throws(Google.Bigquery.Failure)
            func list(
                projectId: String,
                datasetId: String,
                _ query: GoogleBigqueryContracts.API.Projects.Datasets.Models.Request.ListQuery
            ) async throws(Google.Bigquery.Failure) -> Google.Bigquery.ListModelsResponse
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Models: HTTP.Interface {}

extension GoogleBigqueryContracts.API.Projects.Datasets.Models.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "models"
        \.modelId
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Models.Request.GetQuery.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Models.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "models"
        \.modelId
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Models.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleBigqueryContracts.API.Projects.Datasets.Models.Request.Update.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Models.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "models"
        \.modelId
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Models.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bigquery/v2/projects"
        \.projectId
        "datasets"
        \.datasetId
        "models"
        HTTP.Query.form(GoogleBigqueryContracts.API.Projects.Datasets.Models.Request.ListQuery.self)
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Models {
    public enum Request {}
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Models.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("bestTrialId")
        public var bestTrialId: Coder::Coder.Text<Int64>?
        @Named("creationTime")
        public var creationTime: Coder::Coder.Text<Int64>?
        @Named("defaultTrialId")
        public var defaultTrialId: Coder::Coder.Text<Int64>?
        public var description: String?
        @Named("encryptionConfiguration")
        public var encryptionConfiguration: Google.Bigquery.EncryptionConfiguration?
        public var etag: String?
        @Named("expirationTime")
        public var expirationTime: Coder::Coder.Text<Int64>?
        @Named("featureColumns")
        public var featureColumns: [Google.Bigquery.StandardSqlField]?
        @Named("friendlyName")
        public var friendlyName: String?
        @Named("hparamSearchSpaces")
        public var hparamSearchSpaces: Google.Bigquery.HparamSearchSpaces?
        @Named("hparamTrials")
        public var hparamTrials: [Google.Bigquery.HparamTuningTrial]?
        @Named("labelColumns")
        public var labelColumns: [Google.Bigquery.StandardSqlField]?
        public var labels: [String: String]?
        @Named("lastModifiedTime")
        public var lastModifiedTime: Coder::Coder.Text<Int64>?
        public var location: String?
        @Named("modelReference")
        public var modelReference: Google.Bigquery.ModelReference?
        @Named("modelType")
        public var modelType: GoogleBigqueryContracts.API.Projects.Datasets.Models.Request.Update.ModelType?
        @Named("optimalTrialIds")
        public var optimalTrialIds: [Coder::Coder.Text<Int64>]?
        @Named("remoteModelInfo")
        public var remoteModelInfo: Google.Bigquery.RemoteModelInfo?
        @Named("trainingRuns")
        public var trainingRuns: [Google.Bigquery.TrainingRun]?
        @Named("transformColumns")
        public var transformColumns: [Google.Bigquery.TransformColumn]?

        @inline(never)
        public init(
            bestTrialId: Coder::Coder.Text<Int64>? = nil,
            creationTime: Coder::Coder.Text<Int64>? = nil,
            defaultTrialId: Coder::Coder.Text<Int64>? = nil,
            description: String? = nil,
            encryptionConfiguration: Google.Bigquery.EncryptionConfiguration? = nil,
            etag: String? = nil,
            expirationTime: Coder::Coder.Text<Int64>? = nil,
            featureColumns: [Google.Bigquery.StandardSqlField]? = nil,
            friendlyName: String? = nil,
            hparamSearchSpaces: Google.Bigquery.HparamSearchSpaces? = nil,
            hparamTrials: [Google.Bigquery.HparamTuningTrial]? = nil,
            labelColumns: [Google.Bigquery.StandardSqlField]? = nil,
            labels: [String: String]? = nil,
            lastModifiedTime: Coder::Coder.Text<Int64>? = nil,
            location: String? = nil,
            modelReference: Google.Bigquery.ModelReference? = nil,
            modelType: GoogleBigqueryContracts.API.Projects.Datasets.Models.Request.Update.ModelType? = nil,
            optimalTrialIds: [Coder::Coder.Text<Int64>]? = nil,
            remoteModelInfo: Google.Bigquery.RemoteModelInfo? = nil,
            trainingRuns: [Google.Bigquery.TrainingRun]? = nil,
            transformColumns: [Google.Bigquery.TransformColumn]? = nil
        ) {
            self.bestTrialId = bestTrialId
            self.creationTime = creationTime
            self.defaultTrialId = defaultTrialId
            self.description = description
            self.encryptionConfiguration = encryptionConfiguration
            self.etag = etag
            self.expirationTime = expirationTime
            self.featureColumns = featureColumns
            self.friendlyName = friendlyName
            self.hparamSearchSpaces = hparamSearchSpaces
            self.hparamTrials = hparamTrials
            self.labelColumns = labelColumns
            self.labels = labels
            self.lastModifiedTime = lastModifiedTime
            self.location = location
            self.modelReference = modelReference
            self.modelType = modelType
            self.optimalTrialIds = optimalTrialIds
            self.remoteModelInfo = remoteModelInfo
            self.trainingRuns = trainingRuns
            self.transformColumns = transformColumns
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("maxResults")
        public var maxResults: UInt32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(maxResults: UInt32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Datasets.Models.Request.Update.ModelType {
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

extension GoogleBigqueryContracts.API.Projects.Datasets.Models.Request.Update {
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
