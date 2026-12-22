# Publisher Configuration And Control

## Overview

`:std/ensemble/host/publisher/interface` defines Host publication settings and mailbox
messages. The public [`:std/ensemble/host`](../../host.md) API re-exports these settings,
constants and message types, while retaining the owning `Publisher` reference privately.

An announcement describes what the Host wants to publish. The registry
settings describe where to send it. Keeping them separate lets an operator
change the destinations without redefining the announcement.

```scheme
(import :std/ensemble/host/publisher/interface)
```

### Host Configuration

`new-host` accepts `announced-addresses:` as runtime `Address` objects, `aliases:` as
strings, and `registries:` as Handles. Announcements are explicit and separate from
`listen:` addresses. Registry targets are independent of resolver `upstreams:`; each
initial target needs a nonempty static bootstrap registration in the supplied AddressBook.

Supplying announced addresses enables the publisher with a default `PublisherConfig`.
Otherwise it is disabled by default. Explicit `publisher-config: (PublisherConfig)`
starts a dormant publisher even with no announced addresses, permitting later mailbox
configuration. `publisher-config: #f` requires empty announcement, alias and registry
lists. Explicit publication configuration must fit the supplied book's lifetime policy.

The enabled actor registers `/ensemble/publisher/v0`. Local callers obtain its peer
through the borrowed ActorHost's `lookup`; remote administration requires the ordinary
Host actor authorization for the target and control protocol. Reply-capable requests
receive `!OK` wrapping the documented result, or a standard string `!Error`.

Control messages use endpoint blobs from `encode-host-address`, with the supplied
AddressBook limits; raw runtime Address graphs do not enter actor wire messages. The
actor validates and decodes them under that same policy. Example in an actor context:

```scheme
(->> publisher-peer
     (!SetRegistryAddresses
      registry: registry-handle
      addresses: [(encode-host-address (DNSAddress "registry.example" 443) limits)])
     proto:/ensemble/publisher/control)
```

Updates are serialized by the publisher mailbox. Acceptance means local configuration
or storage changed, not that a remote registry acknowledged an announcement. Already
sent packets and live connections are not cancelled or replaced by a route update.
Other Handles on the same registry DID share its AddressBook route. Learned dynamic
registrations retain the book's normal precedence over static bootstrap records.

## Exports

`PublisherConfig` has a `defobject-untaint` method for format/serde readers.
Reading validates slot contracts; normalization still checks timing relationships
and compatibility with the address-book policy.

