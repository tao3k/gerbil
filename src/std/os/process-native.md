# Native process implementation boundary

`:std/os/process-native` is internal to `:std/os/process`. It prepares the IO endpoints for both launch modes. Direct execution uses a Gambit
process device. Monitored execution uses POSIX spawn file actions to start `gxexec`.

The launch path determines which process retains each end of a pipe. Follow
those endpoints here when diagnosing a child whose output never reaches end of
input.

```scheme
(import :std/os/process-native)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`native-raw-spawn!`](#direct-launch), [`native-process-exit-value`](#direct-launch) | Start a process directly and interpret its exit status. |
| [`native-spawn-monitor!`](#monitor-launch), [`ffi-spawn-monitor`](#monitor-launch) | Launch the helper that monitors a process group. |
| [`native-process-discard!`](#native-process-discard) | Close descriptors still held by the native bundle. |
| [`native-process-prepare!`](#process_fds), [`native-process-close-child-fds!`](#process_fds) | Prepare child descriptors and close the parent's copies after launch. |
| [`process_fds`](#process_fds) | Hold native descriptors during process setup. |
| [`native-process-take-device!`](#transfer), [`native-process-take-fd!`](#transfer) | Transfer a descriptor out of the bundle as a device or raw descriptor. |

## Reference

### Procedures

#### Direct launch

```scheme def
(def (native-raw-spawn! (fds         : process_fds)
                        (path        : :string)
                        (argv        : List)
                        (environment : List)
                        (directory   : :string)
                        (terminal?   : :boolean))
  => :foreign)
```

`native-raw-spawn!` supplies the child endpoints, explicit executable, argv,
environment and directory to its native exec callback. Gambit allocates the
process device and forks. In the child the callback connects stdio, acquires the
controlling terminal when requested, resets signals and calls `execve`. Closing
the report pipe on exec signals success to the parent. A setup or exec failure
sends errno over the same pipe. The caller waits on its nonblocking Gerbil reader,
so other Gerbil threads can run while the child is entering the executable.
Gambit supplies the native fork entry point as a foreign function pointer.
This works in a standalone binary and in a dynamically loaded module.
`native-process-exit-value` decodes the native wait status as an exit code
or negative signal number.

#### Monitor launch

```scheme def
(def-C-lambda (ffi-spawn-monitor (fds    : scheme-object)
                                (helper : nonnull-UTF-8-string)
                                (argv   : nonnull-UTF-8-string-list))
  => int)
(def (native-spawn-monitor! (fds    : process_fds)
                            (helper : :string)
                            (argv   : List))
  => :void)
```

Starts the helper with explicitly mapped descriptors, reset signal state and its
own process group through POSIX_SPAWN_SETPGROUP.
Sources are first duplicated above all destination descriptors to prevent dup2
aliasing. Every failed preparation/spawn closes its temporary descriptors.
Arguments cross the FFI using Gambit's UTF-8 conversions. The monitor receives an
empty environment; payload environment is sent later through its owner channel.

#### native-process-discard!

```scheme def
(def (native-process-discard! (fds : process_fds))
  => :void)
```

Closes remaining bundle descriptors. In particular, discarding an unadopted owner
endpoint requests monitor cleanup. Already transferred descriptors are untouched.

#### process_fds

```scheme def
(def-C-struct process_fds)
```

Native descriptor bundle initialized by `native-process-prepare!` with stdin, stdout,
optional stderr, a startup event pipe, and an owner command pipe for monitored launches. Empty/transferred slots are -1. Parent descriptors are
nonblocking and close-on-exec. The high-level Process adopts them before spawn. The native launcher borrows the child descriptors during fork or spawn. Close the parent copies immediately
afterward with `native-process-close-child-fds!` so readers can observe EOF.

#### Transfer

```scheme def
(def (native-process-take-device! (fds       : process_fds)
                                  (index     : :fixnum)
                                  (direction : :fixnum))
  => (Maybe FileDevice))
```

`native-process-take-fd!` transfers one descriptor and clears its bundle slot.
`native-process-take-device!` wraps it as FileDevice, closing it if wrapping fails.
The latter returns false for an empty slot. Index/direction are internal contracts.
