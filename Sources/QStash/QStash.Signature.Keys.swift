public import JSON
public import JSON_Macros

extension QStash.Signature {
    /// The two keys of an account: deliveries are signed with `current`; `next` is the key after a rotation.
    @Coded(nulls: .omitted)
    @frozen public struct Keys: JSON.Coded, Hashable, Sendable {
        public var current: QStash.Signature.Key
        public var next: QStash.Signature.Key

        public init(current: QStash.Signature.Key, next: QStash.Signature.Key) {
            self.current = current
            self.next = next
        }
    }
}
