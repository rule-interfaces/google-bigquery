public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleBigqueryContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var projects: GoogleBigqueryContracts.API.Projects { get }
        }
    }
}

extension GoogleBigqueryContracts.API: HTTP.Interface {}
