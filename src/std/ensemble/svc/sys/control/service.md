# Control service

`:std/ensemble/svc/sys/control/service` owns process-request admission and hands
one accepted action to the Server's external runner.

## Exports

| Export | Reference |
| --- | --- |
| `new-control-params` | [Constructor](#new-control-params) |

## Reference

### new-control-params

```scheme
(new-control-params pending
  prepare-restart: prepare-restart
  directory: (service-directory actor:/sys/control))
;; => ActorParams
```

`pending` is a fresh `Completion`, retained by the runner across actor restarts.
The actor posts accepted `ControlAction` values. The owner may complete it
exceptionally for terminal failure; the first outcome wins. The owner waits on
the completion and must not reset it during that Server lifetime.

`prepare-restart` is a required local validation procedure accepting nullable
`RestartParams` and returning normalized `RestartParams` or `#f`. It runs in the
service directory and must validate the saved launch or requested replacement,
raising on unavailable executables/installations or unsupported replacement
modes. Normalize any relative paths explicitly; do not let them accidentally
inherit the control service's working directory. The procedure must not close
the Server, replace the process, or post the completion.

The actor serializes requests. Validation errors are logged and returned through
`with-service-reply`; successful reply submission precedes posting `pending`.
Startup uses the supervisor readiness completion. Shutdown uses `@shutdown` and
leaves process ownership with the runner. Events use `/ensemble/svc/sys/control`:
lifecycle and accepted process actions at INFO, request failures at DEBUG,
and request tracing at VERBOSE.
