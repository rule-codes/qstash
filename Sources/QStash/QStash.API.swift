public import HTTP
public import HTTP_Router_Interface
public import Interface

extension QStash {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var messages: QStash.Messages { get }
        }
    }
}

extension QStash.API: HTTP.Interface {}
