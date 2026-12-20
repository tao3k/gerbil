<!-- © Gerbil contributors -->
# Resolver Interfaces

`:std/ensemble/host/resolver/interface` defines resolver configuration, local result
values, the Host integration contract, and the resolver actor contract. It
does not construct or start a resolver.

## Exports

`ResolverConfig` has a `defobject-untaint` method for format/serde readers,
including recursive validation of its `AddressBookLimits`. Normalization still
checks semantic and cross-field policy constraints.

| Export | Reference |
| --- | --- |
| `ResolutionResult` | [ResolutionResult](#resolutionresult) |
| `ResolverConfig` | [ResolverConfig](#resolverconfig) |
| `actor:/ensemble/resolver` | [Resolver actor name](#resolver-actor-name) |
| `resolver-registration-accepted`, `resolver-registration-stale` | [Registration statuses](#registration-statuses) |
| `resolver-result-found`, `resolver-result-not-found`, `resolver-result-exhausted` | [Resolution statuses](#resolution-statuses) |
| `resolver-error-denied`, `resolver-error-invalid-request`, `resolver-error-busy`, `resolver-error-conflict`, `resolver-error-storage`, `resolver-error-closed`, `resolver-error-timeout`, `resolver-error-capacity`, `resolver-error-unadvertisable` | [Error codes](#error-codes) |
| `ResolverError`, `ResolverError?`, `ResolverError-code`, `raise-resolver-error` | [ResolverError](#resolvererror) |
| `Resolver` | [Resolver](#resolver) |

## Host Boundary

Host network ingress must authenticate the exact message, bind source identity and
contents, and authorize the actual envelope protocol BEFORE delivering to the
resolver actor. This is an integration contract for the later production Host, not
implemented fail-closed delivery in this package. The resolver relies on that future
guarantee and has no resolver-side authorization adapter.

The host is ambient: `current-actor-host`, actor-local state, and standard actor
utilities provide it. Direct in-process delivery is trusted. Another process reached
through Unix sockets still requires Host authentication/protocol authorization.

Keep resolver domain checks: registration subject versus authenticated source host,
sizes/lifetimes, query/result correlation,
configured upstream trust and live membership/epochs.

## Reference

### ResolutionResult

`(ResolutionResult status: status registrations: records)` is the local result of
both resolver lookup methods. `found` requires a nonempty list of decoded dynamic
`HostRegistration` values. `not-found` and `exhausted` require an empty list; the
protocol validator enforces this shape before constructing results.

### ResolverConfig

`ResolverConfig` is keyword-constructed and immutable by convention. Defaults are:

| Field | Default |
| --- | ---: |
| `actor-name` | `actor:/ensemble/resolver` (`"/ensemble/resolver/v0"`) |
| `address-book-limits` | `(AddressBookLimits)` |
| `static-answer-lifetime` | 300 seconds |
| `rpc-timeout` | 5 seconds |
| `maximum-query-duration` | 30 seconds |
| `maximum-response-workers` | 32 |
| `maximum-hops` / `maximum-budget` | 4 / 16 |
| `maximum-actor-name-bytes` | 256 |
| `maximum-query-id-bytes` | 256 |
| `maximum-error-bytes` | 1024 |

Semantic validation and immutable snapshot construction are provided by
[`normalize-resolver-config`](util.md#normalize-resolver-config).
`maximum-response-workers` is a positive concurrency bound, not a request-rate or
mailbox-size bound. It covers whole request handlers, from validation through reply
delivery, not only response sends. At capacity the resolver rejects ordinary requests with a
synchronous `!Error "busy"` before processing them; actor controls remain available.
Every lookup retains its response-worker slot until its reply path completes, including
while waiting for upstreams or local IO. Requests are independent; there are no shared
discovery jobs, subscribers or separate discovery admission settings.

Encoded message size is a Host-wide policy, not a resolver configuration field.
Resolver domain limits bound individual registrations, fields and result counts;
they do not guarantee that a complete response fits the Host's message limit.
The future Host must enforce its own maximum encoded message size in both directions.

### Resolver actor name

`actor:/ensemble/resolver` is the canonical default resolver actor name,
`"/ensemble/resolver/v0"`.

### Registration statuses

`resolver-registration-accepted` is used for a newly retained registration and an
identical retry. `resolver-registration-stale` carries a strictly newer retained
ordering record, which may already be expired.

### Resolution statuses

`resolver-result-found` denotes a usable positive subset. `resolver-result-not-found`
is an authoritative scoped leaf miss. `resolver-result-exhausted` denotes curtailed,
failed, or incomplete bounded search.

### Error codes

All errors emitted by the resolver actor carry these codes in standard `!Error`
results, with `proto:/ensemble/resolver` as their code namespace. The namespace is
shared by query, registration and control operations, independently of the envelope's
reply-delivery protocol. Local RPC wrappers preserve it in `ActorError-protocol`
and the code in `ActorError-code`.

| Constant | Value | Meaning |
| --- | --- | --- |
| `resolver-error-denied` | 0 | Registration subject is not the publishing Host |
| `resolver-error-invalid-request` | 1 | Invalid request, deadline, bootstrap, or unexpected message |
| `resolver-error-busy` | 2 | Response-worker capacity exhausted |
| `resolver-error-conflict` | 3 | Conflicting registration at equal issuance |
| `resolver-error-storage` | 4 | Storage or other internal processing failure |
| `resolver-error-closed` | 5 | Resolver or required resource is closed |
| `resolver-error-timeout` | 6 | Request processing raised a timeout |
| `resolver-error-capacity` | 7 | Reserved capacity refusal code |
| `resolver-error-unadvertisable` | 8 | Registration cannot be represented within advertisement limits |

These codes do not change deadline behavior: expired reply routes can still suppress
delivery. Missing or unknown protocol/code pairs require generic error handling,
not interpretation of message text.

### ResolverError

`ResolverError` extends `Error` with a fixed `code`. `raise-resolver-error` raises it
with contextual `where`, a bounded public message supplied by the caller, and public
diagnostic irritants. Arbitrary exceptions, credentials, and token data must not be
converted directly into wire messages.

### Resolver

`Resolver` extends `Closer` with stable `peer` and `handle` metadata, synchronous
`resolve-host` and `resolve-name` requests, upstream add/remove/list requests,
and idempotent `close`. Optional waits
are bounded by effective configuration. The caller owns the borrowed address book.
Construct the actor with [`new-resolver`](resolver.md#new-resolver), also exported by
the public [`:std/ensemble/host/resolver`](../resolver.md) wrapper.
