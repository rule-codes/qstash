public import Byte
public import JSON
public import JSON_Macros

extension QStash.Signature {
    @Coded(nulls: .omitted)
    @frozen public struct Claims: JSON.Coded, Hashable, Sendable {
        public var iss: Swift.String
        public var sub: Swift.String
        public var exp: Swift.Int64
        public var nbf: Swift.Int64
        public var iat: Swift.Int64
        public var jti: Swift.String
        public var body: Swift.String

        public init(
            iss: Swift.String,
            sub: Swift.String,
            exp: Swift.Int64,
            nbf: Swift.Int64,
            iat: Swift.Int64,
            jti: Swift.String,
            body: Swift.String
        ) {
            self.iss = iss
            self.sub = sub
            self.exp = exp
            self.nbf = nbf
            self.iat = iat
            self.jti = jti
            self.body = body
        }
    }
}

extension QStash.Signature.Claims {
    /// The seconds a signature is valid from the moment it is made.
    public static let validity: Swift.Int64 = 300

    /// The claims QStash signs for one delivery of `body` to `destination`, made at `moment` in seconds since 1970.
    public init(destination: Swift.String, body: [Byte], moment: Swift.Int64, id: Swift.String) {
        self.init(
            iss: "Upstash",
            sub: destination,
            exp: moment + Self.validity,
            nbf: moment,
            iat: moment,
            jti: id,
            body: QStash.Signature.digest(of: body)
        )
    }
}
