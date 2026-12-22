# Capability service actor

The service actor receives administrative requests and applies them to the
Server's capability context. Its parameter constructor supplies the entry
point used by the supervisor.

The actor handles requests on behalf of the local Server. See the
[client](client.md) for the other end of the exchange and the
[interface](interface.md) for the public operations.

```scheme
(import :std/ensemble/svc/sys/cap/service)
```

## Exports

| Binding | Description |
| --- | --- |
| [`cap-thread`](#cap-thread) | Run the capability service loop that handles grants, verification and changes to roots and anchors. |
| [`new-cap-params`](#new-cap-params) | Configure the supervised capability service. |

See also [Capability administration service](../cap.md).

## Reference

### Procedures

#### cap-thread

```scheme def
(def (cap-thread (ready     : Completion)
                 (cap       : Cap)
                 (config    : CapConfig)
                 (directory : :string))
  => :void)
```

Run the capability service loop that handles grants, verification and changes to
roots and anchors.

#### new-cap-params

```scheme def
(def (new-cap-params (config :? CapConfig := #f)
                     directory: (directory : :string := (service-directory actor:/sys/cap)))
  => ActorParams)
```

See [`new-cap-params`](../cap.md#new-cap-params) in the Capability administration service reference.
