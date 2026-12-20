# Ensemble console operations

`(import :std/ensemble/client/console)` provides the operations shared by the
interactive console and console scripts. Both run within the same Client scope.

## Exports

| Binding | Reference |
| --- | --- |
| `lookup` | [Look up a host alias at a registry](#lookup) |
| `shell` | Start a remote PTY and attach the local terminal. |
| `shell-script` | [Run a local script in a remote shell](#shell-script). |
| `shell-pipe` | Run a remote program with the current input, output and error ports. |
| `repl` | Open a remote evaluation session with client-side expansion. |
| `inspect` | [Inspect a Server](#inspect) |
| `list-logs`, `get-log`, `for-each-log-match` | [Read server logs](#read-server-logs) |
| `print-console-result` | [Print a structured result](#print-console-result) |
| `with-grant-duration` | [Requested grant duration](../agent.md#with-grant-duration) |
| `current-ensemble-client` | [Client scope](../client.md#current-ensemble-client) |

## Reference

Console operations accept a string target or a `ServerDefinition` imported
from a declaration module. For example,
`(import (only-in "dev" dev))` in the tutorial directory makes `(repl dev)` available.
The console resolves the definition’s primary alias in the active Client
and requests authority for the resolved DID. Scripts can use strings for
contacts that have no local declaration.

### inspect

`(inspect target [query])` returns the result of the corresponding
[Inspect method](../svc/sys/inspect.md). The target must identify one Server.
Queries are `info` (the default), `services`,
`actors`, `connections`, `streams`, `platform`, `system`, and `configure-command`.
The agent receives the target and query as context when authorization is required.

```scheme
(with-grant-duration "15m" (inspect "dev" 'services))
```

### lookup

`(lookup alias)` uses the current console's resolver. For instance,
`(lookup "garden")` returns the members of the group known to the console.
`(lookup registry alias)` asks the registry's Resolver service for the hosts
registered under `alias`. Either argument can be a declaration. The first
identifies the registry by DID or by an alias that resolves to one DID.
For example, `(lookup "site" "dev")` asks `site` for hosts named `dev`.

Each match is a two-element list containing the host DID and its list of
Address objects. An unknown host alias returns an empty list. We can compare
the DID against provisioning output before saving a static contact with `addr set`.

### Read server logs

`(list-logs target [sink])` returns the Logger’s file inventory.
`(get-log target filename [sink])` copies the decoded file to the current
output port. `(for-each-log-match proc target pattern [sink])` invokes
`proc` on each `LogMatch` across search pages and releases the cursor
when the traversal finishes or the callback exits. The sink defaults to
`/system/log/rotate`. [Logger service](../svc/sys/logger.md)

### print-console-result

`(print-console-result value)` writes a value and a trailing newline to the
current output port. Console scripts can use it to get the same layout as
interactive results and `client inspect`. Records display short class names
with each slot on its own line. Bind `current-format-opt` to customize
their presentation.
[Pretty object output](../../format/pretty.md)

### shell and repl

`(shell target [program])` starts `/bin/sh` by default and restores the
local terminal on exit. `(repl target)` reads forms in the console, expands
them locally, and evaluates them on the Server. A deployed native Server
starts both services by default. A shell requires Exec authority and a
remote REPL requires REPL authority. At the remote REPL, `,?` lists the
commands and `,q` returns to the console. [Shell](shell.md) · [REPL](repl.md)

`(repl target check-version: #f)` overrides the default version check for the
session and its frontend module operations. [Diagnose a REPL version mismatch](../cookbook.md#diagnose-a-repl-version-mismatch)

### shell-script

`(shell-script target path [program])` streams a local file to a remote
shell running with `-s`. The interpreter defaults to `/bin/sh`. Each call
uses a fresh execution with piped IO, copies stdout and stderr to the
corresponding current ports, and returns its `ExecutionExit`.

`(shell-pipe target [program] arguments: argv)` connects the current ports
to a fresh execution and returns its `ExecutionExit`. It accepts binary
input and keeps stdout and stderr separate. All three shell procedures
accept an `arguments:` list of strings.

### Persistent consoles

Both `gerbil ensemble console` and `gerbil ensemble client` use the profile’s
console named `default`, provisioning it on first use. Pass `--ephemeral`
to generate an identity for one invocation.

`gerbil ensemble -p work console --new inventory` creates a console and prints its DID. Use `console -c inventory [script]` or `client -c inventory inspect site services` to reopen it. A named console has its own signing key, capability database, and writable contacts. The profile supplies incoming trust and fallback contacts. On an alias or DID lookup, personal matches take precedence. Passing `--cached-only` still allows the profile agent to unlock the keystore and disables requests for additional authority.
