# Operating system interfaces

Use these modules for operating system devices, processes and signals.
For portable buffered streams start with [standard I/O](io.md).
For running a command with shell syntax see [`:std/shell`](shell.md).
Availability of the native bindings depends on the platform and build.

For example, a pipeline assembled from external commands needs a way to
connect their descriptors, start children and collect their exit status. These
modules expose those operations individually.

## Modules

| Import | Use it to |
| --- | --- |
| [`:std/os/process`](os/process.md) | Launch a process, handle its streams and wait for its exit. |
| [`:std/os/exec`](os/exec.md) | Replace the current program image. |
| [`:std/os/pid`](os/pid.md) | Work with process identifiers. |
| [`:std/os/pipe`](os/pipe.md) | Connect a reader and writer using a pipe. |
| [`:std/os/pty`](os/pty.md) | Allocate a pseudoterminal. |
| [`:std/os/device`](os/device.md) | Read, write and close native devices. |
| [`:std/os/file`](os/file.md) | Open, seek and synchronize files. |
| [`:std/os/fcntl`](os/fcntl.md) | Inspect or change descriptor flags. |
| [`:std/os/flock`](os/flock.md) | Coordinate access with file locks. |
| [`:std/os/memory`](os/memory.md) | Work with native memory. |
| [`:std/os/shared-memory`](os/shared-memory.md) | Share 64-bit cells, changed atomically, among processes. |
| [`:std/os/socket`](os/socket.md) | Create and operate on sockets. |
| [`:std/os/sockaddr`](os/sockaddr.md) | Represent native socket addresses. |
| [`:std/os/sockopt`](os/sockopt.md) | Configure socket options. |
| [`:std/os/hostname`](os/hostname.md) | Read the system hostname. |
| [`:std/os/signal`](os/signal.md) | Work with signal numbers and masks. |
| [`:std/os/signal-handler`](os/signal-handler.md) | Install signal handlers. |
| [`:std/os/signalfd`](os/signalfd.md) | Receive Linux signal events through a file descriptor. |
| [`:std/os/inotify`](os/inotify.md) | Watch file changes on Linux. |
| [`:std/os/time`](os/time.md) | Access native time structures and clocks. |
| [`:std/os/error`](os/error.md) | Interpret operating system errors. |

## Platform boundaries

Check platform support before importing Linux-specific modules. For
temporary files and directories use [`:std/io/tempfile`](io/tempfile.md).
For ordinary timestamps and deadlines use the [time modules](time.md).
