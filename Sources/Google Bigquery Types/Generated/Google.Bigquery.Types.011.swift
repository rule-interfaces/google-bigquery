import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HparamSearchSpaces: Hashable, Sendable, JSON.Coded {
        @Named("activationFn")
        public var activationFn: Google.Bigquery.StringHparamSearchSpace?
        @Named("batchSize")
        public var batchSize: Google.Bigquery.IntHparamSearchSpace?
        @Named("boosterType")
        public var boosterType: Google.Bigquery.StringHparamSearchSpace?
        @Named("colsampleBylevel")
        public var colsampleBylevel: Google.Bigquery.DoubleHparamSearchSpace?
        @Named("colsampleBynode")
        public var colsampleBynode: Google.Bigquery.DoubleHparamSearchSpace?
        @Named("colsampleBytree")
        public var colsampleBytree: Google.Bigquery.DoubleHparamSearchSpace?
        @Named("dartNormalizeType")
        public var dartNormalizeType: Google.Bigquery.StringHparamSearchSpace?
        public var dropout: Google.Bigquery.DoubleHparamSearchSpace?
        @Named("hiddenUnits")
        public var hiddenUnits: Google.Bigquery.IntArrayHparamSearchSpace?
        @Named("l1Reg")
        public var l1Reg: Google.Bigquery.DoubleHparamSearchSpace?
        @Named("l2Reg")
        public var l2Reg: Google.Bigquery.DoubleHparamSearchSpace?
        @Named("learnRate")
        public var learnRate: Google.Bigquery.DoubleHparamSearchSpace?
        @Named("maxTreeDepth")
        public var maxTreeDepth: Google.Bigquery.IntHparamSearchSpace?
        @Named("minSplitLoss")
        public var minSplitLoss: Google.Bigquery.DoubleHparamSearchSpace?
        @Named("minTreeChildWeight")
        public var minTreeChildWeight: Google.Bigquery.IntHparamSearchSpace?
        @Named("numClusters")
        public var numClusters: Google.Bigquery.IntHparamSearchSpace?
        @Named("numFactors")
        public var numFactors: Google.Bigquery.IntHparamSearchSpace?
        @Named("numParallelTree")
        public var numParallelTree: Google.Bigquery.IntHparamSearchSpace?
        public var optimizer: Google.Bigquery.StringHparamSearchSpace?
        public var subsample: Google.Bigquery.DoubleHparamSearchSpace?
        @Named("treeMethod")
        public var treeMethod: Google.Bigquery.StringHparamSearchSpace?
        @Named("walsAlpha")
        public var walsAlpha: Google.Bigquery.DoubleHparamSearchSpace?

        @inline(never)
        public init(
            activationFn: Google.Bigquery.StringHparamSearchSpace? = nil,
            batchSize: Google.Bigquery.IntHparamSearchSpace? = nil,
            boosterType: Google.Bigquery.StringHparamSearchSpace? = nil,
            colsampleBylevel: Google.Bigquery.DoubleHparamSearchSpace? = nil,
            colsampleBynode: Google.Bigquery.DoubleHparamSearchSpace? = nil,
            colsampleBytree: Google.Bigquery.DoubleHparamSearchSpace? = nil,
            dartNormalizeType: Google.Bigquery.StringHparamSearchSpace? = nil,
            dropout: Google.Bigquery.DoubleHparamSearchSpace? = nil,
            hiddenUnits: Google.Bigquery.IntArrayHparamSearchSpace? = nil,
            l1Reg: Google.Bigquery.DoubleHparamSearchSpace? = nil,
            l2Reg: Google.Bigquery.DoubleHparamSearchSpace? = nil,
            learnRate: Google.Bigquery.DoubleHparamSearchSpace? = nil,
            maxTreeDepth: Google.Bigquery.IntHparamSearchSpace? = nil,
            minSplitLoss: Google.Bigquery.DoubleHparamSearchSpace? = nil,
            minTreeChildWeight: Google.Bigquery.IntHparamSearchSpace? = nil,
            numClusters: Google.Bigquery.IntHparamSearchSpace? = nil,
            numFactors: Google.Bigquery.IntHparamSearchSpace? = nil,
            numParallelTree: Google.Bigquery.IntHparamSearchSpace? = nil,
            optimizer: Google.Bigquery.StringHparamSearchSpace? = nil,
            subsample: Google.Bigquery.DoubleHparamSearchSpace? = nil,
            treeMethod: Google.Bigquery.StringHparamSearchSpace? = nil,
            walsAlpha: Google.Bigquery.DoubleHparamSearchSpace? = nil
        ) {
            self.activationFn = activationFn
            self.batchSize = batchSize
            self.boosterType = boosterType
            self.colsampleBylevel = colsampleBylevel
            self.colsampleBynode = colsampleBynode
            self.colsampleBytree = colsampleBytree
            self.dartNormalizeType = dartNormalizeType
            self.dropout = dropout
            self.hiddenUnits = hiddenUnits
            self.l1Reg = l1Reg
            self.l2Reg = l2Reg
            self.learnRate = learnRate
            self.maxTreeDepth = maxTreeDepth
            self.minSplitLoss = minSplitLoss
            self.minTreeChildWeight = minTreeChildWeight
            self.numClusters = numClusters
            self.numFactors = numFactors
            self.numParallelTree = numParallelTree
            self.optimizer = optimizer
            self.subsample = subsample
            self.treeMethod = treeMethod
            self.walsAlpha = walsAlpha
        }
    }
}
