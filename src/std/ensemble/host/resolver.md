# Host Resolver

Import `:std/ensemble/host/resolver` to resolve host DIDs and service aliases through a local
address book and configured upstream resolvers. The resolver is a hosted actor: it
answers queries, caches learned registrations, and accepts host self-registration.
It does not establish application connections or publish registrations on a schedule.

This package is a Host-owned subsystem. Its full interface is available to internal
composition and tests, but is not exposed through the public Host interface. Host
startup/discovery and handler-quiescence integration are authored, awaiting source review
and runtime verification; see [Host](../host.md#resolver-discovery). The old `:std/ensemble/resolver`
module path has been removed without a compatibility facade.

## Exports

| Export | Reference |
| --- | --- |
| `new-resolver` | [Construction](#construction) |
| `Resolver` and generated interface bindings | [Operations](#operations) |
| `ResolverConfig`, `normalize-resolver-config` | [Configuration](#configuration) |
| `ResolutionResult` and generated bindings | [Lookup Results](#lookup-results) |
| `actor:/ensemble/resolver` | [Construction](#construction) |
| `resolver-result-found`, `resolver-result-not-found`, `resolver-result-exhausted` | [Lookup Results](#lookup-results) |
| `resolver-registration-accepted`, `resolver-registration-stale` | [Registration](#registration) |
| `resolver-error-*`, `ResolverError` and generated bindings, `raise-resolver-error` | [Errors](#errors) |
| Protocol constants, message types, wire conversion and validation procedures | [Protocol API](#protocol-api) |

## Construction

`new-resolver` takes an `AddressBook`, an optional `ResolverConfig` (default:
`(ResolverConfig)`), and an optional `upstreams:` list of actor `Handle` values
(default: empty). It returns a `Resolver` after registering its actor alias with the
ambient `current-actor-host`. An actor Host must be installed before construction.
The default alias is `actor:/ensemble/resolver`, whose value is `"/ensemble/resolver/v0"`.

The address book and Host are borrowed, not closed by the resolver. Keep both available
while requests are using them. The resolver module currently requires a Gerbil build with
SQLite support. Address-book storage and registration types are provided separately by
[`:std/ensemble/host/addrbook`](addrbook.md).

## Operations

`Resolver-peer` returns the local actor peer; `Resolver-handle` returns its hosted
Handle. The following operations use synchronous actor requests:

- `Resolver-resolve-host` takes a host DID and returns a `ResolutionResult`.
- `Resolver-resolve-name` takes an alias and returns a `ResolutionResult`. Its optional
  `limit:` bounds the number of returned registrations, not their combined byte size.
- Both lookup methods accept `timeout:`, `expire:`, and `refresh:`. Timeouts are in
  seconds; expiration is an absolute Unix timestamp. `refresh: #t` searches upstreams
  rather than returning an ordinary local hit when forwarding is available.
- `Resolver-upstreams` returns the sorted current membership list.
- `Resolver-add-upstream!` and `Resolver-remove-upstream!` take a Handle and return
  whether membership changed. Duplicate additions and absent removals return `#f`.
- `Resolver-close` is cooperative and idempotent. It stops local admission and joins
  the owner actor. Actor shutdown acknowledgement precedes completion of cleanup.

Closing waits for topology operations and learned-answer acceptance already holding
the topology lock. It does not join detached request handlers: local lookup,
registration, or reply delivery may still be completing. Standalone users must account
for those outstanding requests before closing the borrowed resources. The owning Host
uses a separate private quiescence barrier that joins retained handlers after owner
shutdown; this does not change public Resolver.close or early protocol acknowledgement.

## Lookup Results

`ResolutionResult` contains `status` and `registrations`. Registrations are decoded
`HostRegistration` values with finite issuance and expiration timestamps.

| Status | Meaning |
| --- | --- |
| `resolver-result-found` | A nonempty set of usable registrations was found. It need not contain every matching host. |
| `resolver-result-not-found` | The search completed with a scoped negative result. This is not proof of global absence. |
| `resolver-result-exhausted` | The bounded search was incomplete, curtailed, or encountered failures. |

Normal queries prefer usable local records. Forwarded queries try eligible upstreams
sequentially, rotating the starting peer across searches. Queries are independent;
concurrent requests do not share a discovery job. Hop, work-budget and deadline limits
bound forwarding. The first accepted positive answer ends the search.

Live dynamic registrations take precedence over static data. Static records can produce
finite answers without modifying their local storage. Learned leases keep their original
timestamps when cached and forwarded; forwarding does not renew them.

## Upstream Membership

Each start uses the supplied `upstreams:` list. Membership changes are runtime-only:
restarting does not recover a previous actor's additions or removals. The Host owns
configuration persistence and any membership-count policy.

Startup members and new additions require a static address-book registration with
nonempty addresses for the upstream's host DID. Dynamic-only records do not satisfy
bootstrap admission. Admission does not probe reachability. Install static addresses
before membership, and remove all dependent memberships before clearing those addresses.
Ordinary resolution may still use live dynamic addresses; admission is not a static-only
connection policy.

Removing an upstream fences further sends and learned-answer acceptance for that
membership. Re-adding the same Handle creates a new membership epoch, so an old reply
cannot regain authority. Previously accepted cache entries are not deleted by removal.

## Configuration

Configuration values and returned snapshots are immutable by convention.
`normalize-resolver-config` validates settings and snapshots the nested address-book
limits; construction performs this normalization automatically.

| Setting | Default |
| --- | --- |
| `actor-name` | `actor:/ensemble/resolver` |
| `address-book-limits` | `(AddressBookLimits)` |
| `static-answer-lifetime` | 300 seconds |
| `rpc-timeout` / `maximum-query-duration` | 5 / 30 seconds |
| `maximum-response-workers` | 32 |
| `maximum-hops` / `maximum-budget` | 4 / 16 |
| `maximum-actor-name-bytes` / `maximum-query-id-bytes` | 256 / 256 |
| `maximum-error-bytes` | 1024 |

The static-answer lifetime cannot exceed the address-book maximum lifetime, and the
RPC timeout cannot exceed the maximum query duration. Worker capacity bounds active
request handlers, including handlers waiting on upstream replies. It is not a mailbox
limit or a request-rate limit. Encoded message-size limits belong to the Host.

## Registration

The registration protocol accepts finite host registrations only when their subject
matches the source host identity. The address book handles ordering and conflicts.
`resolver-registration-accepted` acknowledges retained content, including an identical
retry; `resolver-registration-stale` returns newer retained content. Equal-issuance
conflicting content is rejected. There is no outbound publisher or refresh scheduler
in this module.

## Errors

Invalid local arguments raise contract errors. Calls after close raise `Closed`.
Actor RPC failures use `ActorError`, with `ActorError-code` and `ActorError-protocol`
preserving the remote error metadata. Resolver error codes use
`proto:/ensemble/resolver` as their namespace, including registration and control errors.
Use the protocol/code pair rather than matching error-message text. Timeouts can also
occur when no reply arrives before the caller's deadline.

The exported codes cover denied, invalid-request, busy, conflict, storage, closed,
timeout and unadvertisable errors; `resolver-error-capacity` is reserved.
`ResolverError` and `raise-resolver-error` support protocol conversion and validation;
they do not replace standard actor RPC error envelopes.

## Security Boundary

The resolver relies on the Host to authenticate network message sources and authorize
delivery on the requested protocol. Direct in-process delivery is trusted. Resolver
validation is not a network authentication layer, and bootstrap admission does not
establish endpoint reachability or identity. Applications must provide those Host
guarantees before exposing resolver protocols to untrusted peers.

## Protocol API

The wrapper also exports the public [`resolver/proto`](resolver/proto.md) API: query,
registration and control protocol constants; message types and generated bindings;
`WireHostRegistration`; `host-registration->wire` and `wire->host-registration`; and
the request, result, error and envelope validation procedures. Use the `Resolver`
methods for ordinary local lookups and membership control; use protocol messages for
actor-level integration.

## Reference

This wrapper defines no additional procedures or types. It re-exports
[`resolver/api`](resolver/api.md). Detailed definitions are documented in
[`resolver/interface`](resolver/interface.md), [`resolver/proto`](resolver/proto.md),
[`new-resolver`](resolver/resolver.md#new-resolver), and
[`normalize-resolver-config`](resolver/util.md#normalize-resolver-config).
