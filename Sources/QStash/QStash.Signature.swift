import ASCII
public import Byte
import FIPS_180_4
import IETF_RFC_2104
import IETF_RFC_4648
import IETF_RFC_7519
import JSON

extension QStash {
    /// The value of `Upstash-Signature`: a JSON Web Token signed with HMAC-SHA-256 under one signing key.
    @frozen public struct Signature: Hashable, Sendable {
        public let token: Swift.String

        /// Signs `claims` with `key`. Nil when the claims cannot be printed as JSON.
        public init?(_ claims: QStash.Signature.Claims, key: QStash.Signature.Key) {
            var payload: [UInt8] = []
            do throws(JSON.Error) {
                try QStash.Signature.Claims.coder.serialize(claims, into: &payload)
            } catch {
                return nil
            }
            let header = Array(#"{"alg":"HS256","typ":"JWT"}"#.utf8).map(Byte.init(bitPattern:))
            let content = payload.map(Byte.init(bitPattern:))
            do throws(IETF.RFC.`7519`.JWT.Error) {
                let unsigned = try IETF.RFC.`7519`.JWT(header: header, payload: content, signature: [])
                let code = IETF.RFC.`2104`.HMAC(.sha256)
                    .code(for: unsigned.signingInput.map(\.underlying), key: Array(key.description.utf8))
                let signed = try IETF.RFC.`7519`.JWT(header: header, payload: content, signature: code.map(Byte.init(bitPattern:)))
                self.token = signed.description
            } catch {
                return nil
            }
        }
    }
}

extension QStash.Signature {
    /// The `body` claim of `bytes`: their SHA-256 digest as Base64url text without padding.
    public static func digest(of bytes: [Byte]) -> Swift.String {
        let digest = NIST.FIPS.`180`.`4`.SHA256.digest(bytes).bytes
        return Swift.String(decoding: IETF.RFC.`4648`.Base64.URL.encode(digest).map(\.byte.underlying), as: UTF8.self)
    }
}
