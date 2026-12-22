# Network stream snapshots

`:std/ensemble/network/snapshot` defines readable metadata without live resource
references. It is re-exported by the public Network, Host, and Inspect facades.

A console can display a snapshot after the corresponding connection has
closed. For an operation on a live stream, go back to the owning component and
ask for its current state.

```scheme
(import :std/ensemble/network/snapshot)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`StreamInfo`](#streaminfo) | Describe a stream's peer, endpoints and protocol without retaining its I/O handles. |

## Reference

### Types and templates

#### StreamInfo

```scheme def
(defclass StreamInfo
  ((peer         :  :string)
   (address      :  Address)
   (peer-address :  Address)
   (id           :  :integer)
   (protocol     :  :string)
   (direction    :~ (one-of ,DIRECTION-IN ,DIRECTION-OUT) :- :fixnum)
   (expire       :  :integer))
  final: #t)
```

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
