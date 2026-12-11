public import JSON

extension QStash.Message {
    @frozen public struct ID: RawRepresentable, Hashable, Sendable {
        public let rawValue: Swift.String

        public init(rawValue: Swift.String) {
            self.rawValue = rawValue
        }
    }
}

extension QStash.Message.ID: LosslessStringConvertible {
    public init(_ description: Swift.String) {
        self.init(rawValue: description)
    }

    public var description: Swift.String { rawValue }
}

extension QStash.Message.ID: ExpressibleByStringLiteral {
    public init(stringLiteral value: Swift.String) {
        self.init(rawValue: value)
    }
}

extension QStash.Message.ID: JSON.Coded {}
