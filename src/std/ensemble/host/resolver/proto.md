<!-- © Gerbil contributors -->
# Resolver Protocols

`:std/ensemble/host/resolver/proto` defines version-0 query, registration and control
messages, semantic wire registrations, serde untaint methods, and bounded validators.

## Exports

| Export | Reference |
| --- | --- |
| `proto:/ensemble/resolver`, `proto:/ensemble/resolver/register`, `proto:/ensemble/resolver/control` | [Protocols](#protocols) |
| `WireHostRegistration` and generated bindings | [WireHostRegistration](#wirehostregistration) |
| `!ResolverMessage`, `!ResolverPublicMessage`, `!ResolverRegistrationMessage`, `!ResolverControlMessage` and generated bindings | [Message hierarchy](#message-hierarchy) |
| `!RegisterHost`, `!RegisterResult` | [Registration messages](#registration-messages) |
| `!ResolveHost`, `!ResolveName`, `!ResolveResult` | [Resolution messages](#resolution-messages) |
| `!ResolverError` | [Resolver errors](#resolver-errors) |
| `!AddUpstream`, `!RemoveUpstream`, `!ListUpstreams`, `!UpstreamResult` | [Control messages](#control-messages) |
| `host-registration->wire`, `normalized-host-registration->wire`, `wire->host-registration` | [Registration conversion](#registration-conversion) |
| `validate-resolver-request` | [Request validation](#validate-resolver-request) |
| `validate-register-result` | [Receipt validation](#validate-register-result) |
| `validate-resolve-result` | [Answer validation](#validate-resolve-result) |
| `validate-resolver-error` | [Error validation](#validate-resolver-error) |
| `validate-upstream-result` | [Topology result validation](#validate-upstream-result) |
| `validate-resolver-envelope` | [Protocol separation](#validate-resolver-envelope) |

## Wire And Admission

Messages use generic actor-envelope serde. Every concrete message class has an
`ObjectDeserializer` untaint method, but untaint proves only reconstructed slot
contracts. The hierarchy marker classes are not independently wire-decodable.

The Host must enforce a Host-wide maximum encoded message size on outbound messages
and on ingress before calling generic decode. This is not a resolver configuration
field. Actor-side validation cannot recover after decode has already allocated an
object graph. The deterministic test relay has its own `maximum-packet-bytes:` setting
(default 262144), independent of `ResolverConfig`, and demonstrates the encoded-packet
boundary in both directions. Production remote Host integration remains absent.

Actor RPCs use standard `!OK`/`!Error` wrappers. The resolver does not validate the
length, emptiness or NUL content of `!Error` text; its string type suffices and Host-wide
message bounds handle size. Correlated remote errors end the attempt without parsing
or reflecting their text.

The encoded-byte cap does NOT bound aggregate decoded allocation or nesting: the
generic unmarshal environment has per-container element limits but no aggregate/depth
budget. Nested legal-size vector headers can allocate repeatedly from a comparatively
short malformed input. Safe remote Host integration requires aggregate allocation and
element/depth limits enforced before allocations. This is an existing generic
serde/Host dependency, not a problem solved by a private resolver decoder.

## Reference

### Protocols

The three fixed request protocols are:

| Purpose | Constant | Value | Allowed requests |
| --- | --- | --- | --- |
| Query | `proto:/ensemble/resolver` | `/ensemble/resolver/v0` | `!ResolveHost`, `!ResolveName` |
| Registration | `proto:/ensemble/resolver/register` | `/ensemble/resolver/register/v0` | `!RegisterHost` |
| Control | `proto:/ensemble/resolver/control` | `/ensemble/resolver/control/v0` | `!AddUpstream`, `!RemoveUpstream`, `!ListUpstreams` |

All successful results and errors are replies on the original `Continue.protocol`.
They do NOT travel on the fixed request protocols. The request gate
`validate-resolver-envelope` rejects every result/error class on every fixed request
protocol.

### WireHostRegistration

`WireHostRegistration` carries canonical host DID, ordered endpoint BLOBs, normalized
aliases, issuance time, and expiration time. It represents dynamic registrations
only. Endpoint BLOBs use the address book's versioned semantic codec and omit runtime
Address implementation state and DNS caches.

### Registration messages

`!RegisterHost` carries one dynamic wire registration; it is allowed only on the
registration protocol. `!RegisterResult` carries `accepted` or `stale` plus the
retained registration. Accepted echoes the submitted semantic snapshot, including an
identical retry. Stale must have strictly greater issuance and may be expired retained
ordering state.

### Resolution messages

`!ResolveHost` and `!ResolveName` carry opaque query ID, bounded canonical Handle
trace, remaining hops and downstream budget, result limit, and refresh flag. The host
key must be canonical; aliases are case-sensitive bounded text.

`!ResolveResult` carries the same query ID, `found`, `not-found`, or `exhausted`, and
a bounded list of complete dynamic registrations. Found is nonempty. The other
statuses are empty. Positive records have unique DIDs and must match the queried DID
or alias; host queries accept at most one record.

Root and forwarded requests retain their own deadline, hops, budget and result limit.
Refresh bypasses local positive selection but does not renew any work bound. Equal-key
requests remain independent; connection-attempt coalescing belongs at the calling Host.

### Resolver errors

`!ResolverError` carries one fixed error code and a nonempty message bounded
by `maximum-error-bytes`. Producers must supply sanitized public text, never a raw
exception, credential, token, signature, or unbounded diagnostic.

### Control messages

`!AddUpstream` and `!RemoveUpstream` carry one canonical Handle. `!ListUpstreams`
contains no fields. `!UpstreamResult` carries whether a runtime set operation changed
membership and the complete sorted unique active Handle set.

### Message hierarchy

`!ResolverMessage` is the common base. `!ResolverPublicMessage`,
`!ResolverRegistrationMessage`, and `!ResolverControlMessage` are disjoint request
branches used directly for protocol classification. Each concrete request inherits
the appropriate branch. Result/error types (`!RegisterResult`, `!ResolveResult`,
`!UpstreamResult`, `!ResolverError`) inherit directly from `!ResolverMessage` so they
are never accepted by the request-only envelope gate.

### Registration conversion

`normalized-host-registration->wire` encodes an internal dynamic registration
already normalized under the supplied resolver configuration. The publisher and
registration handler use it to avoid repeating normalization. External callers
use `host-registration->wire`, which performs validation first.

`(host-registration->wire registration config) => WireHostRegistration` normalizes
and encodes a canonical dynamic
`HostRegistration`; static and noncanonical-host values are rejected. Under the newly
agreed resolver policy, a registry must first construct a finite dynamic snapshot from
a selected static entry before calling this converter. The stored static entry stays
unchanged; timestamp-free static objects do not become valid wire registrations.
`(wire->host-registration wire config) => HostRegistration` checks counts, endpoint
BLOBs, text, timestamps, canonical DID and canonical alias ordering, then returns an
independent decoded snapshot.

All conversion and validation procedures require an already normalized `config`.
The resolver owner normalizes configuration once rather than repeatedly allocating
configuration snapshots during nested validation or per-record conversion. Wire
decoding canonicalizes each host DID once; subsequent admission, receipt comparison,
and canonical wire encoding reuse that snapshot without decoding the DID again.

### validate-resolver-request

`(validate-resolver-request request config)` accepts `!RegisterHost`,
`!ResolveHost`, `!ResolveName`, `!AddUpstream`, `!RemoveUpstream`, or
`!ListUpstreams` and returns a fresh canonical message. Query IDs,
traces, hops, budgets, limits, keys and complete registrations are bounded. Repeated
trace Handles are rejected. Control requests are normalized here too, not duplicated
in the envelope gate.

### validate-register-result

`(validate-register-result result sent wall-now config) => HostRegistration` validates
an accepted echo or strictly newer stale receipt against the normalized registration
retained when the request was constructed. It requires `wall-now` to enforce allowed
future skew, checks the receipt's host DID matches the sent host for both accepted
and stale, and validates that `wall-now` is a nonnegative exact signed-64 integer.
Receipt structure remains separate from current liveness because stale ordering
information may be expired.

### validate-resolve-result

`(validate-resolve-result result request wall-now config) => ResolutionResult`
validates the complete answer before any future cache mutation. `request` is the
canonical request snapshot retained after outbound `validate-resolver-request`; it is
not normalized again for each answer. Validation covers query correlation, status
shape, limit, unique DIDs, key or alias match, dynamic structure, future skew, and
liveness at the captured wall time. Address-book admission may additionally apply its
durable reclamation floor. One invalid record rejects the entire answer.

### validate-resolver-error

`(validate-resolver-error error config) => ResolverError` validates the fixed code
and bounded sanitized text and returns the corresponding local contextual error value.

### validate-upstream-result

`(validate-upstream-result result config) => !UpstreamResult` requires a bounded,
strictly sorted, duplicate-free list of canonical resolver Handles.

### validate-resolver-envelope

`(validate-resolver-envelope envelope config)` is a REQUEST gate. It matches the
exact fixed protocol and permits only the concrete requests in the protocol table.
It rejects every result/error class on every fixed request protocol, unknown
protocols, and arbitrary `/interaction/` strings. The gate returns the validated
canonical request. It does not accept an entire class branch as sufficient if that
would permit marker instances or results.

Host authentication precedes this gate. The later mailbox owner first matches live
pending reply protocols and validates the expected response for that operation;
otherwise the fixed request-protocol gate applies. Unknown/retired interactions are
dropped. Do not send genuine replies through `validate-resolver-envelope` or admit
them by a prefix match.
