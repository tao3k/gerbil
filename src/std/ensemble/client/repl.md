# Ensemble debug console frontend

## Overview

`:std/ensemble/client/repl` provides local Gerbil expansion, scripts, debugger
commands, module synchronization, logs and heap observation. It is client-only;
[the REPL service](../svc/sys/repl.md) evaluates raw Scheme and does not import
this module or the expander.

A form entered at the prompt can involve two processes. The local expander
needs the macros used in the form, while the remote session needs the bindings
referenced by the expanded code.

```scheme
(import :std/ensemble/client/repl)
```

The caller supplies an actor context belonging to the client Host. The planned
`:std/ensemble/client` constructor will provide this setup without starting
services or listening sockets. Terminal input, prompt rendering and signal
handling remain the responsibility of the gxensemble frontend.

Each frontend creates a fresh top context after initializing the process
expander on first use. Imports and macros persist across prompts in that frontend.

The frontend reads interactions and scripts with `read-object`. A bare `#123`
expands to `(serial-number->object 123)` and resolves in the remote process.
Serials are weak references: retain a remote binding if the object must stay
available, for example `(def saved #123)`.

### Formatting results

Use `repl-command` to change how the server prints results during a session.

```scheme
(repl-command frontend '(pretty #t))
(repl-command frontend '(print-width 100))
(repl-command frontend '(print-serials #t))
(repl-command frontend '(print-class-names #t))
```

Each command without its argument returns the current setting. These settings
apply to printed results; object mode keeps its existing serialization behavior.
Formatting happens on the server so serials refer to remote objects.

## Exports

