public import Upstash
extension Upstash.QStash {
    @frozen public struct Retries: Hashable, Sendable {
        public let count: Swift.Int

        public init?(_ count: Swift.Int) {
            guard count >= 0 else { return nil }
            self.count = count
        }
    }
}

extension Upstash.QStash.Retries: LosslessStringConvertible {
    public init?(_ description: Swift.String) {
        guard let number = Swift.Int(description) else { return nil }
        self.init(number)
    }

    public var description: Swift.String { Swift.String(count) }
}
