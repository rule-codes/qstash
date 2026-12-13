public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Upstash

extension Upstash.QStash {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Upstash.QStash.Failure) -> Upstash.QStash.Signature.Keys
        }
    }
}

extension Upstash.QStash.Keys: HTTP.Interface {}
