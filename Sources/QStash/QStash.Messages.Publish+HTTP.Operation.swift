public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension QStash.Messages.Publish: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "v2/publish"
        HTTP.Target.Rest<QStash.Destination>()
        HTTP.Header.Field<QStash.Method>.Optional(.init(unchecked: "Upstash-Method"))
        HTTP.Header.Field<QStash.Retries>.Optional(.init(unchecked: "Upstash-Retries"))
        HTTP.Header.Field<QStash.Delay>.Optional(.init(unchecked: "Upstash-Delay"))
        HTTP.Header.Field<QStash.Moment>.Optional(.init(unchecked: "Upstash-Not-Before"))
        HTTP.Header.Field<QStash.Media>.Optional(.contentType)
        HTTP.Header.Fields(prefixed: "Upstash-Forward-")
        HTTP.Header.Fields(prefixed: "Upstash-")
        HTTP.Body.Bytes()
    }
}
