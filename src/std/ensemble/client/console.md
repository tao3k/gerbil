# Ensemble console operations

## Overview

The interactive console and console scripts share the same commands and Client
scope. Try a sequence of operations at the prompt, then put them in a script
to repeat the inspection later. Both paths use `current-ensemble-client` to
select the client for requests.

```scheme
(import :std/ensemble/client/console)
```

### Persistent consoles

Both `gerbil ensemble console` and `gerbil ensemble client` use the profile’s
console named `default`, provisioning it on first use. Pass `--ephemeral`
to generate an identity for one invocation.

`gerbil ensemble -p work console --new inventory` creates a console and prints its DID. Use `console -c inventory [script]` or `client -c inventory inspect site services` to reopen it. A named console has its own signing key, capability database, and writable contacts. The profile supplies incoming trust and fallback contacts. On an alias or DID lookup, personal matches take precedence. Passing `--cached-only` still allows the profile agent to unlock the keystore and disables requests for additional authority.

## Exports

| Binding | Purpose |
| --- | --- |
| [`current-ensemble-client`](../client.md#current-ensemble-client) | Select the client used for console requests. |
| [`attach-piped-execution`](#attach-piped-execution) | Attach the current ports to an existing execution. |
| [`console-peer`](#console-peer) | Resolve a console target to one Server DID. |
| [`console-read-eval-loop`](#console-read-eval-loop), [`current-console-terminal?`](#console-read-eval-loop) | Run a prompt loop for a console or a script. |
| [`inspect`](#inspect) | Inspect a Server and its resources. |
| [`lookup`](#lookup) | Look up a host alias at a registry. |
| [`print-console-result`](#print-console-result) | Print a structured command result. |
| [`list-logs`](#read-server-logs), [`get-log`](#read-server-logs), [`tail-log`](#read-server-logs), [`for-each-log-match`](#read-server-logs) | List, download, tail or search server logs. |
| [`repl`](#shell-and-repl) | Open a remote evaluation session with client-side expansion. |
| [`shell`](#shell-and-repl) | Attach the local terminal to a remote shell. |
| [`shell-pipe`](#shell-pipe) | Run a remote program using the current input, output and error ports. |
| [`shell-script`](#shell-script) | Run a local script in a remote shell. |
| [`with-grant-duration`](../agent.md#with-grant-duration) | Set the requested lifetime of a grant for an operation. |

## Reference

### Implemented interfaces

The console output adapter implements [`Writer`](../../io.md#writer) and
[`Closer`](../../io.md#closer) for a live port.

### Procedures

Console operations accept a string target or a `ServerDefinition` imported
from a declaration module. For example,
`(import (only-in "dev" dev))` in the tutorial directory makes `(repl dev)` available.
The console resolves the definition’s primary alias in the active Client
and requests authority for the resolved DID. Scripts can use strings for
contacts that have no local declaration.

#### attach-piped-execution

```scheme def
(def (attach-piped-execution (job : Execution) (resume :? ExecutionPosition := #f))
  => ExecutionExit)
```

Attaches to an existing execution with `job.attach`, passing `resume`. With
`#f` the output starts at the oldest retained byte. It copies the current
input port to the execution's stdin and closes stdin at end of input. It
copies stdout and stderr to the current output and error ports. After both
outputs end, it waits for the execution and returns its `ExecutionExit`.

The procedure closes the attachment and kills its copy threads when it
returns or raises. It does not stop the execution if the attach fails. What
happens to the process when the attachment closes depends on its
`on-disconnect` setting. [Exec service](../svc/sys/exec.md)

#### console-peer

```scheme def
(def (console-peer (client : Client) (target : :string))
  => :string)
```

Returns the DID of the Server named by `target`. A `did:key:` string is
normalized and returned without a lookup. Any other string is treated as a
host alias and looked up in the local resolver of `client`'s Host. The alias
must match exactly one DID: no match raises a context error with the message
`unknown server alias`, and more than one raises `ambiguous server alias`.
The other console operations call this to find their peer.

#### console-read-eval-loop

```scheme def
(def current-console-terminal? (make-parameter #t))
(def (console-read-eval-loop (prompt : :string) (step : :procedure)))
```

Calls `(step quit)` repeatedly until `step` calls `quit`. The loop then
returns the value passed to `quit`. `step` reads and handles one input itself.
The current output port is flushed after each step.

When `current-console-terminal?` is true, the default, each step is preceded
by `prompt`. An exception in a step is displayed on the current error port
and the loop continues. When it is `#f`, no prompt is shown and the first
exception propagates out of the loop, so a piped script stops at its first
error.

```scheme
> (parameterize ((current-console-terminal? #f))
    (with-input-from-string "2 3"
      (lambda ()
        (console-read-eval-loop "sq> "
          (lambda (quit)
            (let (x (read))
              (if (eof-object? x) (quit 'done) (displayln (* x x)))))))))
4
9
done
```

#### inspect

```scheme def
(def (inspect (server :~ server-target?)
              (query :~ (one-of info services actors connections streams platform system configure-command status supervision) := 'info)
              . path))
```

`inspect` returns the result of the corresponding
[Inspect method](../svc/sys/inspect.md). The target must identify one Server.
Queries are `info` (the default), `services`,
`actors`, `connections`, `streams`, `platform`, `system`, and `configure-command`.
The agent receives the target and query as context when authorization is required.

```scheme
(with-grant-duration "15m" (inspect "dev" 'services))
```

#### lookup

```scheme def
(def (lookup (target :~ server-target?)
             (query  :~ (maybe server-target?) := #f))
  => List)
```

`(lookup alias)` uses the current console's resolver. For instance,
`(lookup "garden")` returns the members of the group known to the console.
`(lookup registry alias)` asks the registry's Resolver service for the hosts
registered under `alias`. Either argument can be a declaration. The first
identifies the registry by DID or by an alias that resolves to one DID.
For example, `(lookup "site" "dev")` asks `site` for hosts named `dev`.

Each match is a two-element list containing the host DID and its list of
Address objects. An unknown host alias returns an empty list. We can compare
the DID against provisioning output before saving a static contact with `addr set`.

#### print-console-result

```scheme def
(def (print-console-result (value : :t))
  => :void)
```

`print-console-result` writes a value and a trailing newline to the
current output port. Console scripts can use it to get the same layout as
interactive results and `client inspect`. Records display short class names
with each slot on its own line. Bind `current-format-opt` to customize
their presentation.
[Pretty object output](../../format/pretty.md)

#### Read server logs

```scheme def
(def (for-each-log-match (proc : :procedure) (server :~ server-target?) (pattern : :string)
                         (sink : :string := sink:/system/log/rotate))
  => :void)
(def (get-log (server :~ server-target?) (file : :string) (sink : :string := sink:/system/log/rotate))
  => :void)
(def (list-logs (server :~ server-target?) (sink : :string := sink:/system/log/rotate))
  => List)
(def (tail-log (server :~ server-target?) (file : :string) (lines : :fixnum := 20)
               (sink : :string := sink:/system/log/rotate)
               follow: (follow? : :boolean := #f))
  => :void)
```

`(list-logs target [sink])` returns the Logger’s file inventory.
`(get-log target filename [sink])` copies the decoded file to the current
output port. `(for-each-log-match proc target pattern [sink])` invokes
`proc` on each `LogMatch` across search pages and releases the cursor
when the traversal finishes or the callback exits.
`(tail-log target filename [lines] [sink])` downloads the whole file and
writes its last `lines` lines, 20 by default, to the current output port.
With `follow: #t` it asks the Logger to stream the last `lines` lines and
then new output as it is written, and copies the stream to the current output
port until the stream ends or fails. The stream stays open while the file is
idle, so the call can block for a long time. The sink defaults to
`/system/log/rotate`. [Logger service](../svc/sys/logger.md)

#### shell and repl

```scheme def
(def (shell (server :~ server-target?)
            (program : :string := "/bin/sh")
            arguments: (arguments : (List :string) := [])))
(def (repl (server :~ server-target?)
           check-version: (check-version? : :boolean := #t)))
```

`(shell target [program])` starts `/bin/sh` by default and restores the
local terminal on exit. `(repl target)` reads forms in the console, expands
them locally, and evaluates them on the Server. A deployed native Server
starts both services by default. A shell requires Exec authority and a
remote REPL requires REPL authority. At the remote REPL, `,?` lists the
commands and `,q` returns to the console. [Shell](shell.md) · [REPL](repl.md)

`(repl target check-version: #f)` overrides the default version check for the
session and its frontend module operations. [Diagnose a REPL version mismatch](../cookbook.md#diagnose-a-repl-version-mismatch)

#### shell-pipe

```scheme def
(def (shell-pipe (server  :~ server-target?)
                 (program :  :string := "/bin/sh")
                 arguments: (arguments : (List :string) := []))
  => ExecutionExit)
```

`(shell-pipe target [program] arguments: argv)` starts `program` with
`arguments` in a fresh execution on the Server and connects it to the current
ports. It copies the current input port, as binary, to the program's stdin
and closes stdin at end of input. It copies stdout and stderr separately to
the current output and error ports. It returns the `ExecutionExit` once both
outputs have ended. If attaching to the new execution fails, it stops the
execution and raises. It requires Exec authority. The program and arguments
are included in the authorization context given to the agent.

#### shell-script

```scheme def
(def (shell-script (server  :~ server-target?)
                   (path    :  :string)
                   (program :  :string := "/bin/sh")
                   arguments: (arguments : (List :string) := []))
  => ExecutionExit)
```

`(shell-script target path [program])` streams a local file to a remote
shell running with `-s`. The interpreter defaults to `/bin/sh`. Each call
uses a fresh execution with piped IO, copies stdout and stderr to the
corresponding current ports, and returns its `ExecutionExit`.

`shell`, [`shell-pipe`](#shell-pipe) and `shell-script` all accept an
`arguments:` list of strings.
