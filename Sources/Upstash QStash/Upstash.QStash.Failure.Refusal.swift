import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON
public import Upstash

extension Upstash.QStash.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Upstash.QStash.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response

    public typealias Output = Upstash.QStash.Failure

    public typealias Buffer = HTTP.Router.Response

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Upstash.QStash.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        let stated: Upstash.QStash.Error?
        do throws(JSON.Error) {
            stated = try input.content.map { content throws(JSON.Error) in try Upstash.QStash.Error.coder.parse(content.span) }
        } catch {
            stated = nil
        }
        input.content = nil
        return .refused(stated, input.status)
    }

    public func serialize(_ output: Upstash.QStash.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let error, let status) = output else { throw .unprintable }
        buffer.status = status
        buffer.headers.remove(.contentType)
        guard let error else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Upstash.QStash.Error.coder.serialize(error, into: &text)
        } catch {
            throw .unprintable
        }
        buffer.headers.append(HTTP.Field(name: .contentType, value: .init(unchecked: "application/json")))
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}
