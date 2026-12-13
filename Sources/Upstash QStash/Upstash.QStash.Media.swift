public import Upstash
extension Upstash.QStash {
    @frozen public struct Media: RawRepresentable, Hashable, Sendable {
        public let rawValue: Swift.String

        public init(rawValue: Swift.String) {
            self.rawValue = rawValue
        }
    }
}

extension Upstash.QStash.Media: LosslessStringConvertible {
    public init?(_ description: Swift.String) {
        guard !description.isEmpty else { return nil }
        self.init(rawValue: description)
    }

    public var description: Swift.String { rawValue }
}

extension Upstash.QStash.Media: ExpressibleByStringLiteral {
    public init(stringLiteral value: Swift.String) {
        self.init(rawValue: value)
    }
}
