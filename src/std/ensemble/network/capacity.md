# Private Network Capacity

Implementation-only accounting shared by Network connection ownership and its
connections' stream opening lifetimes. This module is not part of the public facade.

## Exports

| Export | Reference |
| --- | --- |
| `NetworkCapacity` and generated bindings | [NetworkCapacity](#networkcapacity) |
| `network-capacity-reserve!` | [Reservation](#network-capacity-reserve) |
| `network-capacity-release!` | [Release](#network-capacity-release) |

## Ownership

Network creates two pools from `NetworkLimits`, one for connections and one for
streams. Each pool tracks total, inbound and outbound occupancy. Admission checks
both applicable ceilings atomically before incrementing, avoiding fixnum overflow.
The capacity mutex is innermost after Network, election-owner or connection-parent
mutexes. No callbacks, IO, joins or acquisition of other locks occur inside it.

The lifetime owner records whether it holds a charge. Transferring ownership does
not touch the counters. Cancellation is not release: physical cleanup, callbacks
and stream protocol ownership must finish first. See [configuration](config.md#resource-limits).

## Reference

### NetworkCapacity

Final private typed class with immutable nonnegative fixnum ceilings `limit`,
`inbound-limit` and `outbound-limit`, validated by the supplying `NetworkLimits`.
The `total`, `inbound` and `outbound` counters start at zero. The `mutex` serializes
all counter access. Generated setters are for implementation/test fixtures, not
live reconfiguration.

### network-capacity-reserve!

`(network-capacity-reserve! capacity direction)` returns a boolean. Direction must
be `DIRECTION-IN` or `DIRECTION-OUT`. Success owns one total and directional charge;
failure leaves every counter unchanged. The caller reserves before allocating
retained work and releases if allocation or spawning fails before handoff.

### network-capacity-release!

`(network-capacity-release! capacity direction)` returns void and releases one
previously reserved charge. Exactly one lifetime owner calls this exactly once;
idempotence is implemented by owner flags, not by silently ignoring underflow.
