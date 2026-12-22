# FS service actor

## Overview

`:std/ensemble/svc/sys/fs/service` owns filesystem roots and transfers through a
single control actor. Stream I/O runs in Host-owned handler actors.

The control actor keeps track of the roots and active transfers. This gives
shutdown a place to find outstanding work, even if the request that began a
transfer has already returned.

```scheme
(import :std/ensemble/svc/sys/fs/service)
```

### Ownership

Only the control actor changes the transfer list and admits mutations. A reserved
upload blocks replacement uploads and deletion of its destination or ancestors.
Each transfer wrapper arbitrates admission/removal/expiry with its mutex; its
completion follows resource cleanup. Completed transfers are pruned on admission,
and completion messages retire/join active handler threads. Failed transfers do
not crash the service. Shutdown unregisters pending transfers, closes accepted
streams to unblock IO, waits for completion, and joins active handler threads.

Filesystem request exceptions become `!Error` replies. Logging is shared with the
transfer module under `/ensemble/svc/sys/fs`, with lifecycle at INFO, transfer and
mutation detail at DEBUG, dispatch at VERBOSE, stream failures at WARN, and fatal
service errors at ERROR. No message envelope, token, or payload is logged.

## Exports

| Binding | Purpose |
| --- | --- |
| [`new-fs-params`](#new-fs-params) | Build the supervised actor parameters for the file service. |

## Reference

### Procedures

#### new-fs-params

```scheme def
(def (new-fs-params (config :? FSConfig := #f)
                    directory: (directory : :string := (service-directory actor:/sys/fs)))
  => ActorParams)
```

See the [public constructor](../fs.md#new-fs-params). A false config selects defaults.
Root initialization precedes readiness. The supervisor owns registration and restart;
actor-control handles shutdown and status. Runtime context is supplied by Server.
