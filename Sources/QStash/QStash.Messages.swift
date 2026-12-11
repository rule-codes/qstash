public import Byte
public import HTTP
public import HTTP_Router_Interface
public import IETF_RFC_9110
public import Interface

extension QStash {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            func publish(
                destination: QStash.Destination,
                method: QStash.Method?,
                retries: QStash.Retries?,
                delay: QStash.Delay?,
                notBefore: QStash.Moment?,
                type: QStash.Media?,
                forward: [HTTP.Field],
                options: [HTTP.Field],
                body: [Byte]
            ) async throws(QStash.Failure) -> QStash.Published

            func get(id: QStash.Message.ID) async throws(QStash.Failure) -> QStash.Message

            func cancel(id: QStash.Message.ID) async throws(QStash.Failure) -> QStash.Cancelled
        }
    }
}

extension QStash.Messages: HTTP.Interface {}
