public import JSON
public import JSON_Macros

extension QStash {
    @Coded(nulls: .omitted)
    @frozen public struct Published: JSON.Coded, Hashable, Sendable {
        public var messageId: QStash.Message.ID
        public var deduplicated: Swift.Bool?

        public init(messageId: QStash.Message.ID, deduplicated: Swift.Bool? = nil) {
            self.messageId = messageId
            self.deduplicated = deduplicated
        }
    }
}
