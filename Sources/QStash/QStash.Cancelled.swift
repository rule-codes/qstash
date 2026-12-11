public import JSON
public import JSON_Macros

extension QStash {
    @Coded
    @frozen public struct Cancelled: JSON.Coded, Hashable, Sendable {
        public var cancelled: Swift.Int

        public init(cancelled: Swift.Int = 1) {
            self.cancelled = cancelled
        }
    }
}
