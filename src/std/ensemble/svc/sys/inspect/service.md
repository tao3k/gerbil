# Inspect service actor

Configure the supervised actor that answers [Inspect](../inspect.md)
requests. It uses the running Server’s own records to report the state
of actors, streams and other resources.

The actor handles requests for many kinds of resources. To see how a
particular result is assembled, follow the request to the [snapshot
procedures](snapshot.md).

```scheme
(import :std/ensemble/svc/sys/inspect/service)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`new-inspect-params`](#new-inspect-params) | Build the supervised actor parameters for the inspection service. |

## Reference

### Procedures

#### new-inspect-params

```scheme def
(def (new-inspect-params (config :? InspectConfig := #f)
                         directory: (directory : :string := (service-directory actor:/sys/inspect)))
  => ActorParams)
```

False config selects `InspectConfig` defaults. Captures the absolute service
directory, creates it on entry, and borrows `current-server`. Posts readiness
before entering its control loop, without querying other services. The Server
adds dependencies and owns startup/shutdown order.

Requests run in bounded owned actor threads. The controller implements standard
status, ping, and shutdown; shutdown drains workers before returning. Per-query
errors and failed replies do not crash the controller. The service never closes
its borrowed Server or Host. Logging uses `/ensemble/svc/sys/inspect`.
