public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleBigqueryContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resumable: Resumable.Interface, Sendable {
        public protocol Interface {
            var jobs: GoogleBigqueryContracts.API.Projects.Resumable.Jobs { get }
        }
    }
}

extension GoogleBigqueryContracts.API.Projects.Resumable: HTTP.Interface {}
