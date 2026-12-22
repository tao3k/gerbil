# Control service

`:std/ensemble/svc/sys/control/service` owns process-request admission and hands
one accepted action to the Server's external runner.

The handoff leaves the runner free to close the control service itself as part
of normal shutdown. Follow the [runner](../../../server/runner.md) for what
happens after admission.

```scheme
(import :std/ensemble/svc/sys/control/service)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`new-control-params`](#new-control-params) | Build the supervised actor parameters for the control service. |

## Reference

### Procedures

#### new-control-params

```scheme def
(def (new-control-params (pending : Completion)
                         prepare-restart: (prepare-restart : :procedure)
                         directory: (directory : :string := (service-directory actor:/sys/control)))
  => ActorParams)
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
