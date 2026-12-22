# System services

System services expose individual administrative operations on a
[Server](../server.md). Select the service for the operation and
import its module under `:std/ensemble/svc/sys`. Each module describes
its client interface and the permissions required to use it.

| Service | Operations |
| --- | --- |
| [`cap`](sys/cap.md) | Manage the Server's live capability context. |
| [`control`](sys/control.md) | Request shutdown or restart of the Server process. |
| [`exec`](sys/exec.md) | Manage native executable processes. |
| [`fs`](sys/fs.md) | Upload and download files under named roots. |
| [`inspect`](sys/inspect.md) | Examine the running Server without changing its state. |
| [`loader`](sys/loader.md) | Upload modules and load them into the running process. |
| [`logger`](sys/logger.md) | Administer logging and retrieve logs. |
| [`repl`](sys/repl.md) | Evaluate expressions and inspect exceptions remotely. |
| [`resolver`](sys/resolver.md) | Inspect and configure the Host resolver. |

For command-line access, see [`gxensemble`](../../../tools/gxensemble.md).
