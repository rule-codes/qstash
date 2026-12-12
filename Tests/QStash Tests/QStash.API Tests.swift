import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Interface
import JSON
import QStash
import Testing

@Suite
struct `QStash.API Tests` {

    static func bytes(_ text: String) -> [Byte] { Array(text.utf8).map { Byte(bitPattern: $0) } }

    static func field(_ name: String, _ value: String) -> HTTP.Field {
        HTTP.Field(name: .init(unchecked: name), value: .init(unchecked: value))
    }

    static func published() throws -> HTTP.Router.Request {
        var request = HTTP.Router.Request(
            method: .post,
            target: try HTTP.Target("/v2/publish/https://example.com/hook?a=b"),
            content: bytes(#"{"hello":"world"}"#)
        )
        request.headers.append(field("Authorization", "Bearer token"))
        request.headers.append(field("Content-Type", "application/json"))
        request.headers.append(field("Upstash-Method", "POST"))
        request.headers.append(field("Upstash-Retries", "2"))
        request.headers.append(field("Upstash-Delay", "1h30m"))
        request.headers.append(field("Upstash-Forward-X-Customer", "c1"))
        request.headers.append(field("Upstash-Telemetry-Sdk", "upstash-qstash-js@2"))
        request.headers.append(field("Upstash-Callback", "https://example.com/done"))
        return request
    }

    static let call = QStash.API.Call.messages(
        .publish(
            destination: "https://example.com/hook?a=b",
            method: .post,
            retries: QStash.Retries(2),
            delay: QStash.Delay(seconds: 5400),
            notBefore: nil,
            type: "application/json",
            forward: [field("X-Customer", "c1")],
            options: [field("Telemetry-Sdk", "upstash-qstash-js@2"), field("Callback", "https://example.com/done")],
            body: bytes(#"{"hello":"world"}"#)
        )
    )

    @Test
    func `a publish as the SDK prints it is read as one call`() throws {
        #expect(try QStash.API.router.call(for: Self.published()) == Self.call)
    }

    @Test
    func `a call is printed and read back as the same call`() throws {
        #expect(try HTTP.Law.reads(Self.call, with: QStash.API.router))
        #expect(try HTTP.Law.reads(QStash.API.Call.messages(.get(id: "msg_1")), with: QStash.API.router))
        #expect(try HTTP.Law.reads(QStash.API.Call.messages(.cancel(id: "msg_1")), with: QStash.API.router))
        let request = try QStash.API.router.request(for: Self.call)
        #expect(request.target.reference == "/v2/publish/https://example.com/hook?a=b")
        #expect(try QStash.API.router.request(for: .messages(.cancel(id: "msg_1"))).method == .delete)
    }

    @Test
    func `a delay is a sum of parts, and a part without a unit is none`() {
        #expect(QStash.Delay("50s")?.seconds == 50)
        #expect(QStash.Delay("1d10h30m")?.seconds == 124_200)
        #expect(QStash.Delay("10") == nil)
        #expect(QStash.Delay("") == nil)
        #expect(QStash.Delay("5x") == nil)
    }

    @Test
    func `a client over an answer gets what the implementation gives, a refusal with its status included`() async throws {
        let implementation = QStash.API(
            messages: QStash.Messages(
                publish: { _ throws(QStash.Failure) in QStash.Published(messageId: "msg_1") },
                get: { input throws(QStash.Failure) in
                    guard input.id == "msg_1" else { throw .refused(QStash.Error(error: "message not found"), .notFound) }
                    return QStash.Message(
                        id: "msg_1",
                        destination: "https://example.com/hook",
                        method: "POST",
                        header: ["X-Customer": ["c1"]],
                        body: "{}",
                        maxRetries: 3,
                        notBefore: 1000,
                        createdAt: 1000
                    )
                },
                cancel: { _ throws(QStash.Failure) in QStash.Cancelled() }
            ),
            keys: QStash.Keys(get: { _ throws(QStash.Failure) in QStash.Signature.Keys(current: "sig_a", next: "sig_b") })
        )
        let client = QStash.API(sending: QStash.API.served(implementation))
        #expect(try await client.messages.get(id: "msg_1").header == ["X-Customer": ["c1"]])
        #expect(try await client.messages.cancel(id: "msg_1") == QStash.Cancelled(cancelled: 1))
        await #expect(throws: QStash.Failure.refused(QStash.Error(error: "message not found"), .notFound)) {
            try await client.messages.get(id: "msg_2")
        }
        #expect(try await client.keys.get() == QStash.Signature.Keys(current: "sig_a", next: "sig_b"))
        #expect(try QStash.API.router.request(for: .keys(.get())).target.reference == "/v2/keys")
        let response = await QStash.API.served(implementation)(try Self.published())
        #expect(response.status == .ok)
        #expect(response.content == Self.bytes(#"{"messageId":"msg_1"}"#))
        let got = await QStash.API.served(implementation)(try QStash.API.router.request(for: .messages(.get(id: "msg_1"))))
        let text = String(decoding: (got.content ?? []).map(\.bitPattern), as: UTF8.self)
        #expect(text.contains(#""messageId":"msg_1""#))
        #expect(text.contains(#""url":"https://example.com/hook""#))
        #expect(text.contains(#""maxRetries":3"#))
    }
}
