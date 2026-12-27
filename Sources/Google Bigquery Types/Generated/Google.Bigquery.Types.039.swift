public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Bigquery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloneDefinition: Hashable, Sendable, JSON.Coded {
        @Named("baseTableReference")
        public var baseTableReference: Google.Bigquery.TableReference?
        @Named("cloneTime")
        public var cloneTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(baseTableReference: Google.Bigquery.TableReference? = nil, cloneTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.baseTableReference = baseTableReference
            self.cloneTime = cloneTime
        }
    }
}
