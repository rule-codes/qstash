public import IETF_RFC_9110

extension QStash {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(QStash.Error?, IETF.RFC.`9110`.Status)
        case unreachable
        case unreadable
    }
}
