public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import Interface

extension QStash {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var messages: QStash.Messages { get }
            var keys: QStash.Keys { get }
        }
    }
}

extension QStash.API: HTTP.Interface {}

extension QStash.API {
    public static func served(_ api: QStash.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}
