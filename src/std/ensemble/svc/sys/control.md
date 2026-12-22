# Server process control

## Overview

`:std/ensemble/svc/sys/control` provides the `/sys/control/v0` actor and client
facade for requesting process shutdown or restart. The owning runner performs
ordered cleanup and process replacement outside the service actor.

A successful request tells the caller that the runner has work to do. The old
process must still finish shutting down its services before a replacement can
start.

```scheme
(import :std/ensemble/svc/sys/control)
```

### Ownership and acceptance

The runner creates a fresh `Completion` for each Server lifetime and passes it to
`new-control-params`, together with its restart validation procedure. The service
posts accepted actions; the runner may complete it exceptionally for terminal
failure. The first outcome wins atomically. Keep that completion across supervised
incarnations of the control actor and never reset it during the Server lifetime.

Restart preparation validates and normalizes replacement paths before acceptance.
It must not stop services or launch a process. A rejected request returns an actor
error and leaves admission open. An accepted request sends its successful reply,
then posts a `ControlAction`. Further process requests are rejected, including
after an actor restart. `Control.status` reports the accepted action while the
service is still reachable.

The runner waits for the action, closes the Server, and only after successful
cleanup exits or replaces the process. Existing Server close owns service order,
Host/storage cleanup and lifetime-lock release. If close fails, do not execute
the replacement; retain ownership and apply the runner's failure policy. The
[Server runner](../../server/runner.md) implements this ownership and raw exec.

A successful method return means accepted, not completed. Reply submission
precedes handoff; it does not guarantee delivery across a connection failure.
A terminal failure racing that submission can select failed shutdown instead.
A timeout is therefore an unknown outcome, not evidence that no action was
accepted. The client does not automatically retry process requests.

Stopping the control actor via `shutdown-actor` only stops that service. It does
not post a process action. Process requests use the versioned service protocol;
status, ping and actor shutdown use the existing actor control protocol.

### Example registration

```scheme
(def pending (make-completion 'server-process-control))
(def server
  (new-server home passphrase
    system: [(cons actor:/sys/control
               (lambda (_)
                 (new-control-params pending
                   prepare-restart: validate-server-restart)))]))

;; In the owning runner, outside all supervised service threads:
(def action (completion-wait! pending))
(server.close)
;; Apply action using the runner's saved/validated launch configuration.
```

The example assumes the Server and Completion APIs are imported and
`validate-server-restart` implements the deployment's validation policy. A
standalone binary need not have a Gerbil installation; that policy must reject
unsupported installation replacements before acknowledging the request.

## Exports

| Binding | Purpose |
| --- | --- |
| [`Control`](control/interface.md#control), [`RestartParams`](control/interface.md#restartparams), [`ControlAction`](control/interface.md#controlaction), [`ControlStatus`](control/interface.md#controlstatus) | Control the Server process and inspect pending actions. |
| [`actor:/sys/control`](control/interface.md#actor-and-protocol-names), [`proto:/sys/control`](control/interface.md#actor-and-protocol-names) | Identify the control actor and its request protocol. |
| [`new-control-client`](control/client.md#new-control-client) | Create a client for the control service. |
| [`new-control-params`](control/service.md#new-control-params) | Build the supervised actor parameters for the control service. |

The facade re-exports the documented interface, client and service bindings above.
