public import Upstash
extension Upstash.QStash {
    @frozen public struct Moment: Hashable, Sendable {
        public let seconds: Swift.Int

        public init?(_ seconds: Swift.Int) {
            guard seconds >= 0 else { return nil }
            self.seconds = seconds
        }
    }
}

extension Upstash.QStash.Moment: LosslessStringConvertible {
    public init?(_ description: Swift.String) {
        guard let number = Swift.Int(description) else { return nil }
        self.init(number)
    }

    public var description: Swift.String { Swift.String(seconds) }
}
