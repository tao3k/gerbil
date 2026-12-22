# Host control messages

These protocol identifiers and result types distinguish Host control traffic
from application messages. A transport authorization error belongs to the
delivery operation.

When a request fails, first determine whether delivery succeeded. A reply from
the service means its application protocol ran. A Host delivery failure can
occur before the service sees the request.

```scheme
(import :std/ensemble/host/proto)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`!TransportAuthorizationError`](#transportauthorizationerror) | Local reply from the sender to its waiting actor. |
| [`actor:/ensemble/host/root`](#actorensemblehostroot) | Reserved Host service actor name. |
| [`host-error-remote-unavailable`](#host-error-remote-unavailable) | Unavailable remote route code. |
| [`host-error-unknown-actor`](#host-error-unknown-actor) | Unknown local actor code. |
| [`host-error-unsupported-group`](#host-error-unsupported-group) | Unsupported group route code. |
| [`proto:/ensemble/actor`](#protoensembleactor) | Actor transport protocol identifier. |
| [`proto:/ensemble/host`](#protoensemblehost) | Host delivery-error namespace. |

See also [Ensemble Host](../host.md).

## Reference

### Types and templates

#### !TransportAuthorizationError

```scheme def
(defstruct (!TransportAuthorizationError !Error)
  ((cause :- AuthorizationRequired))
  final: #t
  constructor: :init!)
```

Local reply from the sender to its waiting actor. The typed cause records
which transport operation failed before this request could be published.

### Constants

#### actor:/ensemble/host/root

```scheme def
(def actor:/ensemble/host/root "/ensemble/host/root")
```

Reserved Host service identity. A backing service actor is optional.

See [`actor:/ensemble/host/root`](../host.md#actorensemblehostroot) in the Ensemble Host reference.

#### host-error-remote-unavailable

```scheme def
(def host-error-remote-unavailable 1)
```

See [`host-error-remote-unavailable`](../host.md#host-error-codes) in the Ensemble Host reference.

#### host-error-unknown-actor

```scheme def
(def host-error-unknown-actor 0)
```

See [`host-error-unknown-actor`](../host.md#host-error-codes) in the Ensemble Host reference.

#### host-error-unsupported-group

```scheme def
(def host-error-unsupported-group 2)
```

See [`host-error-unsupported-group`](../host.md#host-error-codes) in the Ensemble Host reference.

#### proto:/ensemble/actor

```scheme def
(def proto:/ensemble/actor "/ensemble/actor/v0")
```

Actor transport is distinct from the Host delivery-error namespace.

See [`proto:/ensemble/actor`](../host.md#protoensembleactor) in the Ensemble Host reference.

#### proto:/ensemble/host

```scheme def
(def proto:/ensemble/host "/ensemble/host/v0")
```

Protocol namespace for Host delivery errors.

See [`proto:/ensemble/host`](../host.md#protoensemblehost) in the Ensemble Host reference.
