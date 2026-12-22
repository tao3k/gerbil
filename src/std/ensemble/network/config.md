# Network Configuration

## Overview

Import `:std/ensemble/network/config` for `NetworkConfig`, `NetworkLimits`,
`ConnectionLimits`, and `StreamLimits`. Each is a final typed class with keyword
construction, generated predicates, accessors, and setters. For example,
`(NetworkConfig connection-ttl: 7200)` overrides one default.

Treat these objects, their nested limits, and their `IOTimeout` values as immutable
while in use. Supplied nested objects are retained, not defensively copied. Default
nested limits are freshly constructed; no-timeout defaults use the shared
preconstructed `!NoTimeout` object. Do not mutate that sentinel. No transport or
network constructor is implemented by this module.

```scheme
(import :std/ensemble/network/config)
```

### Defaults

All four configuration and limit classes have `defobject-untaint` methods,
validating slot contracts recursively when read through format/serde. The module
also imports [`:std/time/serde`](../../time/serde.md) for nested timeout values.

`NetworkConfig` separates authorization lifetimes, operation budgets, and I/O:

| Keyword | Default | Contract |
| --- | --- | --- |
| `connection-ttl:` | 3600 | Positive exact integer seconds |
| `stream-ttl:` | 3600 | Positive exact integer seconds |
| `handshake-timeout:` | 10 | Positive exact integer seconds |
| `stream-open-timeout:` | 10 | Positive exact integer seconds |
| `renewal-timeout:` | 10 | Positive exact integer seconds |
| `connection-input-timeout:` | `!NoTimeout` | `IOTimeout` |
| `connection-output-timeout:` | `!NoTimeout` | `IOTimeout` |
| `stream-input-timeout:` | `!NoTimeout` | `IOTimeout` |
| `stream-output-timeout:` | `!NoTimeout` | `IOTimeout` |
| `scopes:` | `["public"]` | Ordered list of DNS-style routing scope names |

For example, a client with `scopes: ["oak.vyzo.internal" "vyzo.internal"]`
tries addresses on its host first, then the VPN, then public routes. Names
match case-insensitively and must match in full. Each independent node or
network chooses its own name. DNS resolution applies only to an endpoint
whose address domain is `dns`.

