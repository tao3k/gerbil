# Host Configuration

## Overview

`:std/ensemble/host/config` aggregates network settings, the maximum actor-message
payload and a memory budget, then derives connection and stream capacity from
those configured values. It is also re-exported by `:std/ensemble/host`.
`new-host` consumes a normalized snapshot and configures its internally owned
Network. Normalization itself allocates no Network and implements no remote routing.

A larger maximum message size can change how many streams fit in the same
budget. Inspect the normalized configuration before starting the Host when
tuning these settings together.

```scheme
(import :std/ensemble/host/config)
```

### Configuration

`HostConfig` aggregates `SupervisorConfig`, nullable `ResolverConfig`, and nullable
`PublisherConfig` as `supervisor-config`, `resolver-config`, and `publisher-config`.
Normalization retains these policy objects. The Host constructor uses them as the
defaults for its component configuration arguments; explicit arguments override
them. Publication still starts automatically only when announced addresses are
supplied, unless explicitly enabled through the constructor argument.

`network-config` holds a [NetworkConfig](../network/config.md), containing timeouts
and TTLs. `network-limits` holds a [NetworkLimits](../network/config.md), containing
pending-connection limits and nested `ConnectionLimits`/`StreamLimits`. These are
the settings used by the internally constructed Network, not parallel copies of
its configuration surface. Host makes a private NetworkLimits copy to clamp its
aggregate/directional capacities while retaining nested connection limits.

`message-ttl` selects the positive exact lifetime, in seconds, assigned once when
an outgoing envelope omits expiration (default **60**). `actor-output-timeout` is
the positive finite publication budget for actor streams (default **10 seconds**).
It does not change the default timeout of every Network stream.

The source recovery policy uses `recovery-attempts` total establishment attempts per cycle (default **3**,
maximum **1024**), including the initial attempt. `retry-delay-initial` and
`retry-delay-maximum` default to **0.25** and **2 seconds**. Cooldown starts at
`cooldown-initial` (default **5 seconds**) and is capped by `cooldown-maximum`
(default **60 seconds**). Duration values may be fractional but must be positive
and finite; each initial bound must not exceed its maximum.

Retry jitter is uniform in `[base/2, base]`; bases double to the retry maximum.
Cooldown has no jitter. Failure history survives empty queues, and only successful
publication resets retry/cooldown backoff. The scheduler uses a fixed five-minute
idle policy and no per-peer timer threads.

`maximum-message-size` is the maximum **uncompressed serialized envelope payload**,
excluding the four-byte message prefix. It applies to each local actor-message
reader or writer. The default is **262140 bytes** (256 KiB minus four), and the
portable valid range is **0 through 268435452**, matching message I/O. This is not
a network DATA-frame size: a message may span multiple DATA frames.

For example, smaller rings and messages leave room for more simultaneous work:

```scheme
(import :std/ensemble/host
        :std/ensemble/network/config)

(def config
  (normalize-host-config
   (HostConfig
    memory-budget: 1073741824
    maximum-message-size: 65532
    network-config: (NetworkConfig connection-ttl: 1800)
    network-limits:
    (NetworkLimits
     connection-limits:
     (ConnectionLimits
      stream-limits: (StreamLimits recv-window: 65536 outbound-buffer: 131072))))))
```

Normalization returns a new aggregate without mutating its input. It retains the
supplied nested configuration objects by reference, preserves the message limit,
and recomputes all derived fields. Treat the entire aggregate, including nested
settings, as immutable while in use. Re-normalize after tuning any input settings;
otherwise stored costs and capacities no longer describe them.

### Budget Policy

An explicit `memory-budget` is an exact byte count and bypasses OS detection,
including when it is invalid. If omitted (`#f`), normalization probes
[`available-memory`](../../os/memory.md) once and uses its integer quotient by
`memory-divisor:` (default **4**).
Probe failures propagate; deployments with unsupported accounting layouts or
hidden cgroup ancestors should supply an explicit budget.

