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

### Types and templates

#### process_fds

```scheme def
(def-C-struct process_fds)
(def (native-process-prepare! (fds :- process_fds)
                              (monitored :- :fixnum)
                              (terminal :- :fixnum)
                              (merged :- :fixnum)
                              (pipe-in :- :fixnum)
                              (rows :- :fixnum)
                              (columns :- :fixnum))
  => :fixnum)
(def (native-process-close-child-fds! (fds :- process_fds)) => :void)
```

Native descriptor bundle initialized by `native-process-prepare!` with stdin, stdout,
optional stderr, a startup event pipe, and an owner command pipe for monitored launches. Empty/transferred slots are -1. Parent descriptors are
nonblocking and close-on-exec. The high-level Process adopts them before spawn. The native launcher borrows the child descriptors during fork or spawn. Close the parent copies immediately
afterward with `native-process-close-child-fds!` so readers can observe EOF.

The C struct holds two arrays of five descriptors, `fd` for the parent and
`child` for the child. `native-process-prepare!` takes 1 or 0 for each flag.
It fills the parent slots as follows:

| Index | Parent end | Present when |
| --- | --- | --- |
| 0 | owner command pipe, write end | `monitored` |
| 1 | startup event pipe, read end | always |
| 2 | stdin, write end | `pipe-in`, or `terminal` (a duplicate of the terminal master) |
| 3 | stdout, read end | always; the terminal master when `terminal` |
| 4 | stderr, read end | neither `merged` nor `terminal` |

The child slots 0 to 2 are the child's stdin, stdout and stderr. They are pipe
ends, or the terminal slave when `terminal`. Stdin is a copy of the parent's
stdin when there is neither a stdin pipe nor a terminal. Stderr shares the
stdout pipe when `merged`. Child slots 3 and 4 are the read end of the owner
command pipe and the write end of the event pipe. Each child descriptor is
duplicated to 10 or above, close-on-exec. `rows` and `columns` set the size of
the new terminal and are ignored otherwise.

`native-process-prepare!` returns 0, or a negative errno after closing
everything it opened and leaving every slot at -1. `start-process!` passes the
result to `do-syscall`, which raises it as an OS error.
`native-process-close-child-fds!` closes every open child slot and sets it to
-1. Calling it again does nothing.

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
(def (native-process-exit-value (status :- :fixnum)) => :fixnum)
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
`native-raw-spawn!` returns the Gambit process device. It raises an OS error
from `start-process!` when the native call returns an error code instead.

`native-process-exit-value` decodes a native wait status. If the child exited,
it returns the exit code (`WEXITSTATUS`). Otherwise it returns the negated
number of the signal that killed it (`-WTERMSIG`). The status is not checked,
so pass the final status of a terminated child.

#### Monitor launch

```scheme def
(def-C-lambda (ffi-spawn-monitor (fds    : scheme-object)
                                (helper : nonnull-UTF-8-string)
                                (argv   : nonnull-UTF-8-string-list))
  => int)
(def (ffi-spawn-monitor fds helper argv) => :integer)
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

`ffi-spawn-monitor` is the raw binding. It takes the body `u8vector` of a
`process_fds`, the helper path as a string and the argument vector as a list
of strings, including the program name. It calls `posix_spawn` with
`dup2` actions mapping child slots 0 to 4 onto descriptors 0 to 4. It also sets
default dispositions for all signals, an empty signal mask, a new process group
and, where the platform has it, `POSIX_SPAWN_CLOEXEC_DEFAULT`. It returns 0 on
success or a negative errno. It discards the monitor's process ID.
`native-spawn-monitor!` calls it and raises an OS error from `start-process!`
on failure.

#### native-process-discard!

```scheme def
(def (native-process-discard! (fds : process_fds))
  => :void)
```

Closes remaining bundle descriptors. In particular, discarding an unadopted owner
endpoint requests monitor cleanup. Already transferred descriptors are untouched.

#### Transfer

```scheme def
(def (native-process-take-device! (fds       : process_fds)
                                  (index     : :fixnum)
                                  (direction : :fixnum))
  => (Maybe FileDevice))
(def (native-process-take-fd! (fds : process_fds) (index :~ (in-range? 0 5) :- :fixnum))
  => :fixnum)
```

`native-process-take-fd!` transfers one descriptor and clears its bundle slot.
It returns the descriptor, or -1 for an empty slot, and the caller then owns
it. The index must be 0 to 4: the owner command, events, stdin, stdout and stderr.
`native-process-take-device!` wraps it as FileDevice, closing it if wrapping fails.
The latter returns false for an empty slot. Index/direction are internal contracts.
