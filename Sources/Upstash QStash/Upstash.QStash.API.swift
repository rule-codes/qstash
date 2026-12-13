public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import Interface
public import Upstash

extension Upstash.QStash {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var messages: Upstash.QStash.Messages { get }
            var keys: Upstash.QStash.Keys { get }
        }
    }
}

extension Upstash.QStash.API: HTTP.Interface {}

extension Upstash.QStash.API {
    public static func served(_ api: Upstash.QStash.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}
