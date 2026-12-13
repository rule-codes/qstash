public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Upstash

extension Upstash.QStash.Messages.Get: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "v2/messages"
        \.id
    }
}
