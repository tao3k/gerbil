# Network stream snapshots

`:std/ensemble/network/snapshot` defines readable metadata without live resource
references. It is re-exported by the public Network, Host, and Inspect facades.

## Exports

| Export | Reference |
| --- | --- |
| `StreamInfo` | [StreamInfo](#streaminfo) |

## Reference

### StreamInfo

| Slot | Value |
| --- | --- |
| `peer` | Remote host DID string |
| `address` | Local connection endpoint Address |
| `peer-address` | Remote connection endpoint Address |
| `id` | Integer stream ID, scoped to the connection |
| `protocol` | Protocol string |
| `direction` | `DIRECTION-IN` or `DIRECTION-OUT` |
| `expire` | Negotiated expiration in absolute Unix seconds |

The class supports `defobject-untaint`. Treat fields as immutable. A record carries
no IO or control authority and does not keep a stream live. `Network.streams`
returns admitted application and actor-transport streams, excluding pending opens,
closed/retired IO, and expired authority. A half-close may retain an active stream.