The resolved object retains its budget, so normalizing it again does not probe
again. The budget remains the planning ceiling; changing buffer settings changes
the estimated unit costs and therefore the capacities that fit within it.

Programmers can override the sizing policy through normalization keywords. For
example, a large registry/resolver server can allow more simultaneous resources
and dedicate half of detected available memory to the planning budget:

```scheme
(normalize-host-config (HostConfig)
                       max-connections: 4096
                       max-streams: 32768
                       memory-divisor: 2)
```

The ceilings still require sufficient budget and local per-connection capacity;
raising a ceiling does not force its allocation. `memory-divisor:` must be a
positive exact integer and does not rescale an explicit or already resolved budget.
These keyword overrides are per normalization call, not stored input fields.
Pass the same ceilings when re-normalizing if they should remain in force.

### Allocation Accounting

Configured byte storage is accounted for directly, using the message-I/O helper
for its actual power-of-two rounding:

```text
message-buffer-size = next-power-of-two(maximum-message-size + 4)

connection-memory = pending-control-bytes
                  + max(control-payload, data-payload)
                  + 2 * hello-payload
                  + 2 * control-payload
                  + 2 * frame-header-size
                  + connection-overhead-estimate

stream-memory = recv-window + outbound-buffer
              + message-buffer-size
              + default-zlib-wrapper-buffer-size
              + zlib-state-estimate + stream-overhead-estimate
```

Both ring capacities are already power-of-two values validated by `StreamLimits`;
they are not rounded again. Normalization also requires the receive window to fit
the runtime's native fixnum capacity, as stream construction does. Rings allocate
lazily, but the plan counts both at
full capacity. There is one local message controller per directional actor stream,
not a reader/writer pair, and the receive window is not a third network buffer.
The zlib wrapper uses the current IO default buffer size, **32 KiB**.

The control-byte budget already charges outbound control headers, staged/queued
payloads and the selected in-flight control. The connection reader owns one current
payload, bounded by the larger DATA/control ceiling. DATA output borrows a stream
ring rather than allocating another DATA payload. The two additional headers are
the reader header and an outbound DATA header, currently **13 bytes each**. Both
local and peer HELLO encodings remain on the retained handshake candidate, hence
the `2 * hello-payload` term. The same candidate retains both serialized AUTH
bundles; `2 * control-payload` reserves their byte storage separately from the
current input payload and outbound queue. This is a configured upper bound, not
a claim that each actual handshake uses that many bytes.

Only the remaining costs are estimates: **192 KiB per connection**, **224 KiB per
stream**, and **256 KiB native zlib state per stream**. The latter uses the typical
deflater cost for either direction; an inflater is typically smaller. These are
inspectable implementation allowances, not configurable byte buffers or measured
hard bounds. With default settings, `connection-memory` is **663578 bytes** and
`stream-memory` is **1310720 bytes**. Increasing a message limit by one byte across
an allocation boundary can double its message buffer.

### Capacity Sizing

Let `B` be the resolved budget, `C` the derived connection cost, `S` the derived
stream cost, and `L` the configured per-connection `total-streams` limit:

```text
ratio               = min(8, L)
minimum-connections = max(2, ceil(4 / L))
minimum-budget      = minimum-connections*C + 4*S
connections         = min(max-connections, max(minimum-connections, floor(B / (C + ratio*S))))
streams             = min(max-streams, connections*L, floor((B - connections*C) / S))
estimated-memory    = connections*C + streams*S
```

Host normalization requires `L > 0`; a network configuration that disables all
streams cannot supply useful actor-message capacity. The minimum budget provides
at least two connections and four streams. With `L = 1`, four connections are
needed; otherwise two suffice. The default minimum is **6570036 bytes**, but it
changes with the configured allocations. Smaller budgets raise a contract violation.

Eight streams per connection is a sizing ratio, not a per-connection override or
preallocation. Aggregate ceilings default to **512 connections** and **4096 streams**,
overridable with `max-connections:` and `max-streams:`. They are not targets every
machine reaches. Both must be fixnums and accommodate the useful minimum: at least
`minimum-connections` connections and four streams. A smaller local stream limit lowers the reachable
aggregate stream ceiling. With default settings, reaching both ceilings requires
**5708461056 bytes** of budget.

