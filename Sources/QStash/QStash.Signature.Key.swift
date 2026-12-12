public import JSON

extension QStash.Signature {
    /// One signing key, as `GET /v2/keys` gives it. Its UTF-8 bytes are the HMAC key.
    @frozen public struct Key: RawRepresentable, Hashable, Sendable {
        public let rawValue: Swift.String

        public init(rawValue: Swift.String) {
            self.rawValue = rawValue
        }
    }
}

extension QStash.Signature.Key: LosslessStringConvertible {
    public init(_ description: Swift.String) {
        self.init(rawValue: description)
    }

    public var description: Swift.String { rawValue }
}

extension QStash.Signature.Key: ExpressibleByStringLiteral {
    public init(stringLiteral value: Swift.String) {
        self.init(rawValue: value)
    }
}

extension QStash.Signature.Key: JSON.Coded {}
