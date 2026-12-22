# Listener Lifecycle

## Overview

`listener.ss` is an internal transport-lifecycle module for the network owner.
It uses only high-level `:std/io` socket operations. It does not authorize peers,
perform TLS or application handshakes, implement pending limits, or publish
connections. Its types and helper exports must not be re-exported by the public
network facade.

Follow `listener-thread` for the accept loop and `ListenerMonitor` for the
handoff of an accepted socket. A socket at that point still has to go through
the connection handshake.

```scheme
(import :std/ensemble/network/listener)
```

### Construction

`make-listener(owner, address)` calls `stream-listen`, which resolves DNS addresses
and dispatches internet and Unix endpoints. It retains the actual socket address
in `Listener.address`.
This includes the assigned port for TCP port-zero listeners. The existing std/io
backlog and socket-option defaults are used without private socket setup.

The listener owns its server socket, Unix sidecar lock when applicable, and one
accept thread. It borrows the `ListenerMonitor`. The owner must track listener
construction as network-owned work
until it either registers the result or closes it. Setup completes before the
accept worker starts, but callbacks may run before `make-listener` returns.
`Network.listen!` returns the listener's captured address after
registration and checks concurrent network closure before reporting success.

Unix listeners require a nonempty, NUL-free filesystem pathname. Construction
creates missing parent directories with `create-directory*` before opening the
sidecar lock. Existing directories are left unchanged; errors propagate normally.
Directories are not removed during cleanup.

Before binding `sock`, construction opens `sock.lock` without truncation or symlink
following and tries an exclusive advisory lock. It uses `open-file-writer/lock` with a zero
timeout: contention fails immediately with `Timeout`, without touching `sock`.
The lock file is created with mode 0600 when absent.

Once locked, an existing socket pathname is removed so an abandoned socket from
a previous run does not prevent startup. A non-following file-type check refuses
to delete regular files, directories, or symlinks. No socket inode tracking is
needed: cooperating listeners use the lock to establish ownership.

The lock stays held throughout the listener's lifetime. On construction failure
after the bind attempt starts, any socket pathname is cleaned up before the lock
is released. Shutdown closes the server socket, removes its pathname, releases
the lock, and notifies the owner. Cleanup still releases the lock if unlink fails.
The `.lock` file is never removed: it must remain a stable lock inode across runs.
The OS releases the lock when its last open handle closes, including process exit.

This is cooperative exclusion, not protection from processes bypassing the lock.
The socket and sidecar paths must stay under listener ownership; callers must not
rename or replace them externally. Filesystem errors propagate normally, and
non-socket paths are never treated as stale sockets.

### Listener Monitor

`ListenerMonitor` has two methods, called without the listener mutex:

- `accept!(listener, socket, claim!)` receives a newly accepted raw `StreamSocket`
  and returns a boolean. True transfers ownership; false without claiming makes
  the listener close that socket and continue accepting. The internal, nonescaping
  `claim!` callback takes no arguments and marks ownership transferred immediately,
  including if `accept!` subsequently raises. Network calls it after reserving
  capacity, before fallible job setup. A failed spawn closes the claimed socket
  outside the Network mutex and retires capacity only after cleanup; the listener
  must not close it again. An exception still aborts the listener and propagates
  unchanged, including `#f`. Without an explicit claim, the listener closes the
  socket on exception. Normal acceptance returns promptly after registering its
  worker, never running the handshake inline.
- `closed!(listener)` runs once after server-socket/Unix-path cleanup and lock
  release, before the accept worker exits. It lets the owner retire its listener registration.
  It runs even when acceptance or cleanup fails, and must return promptly.

TCP acceptance transfers a raw socket. The owner must use mutual TLS before
passing it to the network handshake driver. Both TLS and application handshake
must use the pending attempt's fixed deadline. An owner at capacity or already
closed returns false rather than creating unbounded pending work.

### Shutdown And Errors

`listener-close!` atomically marks closed on the first call, closes the server
socket to interrupt accept, and joins the worker outside the mutex. Close ignores
socket-close and join errors and returns void. An already closed listener is an
immediate no-op, including when its worker is still completing cleanup.
Calling close from an owner callback skips self-join; cleanup completes when that
callback returns. An owner requiring completion must explicitly join the worker,
even if close was already requested. Previously transferred sockets belong to the
owner and are not closed by listener shutdown.

Only an accept failure during requested shutdown is treated as normal. Exceptions
from owner callbacks and cleanup remain available through an explicit
`network-thread-join!`, even if the callback closed the listener first. The internal
worker result wrapper retains the exact exception, including `#f`; a raw native
join alone does not rethrow it. Unexpected worker failures are logged
through the one `/ensemble/network` logger with address context and
`exception: (exception->string e)`. No exception messages or irritants
are inspected to infer a recoverable cause. Cleanup still attempts socket close,
pathname cleanup, lock release, and owner notification if an earlier action raises.

## Exports

| Binding | Purpose |
| --- | --- |
| [`Listener`](#listener) | Track a managed listening socket. |
| [`ListenerMonitor`](#listenermonitor) | Receive accepted sockets and closure notifications. |
| [`listener-close!`](#listener-close) | Initiate listener shutdown. |
| [`listener-closed?`](#listener-closed) | Inspect the shutdown state. |
| [`listener-remove-socket!`](#listener-remove-socket) | Remove the listener socket. |
| [`listener-thread`](#listener-thread) | Run the accept loop. |
| [`listener-unlink!`](#listener-unlink) | Remove the listener link. |
| [`make-listener`](#make-listener) | Construct a listener. |

## Reference

### Types and templates

#### Listener

```scheme def
(defclass Listener
  ((owner   :  ListenerMonitor)
   (socket  :  ServerSocket)
   (address :  Address)
   (path    :? :string := #f)
   (lock    :? Closer := #f)
   (mutex   :  :mutex := (make-mutex 'network-listener))
   (closed? :  :boolean := #f)
   (worker  :? :thread := #f))
  final: #t)
```

Track a managed listening socket.

#### ListenerMonitor

```scheme def
(interface ListenerMonitor
  (accept! (listener : Listener)
            (socket   : StreamSocket)
            (claim!   : :procedure))
  => :boolean
  (closed! (listener : Listener))
  => :void)
```

Receive accepted sockets and closure notifications.

### Procedures

#### listener-close!

```scheme def
(def (listener-close! (self : Listener))
  => :void)
```

Initiate listener shutdown.

#### listener-closed?

```scheme def
(def (listener-closed? (self : Listener))
  => :boolean)
```

Inspect the shutdown state.

#### listener-remove-socket!

```scheme def
(def (listener-remove-socket! (path : :string))
  => :void)
```

Remove the listener socket.

#### listener-thread

```scheme def
(def (listener-thread (self : Listener))
  => :void)
```

Run the accept loop.

#### listener-unlink!

```scheme def
(def (listener-unlink! (self : Listener))
  => :void)
```

Remove the listener link.

#### make-listener

```scheme def
(def (make-listener (owner   : ListenerMonitor)
                    (address : Address))
  => Listener)
```

Construct a listener.