Inbound caps are `floor(3 * aggregate / 4)`, preserving at least one quarter for
outbound work. Outbound caps equal aggregate caps. Both directions must obey the
shared aggregate cap; directional capacities must not be added together. There is
no separate peer-count cap.

### Limits And Integration

Exact configured buffer terms do **not** make this a hard RSS or whole-process
memory guarantee. Queued envelope object graphs, actor mailboxes, application
allocations, decoded credentials, concurrent handshake/renewal serialization
scratch, TLS/kernel socket memory, cache retention and GC are not exactly bounded
by these formulas. Pending/renewing stream counts constrain concurrency but are
not eagerly allocated byte buffers. Timeouts, election-history counts and other
non-buffer network settings are retained, not converted to invented byte costs.

Network-owned accounting counts pending establishment and admitted work under the
**same aggregate capacities**, retaining charges until actual cleanup. Network-specific
pending caps remain additional constraints, not extra capacities to add to the Host
plan. The Host monitor's advisory `allow-*` checks are not reservations. Pending handshake storage is not a
separately proven bound in this estimate. Logical streams do not consume socket
FDs; listeners, pending/closing sockets and other files still do.

Host construction and shutdown ownership are documented in [Host](../host.md).
Host admits `/ensemble/actor/v0` and implements direct actor delivery, with bounded
resolver discovery on an address miss. ResolverConfig and initial upstream Handles are
constructor inputs rather than duplicate HostConfig fields. They do not add transport
capacity: resolver sends share existing peer/queue/Network limits and may fail at capacity.
Required static bootstrap keeps upstream delivery on the local-address path. Resolver
worker counts are not converted into a claimed whole-process memory bound.
Admission preparation uses `message-ttl` and the per-peer outbound queue bound
(`outbound-queue-limit`, default 256 plus the one worker-owned current envelope,
maximum 65536; the count does not bound arbitrary queued payload heap). The
recovery settings are validated, preserved through constructor normalization, and
used directly by the bounded sender/scheduler. The idle-retirement interval is
a fixed policy constant, not an additional configuration knob. No new compression
or message-controller buffer is introduced by cooldown-only records; the sizing
formulas remain estimates and do not bound queued/detached payload graphs.

## Exports

`HostConfig` has a `defobject-untaint` method for format/serde readers. Reading
validates slot contracts recursively; normalization still validates policy and
sizes capacity for the target machine.

