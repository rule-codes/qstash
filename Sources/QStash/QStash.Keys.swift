public import HTTP
public import HTTP_Router_Interface
public import Interface

extension QStash {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            func get() async throws(QStash.Failure) -> QStash.Signature.Keys
        }
    }
}

extension QStash.Keys: HTTP.Interface {}
