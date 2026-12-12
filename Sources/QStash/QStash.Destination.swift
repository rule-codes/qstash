public import JSON

extension QStash {
    @frozen public struct Destination: RawRepresentable, Hashable, Sendable {
        public let rawValue: Swift.String

        public init(rawValue: Swift.String) {
            self.rawValue = rawValue
        }
    }
}

extension QStash.Destination: LosslessStringConvertible {
    public init?(_ description: Swift.String) {
        guard !description.isEmpty else { return nil }
        self.init(rawValue: description)
    }

    public var description: Swift.String { rawValue }
}

extension QStash.Destination: ExpressibleByStringLiteral {
    public init(stringLiteral value: Swift.String) {
        self.init(rawValue: value)
    }
}

extension QStash.Destination: JSON.Coded {}
