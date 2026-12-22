# Interactive shell client

## Overview

`:std/ensemble/client/shell` connects a local terminal to an execution with a
controlling PTY. Run the frontend from a registered actor on the Client Host,
for example inside `call-with-client`.

A PTY is useful when the remote program expects a terminal and responds to
keystrokes or window changes. For a scripted command, consider whether
ordinary input and output streams suffice.

```scheme
(import :std/ensemble/client/shell)
```

### Running Bash

The application supplies the profile passphrase as a u8vector and the remote
Server's DID as `server-id`. The Server must run Exec, and the named client
profile needs a route and the capabilities to use it.

```scheme
(import :std/actor
        :std/ensemble/client
        :std/ensemble/client/shell
        :std/ensemble/svc/sys/exec)

(def (run-bash passphrase server-id)
  (call-with-client "alice.laptop" passphrase
    (lambda (_)
      (using ((exec (new-exec-client (Handle server-id actor:/sys/exec)) : Exec)
              (job (start-shell exec "/bin/bash" on-disconnect: 'detach) : Execution)
              (info (job.status) : ExecutionInfo))
        (displayln "Execution ID: " info.id)
        (force-output)
        (attach-shell job)))))
```

`run-bash` returns the `ShellResult` after the local terminal has been restored
and the client profile closed. Omit the program argument to start `/bin/sh`.
The example selects `'detach` so the shell survives an unexpected disconnect.

Type a comma command at the beginning of an input line and press Return.

| Input | Action |
| --- | --- |
| `,help` or `,?` | Show the shell client's command summary. |
| `,status` | Show the remote execution ID, PID and running or exited state. |
| `,detach`, `,quit` or `,q` | Disconnect and leave the execution available for reattachment. |
| `,,` | Send one literal leading comma immediately. |

Backspace edits a local command and Ctrl-C cancels it. During ordinary input,
Ctrl-C and Ctrl-Z go to the remote foreground process group. Bash owns job
control, including `jobs` and `fg`. Commas within a line pass through.
Use `escapes: #f` for applications that need every input byte unchanged.

#### Reattach in a later invocation

Use the execution ID printed at startup to obtain a fresh handle to the same
process. After an explicit detach, pass the previous `ShellResult.position` to
continue after the last byte displayed. After a lost connection you can omit
the position and replay from the oldest byte the Server still holds. An
explicit position outside the retained history raises an error.

```scheme
(def (resume-bash passphrase server-id execution-id (position #f))
  (call-with-client "alice.laptop" passphrase
    (lambda (_)
      (using ((exec (new-exec-client (Handle server-id actor:/sys/exec)) : Exec)
              (job (exec.execution execution-id) : Execution))
        (attach-shell job resume: position)))))
```

Another client authorized for this execution can also obtain a handle by ID.
[Exec authorization and replay](../svc/sys/exec.md#io-attachment)

## Exports

| Export | Purpose |
| --- | --- |
| [`ShellResult`](#shellresult) | Read the exit status and output resume position. |
| [`attach-shell`](#attach-shell) | Interact with a terminal execution until exit, detach, or IO failure. |
| [`start-shell`](#start-shell) | Start a remote terminal program and obtain its Execution handle. |

## Reference

### Types and templates

#### ShellResult

```scheme def
(defclass ShellResult
  ((exit     :? ExecutionExit)
   (position :  ExecutionPosition))
  final: #t)
```

`exit` holds the remote `ExecutionExit` on normal completion, including death by
signal, or `#f` on explicit detach. `position` holds the absolute
`ExecutionPosition` following the output written to the terminal. Use it as
`resume:` on the next attachment to continue after the displayed output.

### Procedures

#### attach-shell

```scheme def
(def (attach-shell (job : Execution)
                   tty: (path : :string := "/dev/tty")
                   resume: (resume :? ExecutionPosition := #f)
                   escapes: (escapes? : :boolean := #t))
  => ShellResult)
```

`attach-shell` returns a
`ShellResult`. The caller supplies an execution with a PTY and has exclusive
use of the local terminal for the interaction. Pass the same `tty:` to both
calls when using a custom local terminal. The frontend enters raw mode,
copies bytes in both directions, and restores the saved mode on return or error.
It samples the local window size every quarter second and sends changes to
Exec. The embedding program retains its process-wide signal handlers.

Local input EOF closes the remote stdin writer while output drains. In a PTY,
the terminal driver's configured EOF character (usually Ctrl-D in canonical
mode) travels as an ordinary input byte. A network or local IO failure
propagates to the caller. When a worker failure ends the session,
`/ensemble/client/shell` records the worker name and exception at DEBUG.
Explicit detach and normal exit are quiet, including errors from closing the
other worker's IO during cleanup.

#### start-shell

```scheme def
(def (start-shell (exec    : Exec)
                  (program : :string := "/bin/sh")
                  arguments: (arguments :  (List :string) := [])
                  directory: (directory :? :string := #f)
                  term: (term :? :string := (getenv "TERM" #f))
                  tty: (path : :string := "/dev/tty")
                  on-disconnect: (policy :~ (one-of stop detach) := 'stop))
  => Execution)
```

`(start-shell exec [program] arguments: args directory: cwd term: term tty: path on-disconnect: policy)`
returns an `Execution`. The program defaults to `/bin/sh`, and `arguments` excludes
the program name. The client opens `tty` (default `/dev/tty`) on the client
machine, reads its initial window dimensions, and closes it. Exec allocates
the remote PTY. The terminal type defaults to the client's `TERM`.
When present it overrides that one entry in the configured execution environment.
Exec supplies the working directory and environment defaults. A lost attachment
applies `on-disconnect`, which defaults to `stop`. Explicit detach preserves the
execution with either policy.
