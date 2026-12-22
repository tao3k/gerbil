# Server process runner

## Overview

`:std/ensemble/server/runner` owns one Server and its process-control handoff.
It validates restart requests, closes services in Server order, and uses raw
`execve` to replace the process while retaining its PID.

A process monitor can therefore observe the same PID across a successful
restart. Check the Server's startup state to distinguish the new invocation
from the one that accepted the request.

```scheme
(import :std/ensemble/server/runner)
```

### Lifecycle

Construct and run the runner in the owning thread, outside any supervised service.
Control is registered automatically. The Control actor validates a restart and
submits its reply before handing the action to the owner. An acknowledgement is
acceptance, not confirmation that shutdown or exec succeeded.

The runner closes the Server before returning or replacing the process. A failed
close prevents exec and retains the owning Server for inspection and another
close attempt. An exec failure propagates after restoring the previous native
working directory; the Server has already been closed. Successful exec does not
return. The launcher is responsible for supplying credentials again after exec;
the runner does not store the passphrase in launch settings.

Logger failure, root supervisor failure, and exhausted restart intensity for a
system service root notify the runner. Application-root exhaustion stays under
supervision. The first accepted action or terminal failure wins the completion;
failure reports loudly through the console sink and selects exit status 1.
Service-local recovery remains the supervisor's responsibility.

```scheme
(using (runner (new-server-runner home passphrase
                 launch: (ServerLaunch executable: "/opt/my-server"
                                       arguments: [home]))
                : ServerRunner)
  (exit (runner.run)))
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`ServerLaunch`](#serverlaunch) | Specify how to launch a Server process. |
| [`ServerRunner`](#serverrunner) | Manage a Server process and its lifetime. |
| [`new-server-runner`](#new-server-runner) | Create a runner for a Server launch. |

## Reference

### Types and templates

#### ServerLaunch

```scheme def
(defclass ServerLaunch
  ((executable  :  :string)
   (arguments   :  (List :string) := [])
   (environment :  (List :string) := [])
   (directory   :  :string := (current-directory))
   (gerbil-home :? :string := #f))
  final: #t)
```

Readable configuration object with `executable` (required string), `arguments`
(list of strings, excluding argv[0], default empty), `environment` (complete list
of `NAME=value` strings, default empty), `directory` (default
current Gerbil directory), and nullable `gerbil-home` (default false).

The constructor normalizes paths and checks executable permissions and directories.
It shares the launch settings when the paths are already normalized. Restart
revalidates the selected paths before acknowledgement. Treat the launch object
and its collections as immutable.
Do not log it wholesale: its environment and arguments may contain secrets.

Setting `gerbil-home` enables installation replacement and requires the executable
inside that installation, with `bin` and `lib` directories present. A standalone
binary leaves it false and rejects installation replacement requests. Replacement
retains the executable's relative path unless explicitly overridden. The runner
passes the configured environment directly to `execve` on every restart.

Relative Control replacement paths resolve against the Server home. Executable
checks happen before acknowledgement, but filesystem changes or native loader
failures can still make the eventual exec fail.

#### ServerRunner

```scheme def
(interface (ServerRunner Closer)
  (server)
  => Server
  (launch)
  => ServerLaunch
  (run)
  => :fixnum
  (fail! (exception : :t))
  => :void)
```

Inherits `Closer`, implemented separately for downcasting.

- `server() => Server`: borrowed live or closed Server for inspection.
- `launch() => ServerLaunch`: borrowed normalized launch settings.
- `run() => fixnum`: wait for control/failure, close, then return 0 for shutdown
  or 1 for terminal failure. Restart calls exec and only returns by raising.
- `fail!(exception) => void`: nonblocking terminal notification from any thread.
- `close() => void`: close the Server without replacing the process.

`run` and `close` must execute in the creating thread. The runner does not own
unrelated threads or application descriptors outside its Server; the embedding
launcher is responsible for those before replacement.

### Implemented interfaces

The runner implements `ServerRunner` and [`Closer`](../../io.md#closer).
The launch record describes the server to start.

### Procedures

#### new-server-runner

```scheme def
(def (new-server-runner (directory  : :string)
                        (passphrase : :u8vector)
                        launch: (launch : ServerLaunch)
                        check-restart: (check-restart : :procedure := void)
                        configure: (configure : :procedure := void)
                        roots: (roots : List := [])
                        input-anchors: (anchors : List := [])
                        system: (system : List := [])
                        application: (application : List := []))
  => ServerRunner)
```

`(new-server-runner directory passphrase launch: launch system: [] application: [])`
returns `ServerRunner` after Server startup. Service factory lists follow
[`new-server`](../server.md#new-server). Logger and Control are implicit.
The runner also forwards the optional `configure:` callback to that constructor.
Startup failures use the existing Server rollback path.
