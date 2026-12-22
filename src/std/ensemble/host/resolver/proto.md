<!-- © Gerbil contributors -->
# Resolver Protocols

## Overview

`:std/ensemble/host/resolver/proto` defines version-0 query, registration and control
messages, semantic wire registrations, serde untaint methods, and bounded validators.

One Host can ask another for a registration, or send an update for peers to
use later. This module describes the messages they exchange. Local callers
normally use the [resolver interface](interface.md).

```scheme
(import :std/ensemble/host/resolver/proto)
```

### Wire And Admission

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

## Exports

| Binding | Purpose |
| --- | --- |
| [`WireHostRegistration`](#wirehostregistration) | Represent a finite host registration for transmission. |
| [`!AddUpstream`](#control-messages), [`!RemoveUpstream`](#control-messages), [`!ListUpstreams`](#control-messages), [`!UpstreamResult`](#control-messages) | Change upstream membership or return its current state. |
| [`!ResolverMessage`](#message-hierarchy), [`!ResolverPublicMessage`](#message-hierarchy), [`!ResolverRegistrationMessage`](#message-hierarchy), [`!ResolverControlMessage`](#message-hierarchy) | Define the message families accepted by each resolver protocol. |
| [`!RegisterHost`](#registration-messages), [`!RegisterResult`](#registration-messages) | Submit a registration and report its status. |
| [`!ResolveHost`](#resolution-messages), [`!ResolveName`](#resolution-messages), [`!ResolveResult`](#resolution-messages) | Request a host or alias lookup and return matching registrations. |
| [`!ResolverError`](#resolver-errors) | Represent a resolver failure on the wire. |
| [`proto:/ensemble/resolver`](#protocols), [`proto:/ensemble/resolver/register`](#protocols), [`proto:/ensemble/resolver/control`](#protocols) | Identify lookup, registration and control protocols. |
| [`host-registration->wire`](#registration-conversion), [`normalized-host-registration->wire`](#registration-conversion), [`wire->host-registration`](#registration-conversion) | Encode and decode validated host registrations. |
| [`validate-register-result`](#validate-register-result) | Check a registration receipt. |
| [`validate-resolve-result`](#validate-resolve-result) | Validate a lookup reply. |
| [`validate-resolver-envelope`](#validate-resolver-envelope) | Check that a message belongs to its envelope's protocol. |
| [`validate-resolver-error`](#validate-resolver-error) | Validate an error reply. |
| [`validate-resolver-request`](#validate-resolver-request) | Check an incoming request against resolver limits. |
| [`validate-upstream-result`](#validate-upstream-result) | Validate the result of an upstream operation. |

## Reference

### Types and templates

#### WireHostRegistration

```scheme def
(defclass WireHostRegistration
  ((host      :  :string)
   (addresses :  (List :u8vector))
   (aliases   :  (List :string))
   (issued-at :  :integer)
   (expire    :  :integer))
  final: #t)
```

`WireHostRegistration` carries canonical host DID, ordered endpoint BLOBs, normalized
aliases, issuance time, and expiration time. It represents dynamic registrations
only. Endpoint BLOBs use the address book's versioned semantic codec and omit runtime
Address implementation state and DNS caches.

#### Control messages

```scheme def
(defclass (!AddUpstream !ResolverControlMessage)
  ((upstream : Handle))
  final: #t)
(defclass (!RemoveUpstream !ResolverControlMessage)
  ((upstream : Handle))
  final: #t)
(defclass (!ListUpstreams !ResolverControlMessage) ()
  final: #t)
(defclass (!UpstreamResult !ResolverMessage)
  ((changed? :  :boolean)
   (upstreams : (List Handle)))
  final: #t)
```

`!AddUpstream` and `!RemoveUpstream` carry one canonical Handle. `!ListUpstreams`
contains no fields. `!UpstreamResult` carries whether a runtime set operation changed
membership and the complete sorted unique active Handle set.

#### Message hierarchy

```scheme def
(defclass !ResolverMessage ())
(defclass (!ResolverPublicMessage !ResolverMessage) ())
(defclass (!ResolverRegistrationMessage !ResolverMessage) ())
(defclass (!ResolverControlMessage !ResolverMessage) ())
```

`!ResolverMessage` is the common base. `!ResolverPublicMessage`,
`!ResolverRegistrationMessage`, and `!ResolverControlMessage` are disjoint request
branches used directly for protocol classification. Each concrete request inherits
the appropriate branch. Result/error types (`!RegisterResult`, `!ResolveResult`,
`!UpstreamResult`, `!ResolverError`) inherit directly from `!ResolverMessage` so they
are never accepted by the request-only envelope gate.

#### Registration messages

```scheme def
(defclass (!RegisterHost !ResolverRegistrationMessage)
  ((registration : WireHostRegistration))
  final: #t)
(defclass (!RegisterResult !ResolverMessage)
  ((status       :~ resolver-registration-status? :- :fixnum)
   (registration :  WireHostRegistration))
  final: #t)
```

`!RegisterHost` carries one dynamic wire registration; it is allowed only on the
registration protocol. `!RegisterResult` carries `accepted` or `stale` plus the
retained registration. Accepted echoes the submitted semantic snapshot, including an
identical retry. Stale must have strictly greater issuance and may be expired retained
ordering state.

#### Resolution messages

```scheme def
(defclass (!ResolveHost !ResolverPublicMessage)
  ((query-id :  :string)
   (host     :  :string)
   (trace    :  (List Handle))
   (hops     :  :fixnum)
   (budget   :  :fixnum)
   (limit    :  :fixnum)
   (refresh? :  :boolean))
  final: #t)
(defclass (!ResolveName !ResolverPublicMessage)
  ((query-id :  :string)
   (alias    :  :string)
   (trace    :  (List Handle))
   (hops     :  :fixnum)
   (budget   :  :fixnum)
   (limit    :  :fixnum)
   (refresh? :  :boolean))
  final: #t)
(defclass (!ResolveResult !ResolverMessage)
  ((query-id      :  :string)
   (status        :~ resolver-result-status?             :- :fixnum)
   (registrations :  (List WireHostRegistration)))
  final: #t)
```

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

#### Resolver errors

```scheme def
(defclass (!ResolverError !ResolverMessage)
  ((code    :~ resolver-error-code? :- :fixnum)
   (message :  :string))
  final: #t)
```

`!ResolverError` carries one fixed error code and a nonempty message bounded
by `maximum-error-bytes`. Producers must supply sanitized public text, never a raw
exception, credential, token, signature, or unbounded diagnostic.

### Constants

#### Protocols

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

### Procedures

#### Registration conversion

```scheme def
(def (host-registration->wire (registration : HostRegistration)
                              (config       : ResolverConfig))
  => WireHostRegistration)
(def (normalized-host-registration->wire (registration : HostRegistration)
                                         (config       : ResolverConfig))
  => WireHostRegistration)
(def (wire->host-registration (wire   : WireHostRegistration)
                              (config : ResolverConfig))
  => HostRegistration)
```

`normalized-host-registration->wire` encodes an internal dynamic registration
already normalized under the supplied resolver configuration. The publisher and
registration handler use it to avoid repeating normalization. External callers
use `host-registration->wire`, which performs validation first.

`(host-registration->wire registration config) => WireHostRegistration` normalizes
and encodes a canonical dynamic
`HostRegistration`. The converter rejects static entries and noncanonical
host values. To send a static entry, first construct a dynamic snapshot
with a finite lease. The stored static entry remains unchanged.
`(wire->host-registration wire config) => HostRegistration` checks counts, endpoint
BLOBs, text, timestamps, canonical DID and canonical alias ordering, then returns an
independent decoded snapshot.

All conversion and validation procedures require an already normalized `config`.
The resolver owner normalizes configuration once rather than repeatedly allocating
configuration snapshots during nested validation or per-record conversion. Wire
decoding canonicalizes each host DID once; subsequent admission, receipt comparison,
and canonical wire encoding reuse that snapshot without decoding the DID again.

#### validate-register-result

```scheme def
(def (validate-register-result (result  : !RegisterResult)
                               (sent    : HostRegistration)
                               (wall-now : :integer)
                               (config  : ResolverConfig))
  => HostRegistration)
```

`(validate-register-result result sent wall-now config) => HostRegistration` validates
an accepted echo or strictly newer stale receipt against the normalized registration
retained when the request was constructed. It requires `wall-now` to enforce allowed
future skew, checks the receipt's host DID matches the sent host for both accepted
and stale, and validates that `wall-now` is a nonnegative exact signed-64 integer.
Receipt structure remains separate from current liveness because stale ordering
information may be expired.

#### validate-resolve-result

```scheme def
(def (validate-resolve-result (result   : !ResolveResult)
                              (request  : :t)
                              (wall-now : :integer)
                              (config   : ResolverConfig))
  => ResolutionResult)
```

`(validate-resolve-result result request wall-now config) => ResolutionResult`
validates the complete answer before any future cache mutation. `request` is the
canonical request snapshot retained after outbound `validate-resolver-request`; it is
not normalized again for each answer. Validation covers query correlation, status
shape, limit, unique DIDs, key or alias match, dynamic structure, future skew, and
liveness at the captured wall time. Address-book admission may additionally apply its
durable reclamation floor. One invalid record rejects the entire answer.

#### validate-resolver-envelope

```scheme def
(def (validate-resolver-envelope (envelope : Envelope)
                                 (config   : ResolverConfig))
  => :t)
```

`validate-resolver-envelope` is a REQUEST gate. It matches the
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

#### validate-resolver-error

```scheme def
(def (validate-resolver-error (error  : !ResolverError)
                              (config : ResolverConfig))
  => ResolverError)
```

`validate-resolver-error` validates the fixed code
and bounded sanitized text and returns the corresponding local contextual error value.

#### validate-resolver-request

```scheme def
(def (validate-resolver-request (request : :t)
                                (config  : ResolverConfig))
  => :t)
```

`validate-resolver-request` accepts `!RegisterHost`,
`!ResolveHost`, `!ResolveName`, `!AddUpstream`, `!RemoveUpstream`, or
`!ListUpstreams` and returns a fresh canonical message. Query IDs,
traces, hops, budgets, limits, keys and complete registrations are bounded. Repeated
trace Handles are rejected. Control requests are normalized here too, not duplicated
in the envelope gate.

#### validate-upstream-result

```scheme def
(def (validate-upstream-result (result : !UpstreamResult)
                               (config : ResolverConfig))
  => !UpstreamResult)
```

`(validate-upstream-result result config) => !UpstreamResult` requires a bounded,
strictly sorted, duplicate-free list of canonical resolver Handles.