| Export | Description |
| --- | --- |
| [`!GetPublication`](#getpublication) | Read announcement and target configuration. |
| [`!GetRegistryAddresses`](#getregistryaddresses) | Read configured static bootstrap addresses. |
| [`!PublicationState`](#publicationstate) | Announcement configuration reply. |
| [`!RegistryAddressesResult`](#registryaddressesresult) | Registry route configuration reply. |
| [`!SetAnnouncement`](#setannouncement) | Replace announced addresses and aliases. |
| [`!SetRegistries`](#setregistries) | Replace publication target Handles. |
| [`!SetRegistryAddresses`](#setregistryaddresses) | Replace one registry DID's static bootstrap addresses. |
| [`Publisher`](#publisher) | Private owning interface used by Host cleanup. |
| [`PublisherConfig`](#publisherconfig) | Refresh, lifetime, retry and membership settings. |
| [`actor:/ensemble/publisher`](#actorensemblepublisher) | Publisher service alias on the local Host. |
| [`proto:/ensemble/publisher/control`](#protoensemblepublishercontrol) | Announcement and registry control protocol. |
| [`normalize-publisher-config`](#normalize-publisher-config) | Validate policy and return a configuration snapshot. |

## Reference

### Types and templates

#### !GetPublication

```scheme def
(defclass !GetPublication () final: #t)
```

No slots. Replies with `!PublicationState` for current desired content and target Handles.

#### !GetRegistryAddresses

```scheme def
(defclass !GetRegistryAddresses
  ((registry : Handle))
  final: #t)
```

Slot: `registry`, a Handle. Replies with `!RegistryAddressesResult` containing the DID's
static bootstrap addresses, or `[]` if absent. This does not claim current connectivity.

#### !PublicationState

```scheme def
(defclass !PublicationState
  ((addresses  : (List :u8vector))
   (aliases    : (List :string))
   (registries : (List Handle)))
  final: #t)
```

Slots: `addresses`, endpoint blobs; `aliases`, strings; `registries`, Handles. A runtime
configuration snapshot, not publication receipt or remote liveness information.

#### !RegistryAddressesResult

```scheme def
(defclass !RegistryAddressesResult
  ((registry  :  Handle)
   (addresses :  (List :u8vector)))
  final: #t)
```

Slots: `registry`, the normalized Handle; `addresses`, configured static endpoint blobs.

#### !SetAnnouncement

```scheme def
(defclass !SetAnnouncement
  ((addresses : (List :u8vector))
   (aliases   : (List :string) := []))
  final: #t)
```

Slots: `addresses`, a list of endpoint blobs; `aliases`, a string list defaulting to `[]`.
Replaces the whole desired snapshot; reply is `!PublicationState`. Empty addresses with
empty aliases disable future publication without withdrawal or deletion of accepted
leases. Changed content waits until wall time exceeds the previous issuance, avoiding
same-second conflicts. An already sent RPC remains bounded by its original deadline.

#### !SetRegistries

```scheme def
(defclass !SetRegistries
  ((registries : (List Handle)))
  final: #t)
```

Slot: `registries`, a list of distinct Handles. Validates the entire list and static
bootstrap routes before replacing membership; reply is `!PublicationState`. Existing
members retain their worker/backoff. Removed workers finish under their original
deadline and remain owned until joined. Re-adding a registry waits for its old worker
to finish, and cannot accept that old membership's result. Retired workers count toward
the worker cap. Resolver lookup upstreams are unchanged.

#### !SetRegistryAddresses

```scheme def
(defclass !SetRegistryAddresses
  ((registry  :  Handle)
   (addresses :  (List :u8vector)))
  final: #t)
```

Slots: `registry`, a Handle; `addresses`, a list of endpoint blobs. Replaces the static
registration's addresses for its DID in the shared AddressBook, preserving its static
aliases; empty addresses clear that static route. Reply is `!RegistryAddressesResult`.
Membership and learned dynamic records are
unchanged; future routing follows the AddressBook's normal selection rules.

#### Publisher

```scheme def
(interface (Publisher Closer)
  (peer) => LocalActor
  (handle) => Handle)
```

Private owning interface extending `Closer`, with `peer() -> LocalActor` and
`handle() -> Handle`. `close` sends standard actor shutdown and joins the owner before
returning or propagating its saved failure, including raised `#f`. Host invokes it from
a fresh lifecycle actor; application access remains through actor messages.

#### PublisherConfig

```scheme def
(defclass PublisherConfig
  ((publication-interval : :real := 600)
   (registration-ttl     : :integer := 3600)
   (publication-jitter   : :real := .1)
   (rpc-timeout          : :real := 5)
   (retry-delay-initial  : :real := 1)
   (retry-delay-maximum  : :real := 60)
   (maximum-registries   : :fixnum := 32))
  final: #t)
```

Configuration is immutable by convention after passing it to Host. Defaults:

| Slot | Default | Meaning |
| --- | ---: | --- |
| `publication-interval` | 600 seconds | Mean interval between fresh announcement cycles. |
| `registration-ttl` | 3600 seconds | Whole dynamic registration lifetime from issuance. |
| `publication-jitter` | 0.1 | Independent uniform interval variation of ±10%, or 9–11 minutes. |
| `rpc-timeout` | 5 seconds | One registration attempt deadline, rounded up to an integer second and capped by snapshot expiration. |
| `retry-delay-initial` | 1 second | Initial retry base. |
| `retry-delay-maximum` | 60 seconds | Maximum retry base. |
| `maximum-registries` | 32 | Target membership and outstanding worker cap, configurable up to 1024. |

Durations must be positive and finite; jitter must be finite in `[0,1)`. TTL must be
a positive exact integer within the book's maximum lifetime, at least
`1 + ceiling(maximum jittered interval + RPC timeout)`. The extra second covers integer
issuance rounding. The initial retry base must not exceed its maximum.
Retries use uniform jitter in `[base/2, base]`, doubling the base to its cap. A validated
accepted receipt resets that target's base. Refresh jitter is sampled independently
each cycle and each Host; retries keep the original snapshot timestamps and payload.

### Constants

#### actor:/ensemble/publisher

```scheme def
(def actor:/ensemble/publisher "/ensemble/publisher/v0")
```

The string `/ensemble/publisher/v0`, registered by the enabled publisher actor.

#### proto:/ensemble/publisher/control

```scheme def
(def proto:/ensemble/publisher/control "/ensemble/publisher/control/v0")
```

The string `/ensemble/publisher/control/v0`. Shutdown uses the separate standard
`proto:/actor/control` and `!Shutdown`; ping uses `!Ping` on that same actor protocol.

### Procedures

#### normalize-publisher-config

```scheme def
(def (normalize-publisher-config (config : PublisherConfig)
                                 (limits : AddressBookLimits))
  => PublisherConfig)
```

`normalize-publisher-config` validates the cross-field
relationships and returns a separate settings snapshot. It changes no storage or actors.
