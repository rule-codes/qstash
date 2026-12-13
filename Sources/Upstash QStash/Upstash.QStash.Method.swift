public import Upstash
extension Upstash.QStash {
    @frozen public enum Method: Swift.String, Hashable, Sendable, CaseIterable {
        case get = "GET"
        case post = "POST"
        case put = "PUT"
        case patch = "PATCH"
        case delete = "DELETE"
    }
}

extension Upstash.QStash.Method: LosslessStringConvertible {
    public init?(_ description: Swift.String) {
        self.init(rawValue: description.uppercased())
    }

    public var description: Swift.String { rawValue }
}
