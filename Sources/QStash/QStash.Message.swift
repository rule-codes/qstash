public import JSON
public import JSON_Macros

extension QStash {
    @Coded(nulls: .omitted)
    @frozen public struct Message: JSON.Coded, Hashable, Sendable {
        public var messageId: QStash.Message.ID
        public var url: Swift.String
        public var method: Swift.String
        public var header: [Swift.String: [Swift.String]]
        public var body: Swift.String?
        public var bodyBase64: Swift.String?
        public var maxRetries: Swift.Int
        public var notBefore: Swift.Int64
        public var createdAt: Swift.Int64

        public init(
            messageId: QStash.Message.ID,
            url: Swift.String,
            method: Swift.String,
            header: [Swift.String: [Swift.String]] = [:],
            body: Swift.String? = nil,
            bodyBase64: Swift.String? = nil,
            maxRetries: Swift.Int,
            notBefore: Swift.Int64,
            createdAt: Swift.Int64
        ) {
            self.messageId = messageId
            self.url = url
            self.method = method
            self.header = header
            self.body = body
            self.bodyBase64 = bodyBase64
            self.maxRetries = maxRetries
            self.notBefore = notBefore
            self.createdAt = createdAt
        }
    }
}
