# upstash-qstash

Use this package when a program talks to the QStash API of Upstash, or answers it, and you want each call as one typed value. The product `Upstash QStash` holds `Upstash.QStash`; the namespace `Upstash` comes from the package upstash. `Upstash.QStash.API` is the root of the interfaces. Its `messages` is the contract `Upstash.QStash.Messages` with `publish`, `get` and `cancel`; its `keys` is `Upstash.QStash.Keys` with `get`. `Upstash.QStash.Signature` makes the value of `Upstash-Signature` that a receiver verifies. A call is one value, such as `.messages(.get(id: "msg_1"))`, and `Upstash.QStash.API.router` prints it as a request and reads the request back. The declaration follows the specification Upstash publishes at https://upstash.com/docs/qstash/openapi.yaml and the requests its TypeScript SDK prints. This package is not made or endorsed by Upstash.

## What is declared

- `publish` is `POST /v2/publish/` followed by the destination as it is, with its query: `/v2/publish/https://example.com/hook?a=b`. The fields `Upstash-Method`, `Upstash-Retries`, `Upstash-Delay`, `Upstash-Not-Before` and `Content-Type` are each one typed parameter. `forward` holds every `Upstash-Forward-` field without that prefix. `options` holds every other `Upstash-` field without `Upstash-`, as it was sent: a callback, a deduplication id, the SDK's telemetry. The body is its bytes, whatever its media type. The output is `Upstash.QStash.Published`.
- `get` is `GET /v2/messages/{id}` and gives a `Upstash.QStash.Message`. `cancel` is `DELETE /v2/messages/{id}` and gives `Upstash.QStash.Cancelled`.
- `keys.get` is `GET /v2/keys` and gives `Upstash.QStash.Signature.Keys`, the current and the next signing key.
- `Upstash.QStash.Signature(claims, key:)` is a JSON Web Token signed with HMAC-SHA-256 under the key's UTF-8 bytes. `Upstash.QStash.Signature.Claims(destination:body:moment:id:)` gives QStash's claims: the issuer `Upstash`, the destination as the subject, valid for 300 seconds from the moment, and the body's SHA-256 digest as Base64url text.
- `Upstash.QStash.Failure` is the vendor's failure: a response with a status from 400 to 599 is `refused` with QStash's `{"error": "…"}` and the status; a refusal with another body keeps its status.

## Laws

- A publish that the SDK prints is read as one call, and every call is printed and read back as the same call.
- `Upstash.QStash.Delay` reads a sum of parts with the units `s`, `m`, `h` and `d` (`1d10h30m`) and prints its seconds (`124200s`). A number without a unit is no delay.
- `Upstash.QStash.Method` reads its name whatever its case.
- A token is the one `openssl dgst -sha256 -hmac` gives for the same header, claims and key.
- A client over an answer gets what the implementation gives: `Upstash.QStash.API(sending: Upstash.QStash.API.served(implementation))`, with `served` in `Upstash.QStash`.

## Limits

- Four of the operations in the specification are declared. Batch, enqueue, queues, schedules, URL groups, the dead letter queue, flow control, the rotation of signing keys and logs are not; a request for one is answered with 404.
- The authorization is not part of a call: a client adds its bearer token to each request, and an answerer knows who asks before it answers.
- The specification gives 202 for a cancel; an answer from this declaration writes 200. The SDK does not read the status apart from success.
- A typed field that cannot be read, such as `Upstash-Delay: 10` without a unit, makes the request no publish: the router gives a mismatch, and an answer writes 404 where QStash gives 400.
- The package makes a signature and does not verify one.
- No kept test runs an answer against the SDK itself.