| Binding | Purpose |
| --- | --- |
| [`ReplFrontend`](#replfrontend) | Console state and borrowed service facades. |
| [`new-repl-frontend`](#new-repl-frontend) | Construct a console around an open session. |
| [`repl-close-frontend!`](#repl-close-frontend) | Stop observers and close owned sessions/cursors. |
| [`repl-command`](#repl-command), [`repl-command-help`](#repl-command) | Dispatch comma commands and describe their syntax. |
| [`repl-eval-source`](#repl-eval-source) | Expand locally, synchronize imports and evaluate remotely. |
| [`repl-read-source`](#repl-read-source) | Read source using the format reader and wrap remote serial references. |
| [`repl-run-script`](#repl-run-script) | Execute a local script remotely. |

## Reference

### Types and templates

#### ReplFrontend

```scheme def
(defclass ReplFrontend
  ((session        :  ReplSession)
   (context        :  :t)
   (loader         :? Loader := #f)
   (inspect        :? Inspect := #f)
   (host           :? Host := #f)
   (logs           :? ReplLogs := #f)
   (repl           :? Repl := #f)
   (watcher        :? :thread := #f)
   (output         :  :port)
   (check-version? :  :boolean := #t)
   (mode           :~ (one-of print object) := 'print)
   (pretty         :  :boolean := #f)
   (width          :~ repl-positive? :- :fixnum := 80)
   (serials        :  :boolean := #f)
   (class-names    :  :boolean := #t)
   (frame          :  :fixnum := 0)
   (debug          :  :boolean := #f))
  final: #t)
```

Contains an expansion context, a primary REPL session, optional service facades,
debugger frame selection, and owned observer/cursor state. Use one controlling
actor for commands. Log and heap observers have independent workers.

### Procedures

#### new-repl-frontend

```scheme def
(def (new-repl-frontend (session : ReplSession)
                        loader: (loader :? Loader := #f)
                        inspect: (inspect :? Inspect := #f)
                        logger: (logger :? Logger := #f)
                        repl: (repl :? Repl := #f)
                        check-version: (check-version? : :boolean := #t)
                        pretty: (pretty : :boolean := #f)
                        width: (width :~ repl-positive? :- :fixnum := 80)
                        serials: (serials : :boolean := #f)
                        class-names: (class-names : :boolean := #t)
                        host: (host :? Host := #f)
                        output: (output : :port := (current-output-port)))
  => ReplFrontend)
```

Takes an open `ReplSession`. Optional keywords:

- `pretty:`, `width:`, `serials:` and `class-names:` select printed-result
  presentation, defaulting to `#f`, `80`, `#f`, and `#t`.
- `loader:` enables automatic compiled-module uploads and recursive reload.
- `logger:` enables file reads, searches and live log records.
- `inspect:` enables Server inspection commands.
- `repl:` supplies the service facade used to open independent heap sampling
  sessions. The primary session remains available while observing.
- `host:` selects the outbound Host, otherwise the ambient Host is used.
- `output:` selects the borrowed output port, defaulting to current output.
- `check-version:` defaults to `#t`; `#f` explicitly bypasses version checks for
  Loader operations and auxiliary sessions. Open the primary session separately
  with `(repl.open check-version: #f)` when that override is also intended.

#### repl-close-frontend!

```scheme def
(def (repl-close-frontend! (self : ReplFrontend))
  => :void)
```

Stops live logs, closes a search cursor, stops the heap observer and its session,
and closes the primary REPL session. Also invoked by `q`/`quit`. It does not close
borrowed Host, service facades or output port. CLI cleanup and interrupt handling
should call this or the appropriate observer-stop command; this library installs
no signal handlers.

#### repl-command

```scheme def
(def (repl-command (self : ReplFrontend)
                   (command : :t))
  => :t)
```

Takes the datum following a comma. `repl-command-help` contains the complete
syntax, including Gambit-compatible frame/debug commands and `inspect-*` aliases.

Use `,(result-mode object)` to receive serializable values or
`,(result-mode print)` for the server's printable representation.
`gerbil ensemble client repl -T SERVER` reads forms from standard input,
prints results without a prompt and stops on the first error.

With an Inspect facade, `,inspect-platform` (or `,ip`) returns the server's
target triple. `,inspect-system` returns its Gerbil and Gambit versions.
`,inspect-configure-command` returns the configure command embedded by Gambit.

`import` synchronizes missing runtime modules. `reload` reinitializes the selected
modules and runtime dependencies from the latest local artifacts, skipping
builtins. Native entry points keep their actual `.oN` names. Uploads persist;
reload has no rollback and does not rewrite captured values or restart services.

`cat-log` and `tail-log` read finite snapshots and decode gzip archives.
`,(tail-log -f "request.log" 20 "/app/httpd/v0/worker/2")` prints twenty
lines and keeps following the worker’s active log across rotation. Use zero
to start at the end. The prompt remains available, and `,stop-logs`
releases the subscription. `stream-logs` follows new records under a user-supplied
sink name and returns immediately. `stop-logs` closes and joins its reader.
`search-logs`, `search-next`, and `close-search` manage one expiring Logger cursor.
Search results are returned as `LogSearchPage`, rather than collecting all pages.

Logger administration commands use the same supplied Logger facade:

- `,log-level` returns the numeric system level; `,(set-log-level LEVEL)` changes it.
- `,log-sources` lists registered source names;
  `,(set-log-source-level NAME LEVEL)` changes a source's level.
- `,log-sinks` returns Logger-owned sink status records, including their levels;
  `,(set-log-sink-level NAME LEVEL)` changes a sink's level, including a named
  live-stream sink created by `stream-logs`.

`LEVEL` accepts a fixnum or a case-insensitive name: `CRITICAL`, `ERROR`, `WARN`,
`INFO`, `DEBUG`, or `VERBOSE`, as a symbol or string. Unknown names are rejected
before a request is sent. The main level argument to `stream-logs` accepts the
same forms; its optional source-filter list retains Logger's numeric pair format.
These are live settings, not edits to the Server's persisted configuration.
`log-sinks` uses Logger's generic status request and therefore also needs a grant
for `/actor/control/v0`; the other commands use `/sys/logger/v0`.

`im`/`inspect-memory` returns GC byte counters. `ih`/`inspect-heap` forces GC and
prints reachable-object/frame counts. `watch-heap` prints a baseline and periodic
deltas in separate sampling sessions. The observer acknowledges `stop-heap` promptly,
then joins any in-progress sample before returning.
The previous snapshot contains only counts, not retained remote objects.

#### repl-eval-source

```scheme def
(def (repl-eval-source (self : ReplFrontend)
                       (source : :t)
                       mode: (mode :~ (one-of print object) := (ReplFrontend-mode self))
                       debug: (debug : :boolean := #t)
                       arguments: (arguments : (List :string) := []))
  => EvalResult)
```

Takes frontend and source syntax/datum. Keywords are `mode:` (`print` or `object`),
`debug:` (default `#t`), and string-list `arguments:`. Returns `EvalResult`.
Runtime import edges use the compiler's lowering. With Loader supplied, missing
compiled dependencies and runtime sections are uploaded and loaded before eval.
Local expansion, artifact-preflight and upload failures raise locally. Remote
evaluation errors are returned in the result.

#### repl-read-source

```scheme def
(def (repl-read-source (port : :port := (current-input-port)))
  => :t)
```

`repl-read-source` reads one form or EOF from a
borrowed textual input port. It enables Gerbil quotation, bracket and brace
syntax and wraps serial references for remote lookup. The returned syntax carries
the source location of the top-level form. Buffered lookahead is returned to the
port before returning, so subsequent reads start at the correct position.

#### repl-run-script

```scheme def
(def (repl-run-script (self : ReplFrontend)
                      (path : :string)
                      (arguments : (List :string) := [])
                      debug: (debug : :boolean := #f)
                      result: (on-result : :procedure := void))
  => (:- EvalResult))
```

Takes frontend, local filename and an optional string-list of arguments. Reads
forms in order, expands locally and stops at the first evaluation failure.
`debug:` defaults to `#f`; `result:` is an optional callback for each result.
Includes resolve beside the local file. Returns the last `EvalResult`.
