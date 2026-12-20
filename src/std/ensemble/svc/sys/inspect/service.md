# Inspect service actor

`:std/ensemble/svc/sys/inspect/service` supplies the supervised inspection actor.

## Exports

| Export | Reference |
| --- | --- |
| `new-inspect-params` | [Constructor](#new-inspect-params) |

## Reference

### new-inspect-params

`(new-inspect-params [config = #f] directory: (service-directory actor:/sys/inspect)) => ActorParams`

False config selects `InspectConfig` defaults. Captures the absolute service
directory, creates it on entry, and borrows `current-server`. Posts readiness
before entering its control loop, without querying other services. The Server
adds dependencies and owns startup/shutdown order.

Requests run in bounded owned actor threads. The controller implements standard
status, ping, and shutdown; shutdown drains workers before returning. Per-query
errors and failed replies do not crash the controller. The service never closes
its borrowed Server or Host. Logging uses `/ensemble/svc/sys/inspect`.
