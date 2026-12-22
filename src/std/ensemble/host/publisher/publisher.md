# Host Publisher Actor

## Overview

`:std/ensemble/host/publisher/publisher` implements the private publisher owned by Host.
Its single mailbox owner serializes desired announcements, registry membership and
bootstrap route updates, and schedules registration RPCs in owned subactors.

A configuration change can arrive while a publication is in progress. The
publisher keeps the desired state together so that subsequent work uses the
latest announcement and set of registries.

```scheme
(import :std/ensemble/host/publisher/publisher)
```

### Logging

The `/ensemble/host/publisher` logger emits DEBUG events for startup/shutdown,
announcement and registry updates, snapshot refreshes, publication attempts and receipts,
ordering conflicts and retry scheduling. Events identify the Host or target registry,
issuance/expiry and next due time where relevant. Announcement updates log address and
alias counts rather than registration payloads. Recoverable transport/storage timeouts
stay at DEBUG; unexpected owner or cleanup failures use ERROR.

### Publication And Ordering

Startup creates a finite registration from explicit addresses and aliases and persists
it through the normal AddressBook dynamic update before sending it to targets. Every
target in a cycle receives the same semantic snapshot. Regular refresh uses the
[configured jittered interval](interface.md#publisherconfig); startup and content changes
are prompt, subject to issuance ordering. Startup sends to all targets
immediately. Allow for bursts when publishers start or reconnect together.

Each active attempt is a `spawn-host-thread` actor using the existing `->>>` RPC
helper. That helper owns correlation and the reply wait; the publisher owner remains
available for control messages. There is at most one worker per registry Handle, and
the total number of workers is capped by `maximum-registries`, including removed
memberships. Workers wait for a start message until the owner has recorded them. The
owner joins a completed worker before applying its result or admitting replacement work.
Ticks also run under sustained mailbox traffic. Storage IO remains synchronous and may
delay the owner; it has no hard real-time latency guarantee under stalled storage.

An attempt's expiry is the earlier of announcement expiry and RPC timeout rounded up
to an integer Unix second. That rounding can add less than one second. Timeout, transport
failure, a registry `!Error`, or an invalid response schedules a capped jittered retry of
the identical, once-encoded snapshot. Public error text is not parsed for machine
classifications. Retry never extends the old registration lease. Refresh and retry
scheduling read the clock after storage operations; a worker starts its own deadline
when it begins its RPC. Expired snapshots are not submitted after a storage stall.

Receipt acceptance requires the expected registry Host DID, current membership identity
and current snapshot identity. Response actors may have different names from the
registry's service alias. The registration-result validator checks semantic echoes and
bounded strictly-newer stale receipts. The first correlated reply completes the RPC;
an invalid reply causes backoff, not a renewed wait. Later replies go to the completed
worker and cannot affect a replacement attempt.

Local storage ordering conflicts defer issuance. Storage timeouts back off from the
failure time. Other storage failures, including a retired/closed AddressBook, stop the
owner and are retained for `close`; arbitrary exceptions are not retried indefinitely.
Unexpected worker exceptions are likewise retained. Failure slots hold the exception
directly; `#f` means no failure.

A stale receipt supplies an ordering hint without being cached. The actor defers fresh
issuance until real wall time exceeds the retained timestamp; it never fabricates a
future issuance. Local retained state and same-second conflicts enforce the same rule.
Ordinary wall-clock adjustments can shorten or lengthen waits.

### Lifetime

Host starts the actor through `spawn-host-thread` after its listeners are bound. The
publisher's actor state inherits Host bindings without changing the construction
caller's cached actor Host or ambient parameters. Each publication subactor carries the
same non-inherited [`host-thread-key`](../thread.md#host-thread-key), with role
`publisher`, and remains joinable until completion.

`!Shutdown` on standard `proto:/actor/control` optionally acknowledges and stops its loop.
Reply-delivery failures are logged separately and cannot prevent shutdown. The owner
joins all outstanding workers on both normal shutdown and failure; acknowledgement
alone is not a resource-release boundary. There is
no withdrawal; accepted finite registrations expire normally. Host's fresh lifecycle
actor sends a one-way control message and joins the owner before Network/borrowed dependency
cleanup. A timeout while storage is busy does not authorize releasing its resources.
Host close from a publisher-owned thread is rejected before Host state changes.

## Exports

| Export | Description |
| --- | --- |
| [`new-publisher`](#new-publisher) | Internal publisher constructor used by Host. |

## Reference

### Procedures

#### new-publisher

```scheme def
(def (new-publisher (book       : AddressBook)
                    (config     : PublisherConfig)
                    (addresses  : List)
                    (aliases    : List)
                    (registries : List))
  => Publisher)
```

`new-publisher` validates a
settings snapshot and desired static template against the book, admits target Handles
using their static routes, registers the publisher alias, and returns a tagged ready
result to Host. `book` is borrowed; publisher shutdown does not close it. Host catches
startup failure and preserves caller ownership when construction fails. Startup
uses the standard Completion success/error handoff; failed startup joins the
owner before returning the original error.