| Export | Description |
| --- | --- |
| [`HostConfig`](#hostconfig) | Aggregate input settings and normalized capacity snapshot. |
| [`normalize-host-config`](#normalize-host-config) | Resolve the budget and size configured resources. |

## Reference

### Types and templates

#### HostConfig

```scheme def
(defclass HostConfig
  ((address-book-path             : :string := ":memory:")
   (address-book-cleanup-interval : :real := 60)
   (network-config                : NetworkConfig := (NetworkConfig))
   (network-limits                : NetworkLimits := (NetworkLimits))
   (supervisor-config             : SupervisorConfig := (SupervisorConfig))
   (resolver-config               :? ResolverConfig := (ResolverConfig))
   (publisher-config              :? PublisherConfig := (PublisherConfig))
   (maximum-message-size          : :fixnum := 262140)
   (message-ttl                   : :integer := 60)
   (actor-output-timeout          : :real := 10)
   (outbound-queue-limit          : :fixnum := 256)
   (recovery-attempts             : :fixnum := 3)
   (retry-delay-initial           : :real := .25)
   (retry-delay-maximum           : :real := 2)
   (cooldown-initial              : :real := 5)
   (cooldown-maximum              : :real := 60)
   (memory-budget                 :? :integer := #f)
   (message-buffer-size           : :fixnum := 0)
   (connection-memory             : :integer := 0)
   (stream-memory                 : :integer := 0)
   (estimated-memory              : :integer := 0)
   (total-connections             : :fixnum  := 0)
   (inbound-connections           : :fixnum  := 0)
   (outbound-connections          : :fixnum  := 0)
   (total-streams                 : :fixnum  := 0)
   (inbound-streams               : :fixnum  := 0)
   (outbound-streams              : :fixnum  := 0))
  final: #t)
```

`(HostConfig network-config: ... network-limits: ... maximum-message-size: ... memory-budget: ...)`

Input fields:

| Field | Type | Default |
| --- | --- | --- |
| `address-book-path` | string | `":memory:"`; use a filesystem path for persistence. |
| `address-book-cleanup-interval` | positive finite real | 60 seconds. |
| `network-config` | `NetworkConfig` | Fresh default `NetworkConfig`. |
| `network-limits` | `NetworkLimits` | Fresh default `NetworkLimits`, including nested limits. |
| `supervisor-config` | `SupervisorConfig` | Fresh default `SupervisorConfig`. |
| `resolver-config` | nullable `ResolverConfig` | Fresh default `ResolverConfig`. |
| `publisher-config` | nullable `PublisherConfig` | Fresh default `PublisherConfig`. |
| `maximum-message-size` | fixnum | 262140 payload bytes; validated during normalization. |
| `message-ttl` | positive exact integer | 60 seconds. |
| `actor-output-timeout` | positive finite real | 10 seconds. |
| `outbound-queue-limit` | positive fixnum | 256; maximum 65536. |
| `recovery-attempts` | positive fixnum | 3; maximum 1024. |
| `retry-delay-initial` | positive finite real | 0.25 seconds. |
| `retry-delay-maximum` | positive finite real | 2 seconds. |
| `cooldown-initial` | positive finite real | 5 seconds. |
| `cooldown-maximum` | positive finite real | 60 seconds. |
| `memory-budget` | nullable exact integer | `#f`, resolved from available memory. |

The address-book path must be nonempty and contain no NUL. The storage backend
requires a plain path, not a SQLite URI. Both book settings survive normalization.
Book limits follow the supplied ResolverConfig, or default AddressBookLimits when
discovery is disabled.

Derived fields default to zero and are meaningful only after normalization:

| Field | Meaning |
| --- | --- |
| `message-buffer-size` | Rounded controller allocation, including prefix. |
| `connection-memory` | Per-connection configured byte storage plus estimated overhead. |
| `stream-memory` | Per-stream configured byte storage plus estimated overhead. |
| `estimated-memory` | Total bytes attributed to derived capacities. |
| `total-connections` | Aggregate connection cap. |
| `inbound-connections` | Inbound connection cap. |
| `outbound-connections` | Outbound connection cap, subject to aggregate cap. |
| `total-streams` | Aggregate stream cap. |
| `inbound-streams` | Inbound stream cap. |
| `outbound-streams` | Outbound stream cap, subject to aggregate cap. |

Capacity fields and the portable message buffer size are fixnums. Other byte
counts use generic exact integers. Generated class construction, predicate and
field access bindings are exported together. Network types remain available from
`:std/ensemble/network/config` rather than being re-exported by this module.

### Procedures

#### normalize-host-config

```scheme def
(def (normalize-host-config (config : HostConfig)
                            max-connections: (max-connections : :fixnum := 512)
                            max-streams:     (max-streams     : :fixnum := 4096)
                            memory-divisor:  (memory-divisor  : :integer := 4))
  => HostConfig)
```

Validate the message limit, resolve an omitted budget once, compute configured
unit costs, and return a fresh aggregate with derived capacities. Explicit budgets
never invoke the probe. Invalid keyword values, ceilings below useful capacity,
invalid message limits, non-native receive windows, zero local stream capacity or
insufficient budgets raise a contract violation; detection errors propagate.
The estimate never exceeds the accepted budget, but excludes the costs described
above. Nested settings are retained by reference, not copied or modified.
No sockets, actors, message buffers or persistent resources are allocated.
