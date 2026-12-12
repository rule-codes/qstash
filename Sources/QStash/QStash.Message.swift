public import Cardinal
import Coder_Macros
public import JSON
public import JSON_Macros

extension QStash {
    @Coded(nulls: .omitted)
    @frozen public struct Message: JSON.Coded, Hashable, Sendable {
        @Named("messageId") public var id: QStash.Message.ID
        @Named("url") public var destination: QStash.Destination
        public var method: Swift.String
        public var header: [Swift.String: [Swift.String]]
        public var body: Swift.String?
        @Named("bodyBase64") public var base64: Swift.String?
        public var maxRetries: Cardinal
        public var notBefore: Swift.Int64
        public var createdAt: Swift.Int64

        public init(
            id: QStash.Message.ID,
            destination: QStash.Destination,
            method: Swift.String,
            header: [Swift.String: [Swift.String]] = [:],
            body: Swift.String? = nil,
            base64: Swift.String? = nil,
            maxRetries: Cardinal,
            notBefore: Swift.Int64,
            createdAt: Swift.Int64
        ) {
            self.id = id
            self.destination = destination
            self.method = method
            self.header = header
            self.body = body
            self.base64 = base64
            self.maxRetries = maxRetries
            self.notBefore = notBefore
            self.createdAt = createdAt
        }
    }
}