For nested networks, use `(NetworkConfig scopes: (scope-chain leaf root))`.
The leaf and its ancestors through the specified root each get a turn, most
specific first. Each turn selects only addresses advertised in that scope.
See [scope-chain](../address.md#scope-chain) for the office, home, and VPN example.

Import `:std/ensemble/address` to construct a `ScopedAddress`. The module
registers the `scope` domain with `:std/net/address`. For example,
`(address->string (ScopedAddress "oak.vyzo.internal" (UnixAddress "/run/web!v0")))`
produces `"scope:oak.vyzo.internal!unix:/run/web!v0"`. Pass that string to
`string->address` to recover the route. The endpoint may be Unix, DNS, IPv4
with a port, or IPv6 with a port.

The connector skips scopes outside its configured list before resolving or
opening an endpoint. Bare addresses and routes labeled `public` are eligible
everywhere. The list may place `public` explicitly, otherwise it comes last.
Within each scope, Unix sockets have priority and the remaining addresses
keep their order. The peer still has to authenticate as the requested DID.

Import `:std/time/timeout` to construct I/O overrides, such as `(IOTimeout 30)`.
The wrapper uses the existing timeout semantics; bare numbers and `#f` are not
accepted in these fields. Operation budgets instead take durations, not wrappers
or absolute times. Fractional and inexact operation durations are rejected; the
separate `IOTimeout` representation retains its existing precision and semantics.
TTLs are defaults, not lifetime ceilings. Operation code, not configuration
construction, validates resolved expirations/deadlines against the wire range
before encoding.

### Resource Limits

| Class | Keyword | Default | Contract |
| --- | --- | --- | --- |
| `NetworkLimits` | `pending-connections:` | 32 | Nonnegative fixnum |
| `NetworkLimits` | `election-history:` | 256 | Nonnegative fixnum |
| `NetworkLimits` | `total-connections:` | `(##greatest-fixnum)` | Nonnegative fixnum |
| `NetworkLimits` | `inbound-connections:` | `(##greatest-fixnum)` | Nonnegative fixnum |
| `NetworkLimits` | `outbound-connections:` | `(##greatest-fixnum)` | Nonnegative fixnum |
| `NetworkLimits` | `total-streams:` | `(##greatest-fixnum)` | Nonnegative fixnum |
| `NetworkLimits` | `inbound-streams:` | `(##greatest-fixnum)` | Nonnegative fixnum |
| `NetworkLimits` | `outbound-streams:` | `(##greatest-fixnum)` | Nonnegative fixnum |
| `NetworkLimits` | `connection-limits:` | `(ConnectionLimits)` | `ConnectionLimits` |
| `ConnectionLimits` | `total-streams:` | 128 | Nonnegative fixnum |
| `ConnectionLimits` | `pending-streams:` | 16 | Nonnegative fixnum |
| `ConnectionLimits` | `renewing-streams:` | 16 | Positive fixnum |
| `ConnectionLimits` | `hello-payload:` | 4096 | Positive u32 bytes |
| `ConnectionLimits` | `data-payload:` | 16384 | Positive u32 bytes |
| `ConnectionLimits` | `control-payload:` | 65536 | Positive u32 bytes |
| `ConnectionLimits` | `pending-control-frames:` | 256 | Positive fixnum |
| `ConnectionLimits` | `pending-control-bytes:` | 262144 | Positive fixnum bytes |
| `ConnectionLimits` | `control-burst:` | 8 | Positive fixnum |
| `ConnectionLimits` | `stream-limits:` | `(StreamLimits)` | `StreamLimits` |
| `StreamLimits` | `recv-window:` | 262144 | Positive power-of-two u32 bytes |
| `StreamLimits` | `outbound-buffer:` | 262144 | Positive power-of-two fixnum bytes |

Positive u32 means an exact integer from 1 through `4294967295`, inclusive.
Local stream capacities must additionally be powers of two, including 1; values
such as 3 and 5 are rejected, never rounded. The largest configured receive window
is `2147483648`; constructing stream state also requires native fixnum indexes.
The peer's advertised receive window remains any positive u32 that fits a native
fixnum, with no power-of-two requirement. Payload and control limits are unchanged.
Zero admission caps disable admission. Total streams counts pending and open streams
in both directions together. Payload limits exclude the 13-byte frame header;
pending-control bytes include headers. The control burst bounds control scheduling
before ready DATA gets a turn.

`renewing-streams` bounds local-initiated and peer-initiated stream renewal worker
ownership **separately**. At most twice this limit of stream renewal scopes, plus
one independent connection renewal scope, may own workers. Each charged slot owns
at most one worker; retired-but-running workers retain their charge until actual
release. A live stream owns at most one admitted round; a deferred next OFFER has
no worker. This is neither an OPEN admission cap nor a caller/waiter limit, and
zero is not accepted. The field adds generated
`ConnectionLimits-renewing-streams` and `ConnectionLimits-renewing-streams-set!`
exports. Construction and checked setters enforce the positive-fixnum contract.

The [connection runtime](connection.md) enforces these worker bounds and schedules
renewal. Connection-round capacity is independent of stream-round worker quotas;
all renewal output uses the existing aggregate control budgets. Renewable/linked
policy and connection renewal require four protected control-frame slots and
`control-payload + 13 + 3 * 38` bytes within those budgets. The 38-byte bound is the
version-1 RENEW-REQUEST including its header. This is protected capacity, not extra
capacity or preallocated buffers. Insufficient configured or currently available
capacity is an operation-admission failure before policy changes, not a new
cross-field constructor constraint.

Pending renewable joins check configured capacity before accepting interest; the
elected connection installs actual protection before activation. Later attachments
check that parent's available capacity. Once enabled, protection lasts until
connection close. Ordinary and stream-renewal staging, queued frames, and in-flight
work use only the unprotected remainder. Capacity waiting does not consume an
automatic attempt or start credential encoding. See [renewal.md](renewal.md)
for the implemented renewal protocol and protected-capacity contract.

`pending-connections` bounds physical setup/handshake reservations.
The six aggregate caps apply across the whole Network, independently of physical
pending and per-connection caps. In each resource pool, pending plus live plus
not-yet-retired work never exceeds its total cap or the corresponding directional
cap. Zero disables that admission direction or pool. Defaults preserve standalone
behavior; counters check ceilings before incrementing, including greatest-fixnum.

Network alone owns the private counters. Host can supply a private `NetworkLimits`
copy whose six caps are the minimum of normalized Host limits and user Network
limits; no Host or monitor reservation participates in admission. Monitor callbacks
remain advisory and cannot reserve or release these slots.

Outgoing logical connection work reserves before session/job allocation and keeps
one charge through sequential retries and retry gaps. Joining that work or reusing
a connection adds no charge. Every incoming physical candidate reserves separately
before transport handoff. Successful publication transfers the winning charge to
connection lifetime without a release/reacquire gap. Failure and cancellation do
not release charges while cleanup is outstanding. Connection shutdown, stream
worker joins and paired close notification finish before lifetime release.

Stream caps are shared by all connections of the Network and count stream direction,
not the carrying connection's direction. Both local and incoming OPEN reserve before
opening allocation/spawn. Openings retain their charge until worker/notification,
protocol-control, renewal and IO ownership have actually retired. Failed spawns
release immediately because no worker took ownership. Local exhaustion raises
[`ResourceLimitExceeded`](error.md), an `IOError` subclass; incoming exhaustion
rejects admission without spawning a worker. Throwing aggregate and pending
connection admission failures use the same type.

`election-history` independently bounds retained commit records, including active
committed entries and completed peers still protected against delayed unidentified
reservations. Zero disables new history reservations, not physical reservations.
History exhaustion raises `ResourceLimitExceeded` without evicting existing protection; resolving
or retiring the old cohort releases history capacity. Neither limit constrains the
other's configured value. See [network.md](network.md) for transition timing.

Limits are independent: pending streams need not be less than total streams, a
window need not hold a full DATA frame, and a control queue need not hold the largest
allowed control payload. Each bound applies independently; small limits can make
some operations impossible rather than invalidate the configuration.

Stream rings borrow exact-capacity vectors lazily from `:std/io/bio/cache` on first
nonempty input and return them when ownership ends; see [stream.md](stream.md).
Buffer ceilings do not eagerly allocate memory. The default 128-stream cap allows
32 MiB of receive DATA and 32 MiB of outbound DATA buffering per connection, not
including metadata, control work, or transport buffers.

Invalid constructor fields raise contract exceptions. Checked generated setters
also enforce field contracts, but mutation while in use is unsupported. There is
no separate validation framework or live reconfiguration API.

## Exports

| Binding | Purpose |
| --- | --- |
| [`ConnectionLimits`](#connectionlimits) | Bound an individual connection. |
| [`NetworkConfig`](#networkconfig) | Configure leases, timeouts and limits. |
| [`NetworkLimits`](#networklimits) | Bound the network as a whole. |
| [`StreamLimits`](#streamlimits) | Bound an individual stream. |

## Reference

### Types and templates

#### ConnectionLimits

```scheme def
(defclass ConnectionLimits
  ((total-streams          :~ nonnegative-fixnum? :- :fixnum  := 128)
   (pending-streams        :~ nonnegative-fixnum? :- :fixnum  := 16)
   (renewing-streams       :~ positive-capacity?  :- :fixnum  := 16)
   (hello-payload          :~ positive-u32?       :- :integer := 4096)
   (data-payload           :~ positive-u32?       :- :integer := 16384)
   (control-payload        :~ positive-u32?       :- :integer := 65536)
   (pending-control-frames :~ positive-capacity?  :- :fixnum  := 256)
   (pending-control-bytes  :~ positive-capacity?  :- :fixnum  := 262144)
   (control-burst          :~ positive-capacity?  :- :fixnum  := 8)
   (stream-limits          :  StreamLimits                   := (StreamLimits)))
  final: #t)
```

Connection limits govern admission and the resources shared by the streams on one connection.

#### NetworkConfig

```scheme def
(defclass NetworkConfig
  ((connection-ttl            :~ positive-integer?   :- :integer := 3600)
   (stream-ttl                :~ positive-integer?   :- :integer := 3600)
   (handshake-timeout         :~ positive-integer?   :- :integer := 10)
   (stream-open-timeout       :~ positive-integer?   :- :integer := 10)
   (renewal-timeout           :~ positive-integer?   :- :integer := 10)
   (connection-input-timeout  :  IOTimeout                      := !NoTimeout)
   (connection-output-timeout :  IOTimeout                      := !NoTimeout)
   (stream-input-timeout      :  IOTimeout                      := !NoTimeout)
   (stream-output-timeout     :  IOTimeout                      := !NoTimeout)
   (scopes                    :? (List ScopeName)                := ["public"]))
  final: #t)
```

`ScopeName` is the internal type of an administrative name accepted by
[`scope-name?`](../address.md#scope-name). The default list contains
only `"public"`. Earlier serialized configurations can supply `#f`.

`(NetworkConfig)` creates the configuration with the defaults below. Supply keyword arguments to override individual fields.

#### NetworkLimits

```scheme def
(defclass NetworkLimits
  ((pending-connections  :~ nonnegative-fixnum? :- :fixnum := 32)
   (election-history     :~ nonnegative-fixnum? :- :fixnum := 256)
   (total-connections    :~ nonnegative-fixnum? :- :fixnum := (##greatest-fixnum))
   (inbound-connections  :~ nonnegative-fixnum? :- :fixnum := (##greatest-fixnum))
   (outbound-connections :~ nonnegative-fixnum? :- :fixnum := (##greatest-fixnum))
   (total-streams        :~ nonnegative-fixnum? :- :fixnum := (##greatest-fixnum))
   (inbound-streams      :~ nonnegative-fixnum? :- :fixnum := (##greatest-fixnum))
   (outbound-streams     :~ nonnegative-fixnum? :- :fixnum := (##greatest-fixnum))
   (connection-limits    :  ConnectionLimits              := (ConnectionLimits)))
  final: #t)
```

Network limits constrain shared resources across connections.

#### StreamLimits

```scheme def
(defclass StreamLimits
  ((recv-window     :~ positive-u32-power-of-2?      :- :integer := 262144)
   (outbound-buffer :~ positive-capacity-power-of-2? :- :fixnum  := 262144))
  final: #t)
```

Stream limits constrain the windows and buffers used for one stream.
