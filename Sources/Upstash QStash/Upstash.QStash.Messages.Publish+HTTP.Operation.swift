public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Upstash

extension Upstash.QStash.Messages.Publish: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "v2/publish"
        HTTP.Target.Rest<Upstash.QStash.Destination>()
        HTTP.Header.Field<HTTP.Router.Request, Upstash.QStash.Method>.Optional(.init(unchecked: "Upstash-Method"))
        HTTP.Header.Field<HTTP.Router.Request, Upstash.QStash.Retries>.Optional(.init(unchecked: "Upstash-Retries"))
        HTTP.Header.Field<HTTP.Router.Request, Upstash.QStash.Delay>.Optional(.init(unchecked: "Upstash-Delay"))
        HTTP.Header.Field<HTTP.Router.Request, Upstash.QStash.Moment>.Optional(.init(unchecked: "Upstash-Not-Before"))
        HTTP.Header.Field<HTTP.Router.Request, Upstash.QStash.Media>.Optional(.contentType)
        HTTP.Header.Fields(prefixed: "Upstash-Forward-")
        HTTP.Header.Fields(prefixed: "Upstash-")
        HTTP.Body.Bytes()
    }
}
