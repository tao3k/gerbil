# Private Network Capacity

## Overview

Implementation-only accounting shared by Network connection ownership and its
connections' stream opening lifetimes. This module is not part of the public facade.

One connection can carry many streams. Inspect both counts when an opening
hits a limit, since room for another connection says little about the number
of openings already in progress.

```scheme
(import :std/ensemble/network/capacity)
```

### Ownership

Network creates two pools from `NetworkLimits`, one for connections and one for
streams. Each pool tracks total, inbound and outbound occupancy. Admission checks
both applicable ceilings atomically before incrementing, avoiding fixnum overflow.
The capacity mutex is innermost after Network, election-owner or connection-parent
mutexes. No callbacks, IO, joins or acquisition of other locks occur inside it.

The lifetime owner records whether it holds a charge. Transferring ownership does
not touch the counters. Cancellation is not release: physical cleanup, callbacks
and stream protocol ownership must finish first. See [configuration](config.md#resource-limits).

## Exports

| Binding | Purpose |
| --- | --- |
| [`NetworkCapacity`](#networkcapacity) | Track reservations against network resource limits. |
| [`network-capacity-release!`](#network-capacity-release) | Release a previously reserved charge. |
| [`network-capacity-reserve!`](#network-capacity-reserve) | Reserve capacity subject to the configured limits. |

## Reference

### Types and templates

#### NetworkCapacity

```scheme def
(defclass NetworkCapacity
  ((limit         : :fixnum)
   (inbound-limit : :fixnum)
   (outbound-limit : :fixnum)
   (total         : :fixnum := 0)
   (inbound       : :fixnum := 0)
   (outbound      : :fixnum := 0)
   (mutex         : :mutex := (make-mutex 'network-capacity)))
  final: #t)
```

Final private typed class with immutable nonnegative fixnum ceilings `limit`,
`inbound-limit` and `outbound-limit`, validated by the supplying `NetworkLimits`.
The `total`, `inbound` and `outbound` counters start at zero. The `mutex` serializes
all counter access. Generated setters are for implementation/test fixtures, not
live reconfiguration.

### Procedures

#### network-capacity-release!

```scheme def
(def (network-capacity-release! (self      : NetworkCapacity)
                                (direction : :fixnum))
  => :void)
```

`network-capacity-release!` returns void and releases one
previously reserved charge. Exactly one lifetime owner calls this exactly once;
idempotence is implemented by owner flags, not by silently ignoring underflow.

#### network-capacity-reserve!

```scheme def
(def (network-capacity-reserve! (self      : NetworkCapacity)
                                (direction : :fixnum))
  => :boolean)
```

`network-capacity-reserve!` returns a boolean. Direction must
be `DIRECTION-IN` or `DIRECTION-OUT`. Success owns one total and directional charge;
failure leaves every counter unchanged. The caller reserves before allocating
retained work and releases if allocation or spawning fails before handoff.
