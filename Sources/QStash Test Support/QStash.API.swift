public import HTTP
public import HTTP_Router
import HTTP_Router_Interface
public import QStash

extension QStash.API {
    public static func served(_ api: QStash.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}
