# REPL service

## Overview

`:std/ensemble/svc/sys/repl` provides raw evaluation, interactive IO, and
exception inspection over the Host actor and stream transports. Expansion is
client-only, in the separate `:std/ensemble/client/repl` module ([frontend reference](../../client/repl.md)).

A local prompt can drive a remote evaluation. Expansion happens on the client,
while the running Server supplies the values and execution context that the
expression observes.

```scheme
(import :std/ensemble/svc/sys/repl)
```

### Ownership and execution

Configure Loader before REPL; `new-repl-params` declares the dependency:

```scheme
system: [(cons actor:/sys/loader new-loader-params)
         (cons actor:/sys/repl new-repl-params)]
```

The service bounds and owns session actors; each session owns a console and at
most one evaluation worker. Every expression executes in a fresh actor thread.
The session controller stays responsive to inspection and control messages.
The Server supplies the service directory and ambient Server/Host parameters.

Opening checks the exact Gerbil version by default. Expert callers can use
`(repl.open check-version: #f)` to explicitly bypass this check. The session returns a temporary protocol
and a grant scoped to the requesting host. Actor requests and both console
streams use that grant. A one-shot handler at the session protocol admits the
duplex stdin/stdout stream; another at its `/stderr` subprotocol admits stderr.
Each stream carries plain bytes through `io-copy!` and BIO port adapters, without
an application framing layer. Copy buffers come from the IO buffer cache.
Session lifetime is finite and follows the grant expiration. EOF closes one
direction; closing stdin leaves stdout and stderr available. Evaluation begins
after both streams attach, and session shutdown closes both streams and joins
their copy workers.

Runtime evaluation uses Gambit's evaluator under the existing thread-local
`__scheme-source` parameter. It does not modify the global expansion hook.
Source annotations cross the wire as explicit code/path/position records.
Modules and process globals are shared; sessions are not isolated environments.

An interactive unhandled exception captures the continuation before unwinding.
The worker retains it and processes debugger requests. The evaluation receives
one error result with `debug: #t`; each debugger request has its own reply.
An inspection failure preserves the original context. Abort unwinds normally
and releases the context. Frame locals depend on available runtime debug metadata.
Continuing, stepping, and evaluation within a frame's lexical bindings are not
implemented; their Gambit commands remain reserved.

Closing uses `!Shutdown` on the granted session protocol. Service-owned shutdown
uses normal actor control. Console closure releases blocked reads and output
backpressure before evaluation workers are joined. A noncooperative computation
can still delay shutdown; a caller timeout does not cancel its evaluation.

### IO and scripts

The console carries a channel byte (stdin=0, stdout=1, stderr=2), a big-endian
uint32 length, and at most 8192 payload bytes. Zero length means channel EOF.
Bounded Gambit pipe ports bridge the stream to ordinary UTF-8 Scheme ports.

Read stdout and stderr concurrently with evaluation. The stdin Writer can be
downcast to BufferedWriter and flushed. Closing stdin sends EOF while retaining
both output channels. The session owns all endpoints. Parameterizing the
evaluation's current ports does not redirect unrelated existing threads or
native descriptor writes; process logs use Logger's streaming API.

The frontend expands locally and sends lowered Scheme. Runtime imports use
`load-module`, never expander-dependent `__eval-import`. With `loader:` supplied,
imports synchronize missing compiled runtime modules and their runtime sections
in dependency order. Expansion-only modules remain local. Artifacts keep their
actual native entry-point names, including `.o1`, `.o2`, etc., in Loader metadata;
uploads persist until explicitly deleted. Source-only modules must first be
compiled locally. The entire local artifact plan is checked before uploading.

`(reload MODULE ...)` uploads and reinitializes the selected modules and their
runtime dependencies, skipping builtins. This does not update already captured
procedure values or restart services. Initialization is not transactional: an
error leaves earlier effects and successful reloads in place, and the failing
module remains marked as an error in the core registry. `load` still selects an
existing upload by name. `new-repl-frontend` accepts `check-version: #f` to pass an
expert version-check override to Loader and auxiliary REPL sessions; the default
is `#t`. It does not change a session that has already been opened.

Scripts are local files containing sequential top-level Gerbil forms. Includes
resolve beside the local script; remote file operations retain the service
directory. Script arguments do not change the server process's arguments.
Each result is delivered to an optional callback, avoiding whole-script result
accumulation. Execution stops on error and preserves preceding effects.
Batch mode unwinds on error; interactive `run` retains the debugger.
Local expansion errors raise locally.

The frontend supplies programmatic command dispatch and script execution.
Terminal ownership, rendering, and CLI argument parsing belong to the future
gxensemble port.

### Comma commands

Pass the datum after the comma to `repl-command`.

| Full command | Alias |
| --- | --- |
| `inspect-info` | `ii` |
| `inspect-actors` | `ia` |
| `inspect-services [name]` | `is` |
| `inspect-status name` | Full name only |
| `inspect-supervision [path]` | `iv` |
| `inspect-connections` | `ic` |
| `inspect-streams` | `io` |
| `inspect-threads [group]` | `it` |
| `inspect-thread-groups [group]` | `ig` |
| `inspect-thread-backtrace serial` | `ib` |
| `thread-state [target]` | `st` |
| `import module ...`, `load upload` | Full names only |
| `run file argument ...` | `r` |
| `list-uploads`, `list-modules` | `lu`, `lm` |
| `input text`, `eof`, `exception` | Full names only |
| `help` | `?` |
| `quit` | `q` |

Inspection accepts server object serials or group names. Ambiguous names require
a serial. Serials are process-local, can become stale, and confer no authority.
Thread listings restricted to a group show its immediate threads; group listings
show the recursive tree.

Preserve Gambit's `b`, `be`, `bed`, `e`, `ed`, `y`, and `i`. Numeric
arguments to backtrace/environment commands refer to frames, not object serials.
Bare numbers select frames; `+`, `-`, `N+`, `N-`, `++`, and `--` navigate
them. Double moves use the default ten-frame head size.
`t`, `d`, and `abort` unwind to session top level; nested debugger levels are
not implemented. `h`, `qt`, `c`, `s`, `l`, and `v` remain reserved.
`q`/`quit` deliberately disconnect without terminating the server.
`disconnect`/`dc` are equivalent.

### Debug-shell logs and memory

Supply `logger:` to `new-repl-frontend` to enable:

- `(list-logs [SINK])`, `(cat-log FILE [SINK])`, and `(tail-log FILE [N [SINK]])`.
  Tail defaults to 20 lines of a finite snapshot. Gzip archives are decoded.
- `(stream-logs NAME [LEVEL [SOURCES]])` follows new records using Logger's live
  stream, independently of file rotation. It returns immediately; `stop-logs`
  closes the stream and joins its reader, including when no records arrive.
  NAME is supplied by the user and remains manageable through Logger's API.
- `(search-logs REGEX [SINK])`, `search-next`, and `close-search` use Logger's
  authorized, expiring snapshot cursor and return one `LogSearchPage` at a time.

File snapshots and live records are separate operations; combining them is not
an exact file-offset continuation. Output goes to the constructor's `output:`
port (default current output), which is borrowed and never closed.

`im` / `inspect-memory` returns process GC counters. `ih` / `inspect-heap` collects
GC and prints counts by object type and frame creator. These use the ported
`:std/debug/heap` and `:std/debug/memleak` modules, synchronized through Loader.
`(watch-heap [SECONDS])` prints an initial summary followed by deltas (default
60 seconds). Supply `repl:` to the frontend constructor for independent sampling
sessions, so the main session remains usable while observing. `stop-heap` is acknowledged by the controller while its sample subactor runs;
the caller then waits for that admitted sample to finish and close its session.
Only aggregate counts are retained between snapshots. Heap walking is an
intrusive diagnostic and observes a changing process, not an atomic snapshot.

Thread-state output includes the waited-on mutex's serial/name and its owner's
thread serial/name, read from the mutex without locking it. This is a snapshot
of ownership, not a new field in the thread-state representation.

## Exports

| Binding | Purpose |
| --- | --- |
| [`ReplConfig`](#configuration) | Session capacity, lifetime, and pipe capacity. |
| [`Repl`](#interfaces), [`ReplSession`](#interfaces) | Open sessions; evaluate, inspect, debug, and access IO. |
| [`EvalResult`](#results), [`repl-result-values`](#results) | Printed/serialized values and errors. |
| [`ReplStatus`](#snapshots), [`ReplThreadInfo`](#snapshots) | Service/session status and thread inventory. |
| [`ReplTicket`](#wire-records), [`ReplSource`](#wire-records) | Readable protocol values. |
| [`actor:/sys/repl`](#service-names), [`proto:/sys/repl`](#service-names) | Versioned service identity/protocol. |
| [`repl-command`](#command-dispatch), [`repl-command-help`](#command-dispatch) | Dispatch client comma commands. |
| [`new-repl-client`](#construction), [`new-repl-params`](#construction) | Client and supervised service construction. |
| [`ReplFrontend`](#frontend), [`new-repl-frontend`](#frontend) | Optional client expansion context. |
| [`repl-close-frontend!`](#repl-close-frontend) | Release the client session and observers. |
| [`current-repl-arguments`](#script-arguments) | Request-local script arguments. |
| [`repl-eval-source`](#source-and-scripts), [`repl-run-script`](#source-and-scripts) | Local expansion and remote execution. |

The frontend exports require the explicit `:std/ensemble/client/repl` import. Importing the
service does not load the Gerbil expander.

## Reference

### Types and templates

#### Configuration

```scheme def
(defclass ReplConfig
  ((max-sessions :~ repl-positive? :- :fixnum := 16)
   (ttl          :~ repl-positive? :- :fixnum := 3600)
   (io-capacity  :~ repl-positive? :- :fixnum := 65536))
  final: #t)
```

ReplConfig has positive-fixnum fields `max-sessions=16`, `ttl=3600` seconds,
and `io-capacity=65536` bytes per server pipe.

#### Interfaces

```scheme def
(interface Repl
  (open check-version: (check-version? : :boolean := #t))
  => ReplSession)
(interface (ReplSession Closer)
  (eval (code : :t)
        mode: (mode :~ (one-of print object) := 'print)
        pretty: (pretty : :boolean := #f)
        width: (width :~ repl-positive? :- :fixnum := 80)
        serials: (serials : :boolean := #f)
        class-names: (class-names : :boolean := #t)
        debug: (debug : :boolean := #t)
        arguments: (arguments : (List :string) := []))
  => EvalResult
  (inspect (command : :symbol) (target : :t := #f))
  => :t
  (debug (command : :symbol) (argument : :t := #f))
  => :t
  (stdin)
  => Writer
  (stdout)
  => Reader
  (stderr)
  => Reader)
```

`Repl.open()` returns an owning ReplSession. The caller must run in an actor
with a current ActorHost and service invocation permission.

`ReplSession.eval(code, mode: 'print, debug: #t, arguments: [])` accepts lowered
Scheme and returns EvalResult. `inspect(command, target=#f)` supports threads,
groups, state, and backtrace. `debug(command, argument=#f)` operates on the
retained exception. `stdin()`, `stdout()`, `stderr()` return borrowed IO
views; `close()` releases the session. Closer is separately downcastable.

#### Results

```scheme def
(defclass EvalResult
  ((mode    :~ (one-of print object))
   (printed : List := [])
   (payload :? :u8vector := #f)
   (error   :? :string := #f)
   (debug   : :boolean := #f))
  final: #t)
(def (repl-result-values (result : EvalResult))
  => List)
```

EvalResult fields: `mode`, `printed`, `payload`, `error`, `debug`.
Printed mode uses std/format and supports cycles. False printed entries denote
void; an empty list denotes zero values. Object mode serializes the complete
value list before replying, preserving cycles and sharing within and across
returned values. Serde's class policy rejects live runtime resources,
including nested ones. Serialization failure returns an error without repeating
execution. Custom classes still require receiving-side reader support.

`repl-result-values(result)` extracts printed values or deserializes object
values; it raises on error. Inspect fields directly when entering the debugger.

Printed evaluation accepts `pretty:`, `width:`, `serials:`, and `class-names:`
(defaults `#f`, `80`, `#f`, `#t`). Pretty formatting uses
[`pretty-object`](../../../format/pretty.md) on the server; serial annotations
identify server objects. Object result mode is unaffected.

#### Snapshots

```scheme def
(defclass ReplStatus
  ((state    :~ (one-of idle running debugging closing))
   (sessions : :fixnum := 0)
   (thread   :? :integer := #f))
  final: #t)
(defclass ReplThreadInfo
  ((serial : :integer)
   (kind   :~ (one-of thread group))
   (name   : :string)
   (parent :? :integer := #f)
   (state  : :string))
  final: #t)
```

ReplStatus contains state, session count, and optional evaluation-thread serial.
ReplThreadInfo contains serial, kind (thread/group), name, parent serial, and
printable state.

#### Wire records

```scheme def
(defclass ReplSource
  ((code  : :t)
   (path  :? :string := #f)
   (start :? :integer := #f)
   (end   :? :integer := #f))
  final: #t)
(defclass ReplTicket
  ((peer  : Peer)
   (token : Token))
  final: #t)
```

ReplTicket carries peer and token. ReplSource carries code, path, start, and end.
Neither serializes a continuation or port.

### Constants

#### Service names

```scheme def
(def actor:/sys/repl "/sys/repl/v0")
(def proto:/sys/repl "/sys/repl/v0")
```

Both constants are `/sys/repl/v0`.

### Procedures

#### Command dispatch

```scheme def
(def (repl-command (self : ReplFrontend)
                   (command : :t))
  => :t)
```

Dispatch a command from the client frontend. `repl-command-help` contains printable help. See the [client frontend](../../client/repl.md#repl-command).

#### Construction

```scheme def
(def (new-repl-client (peer : Peer)
                      host: (host : Host := (current-host))
                      timeout: (timeout : :real := 300))
  => Repl)
(def (new-repl-params (config :? ReplConfig := #f)
                      directory: (directory : :string := (service-directory actor:/sys/repl)))
  => ActorParams)
```

`(new-repl-client peer host: (current-host) timeout: 300)` returns Repl and
borrows its Host. `(new-repl-params config directory: ...)` returns ActorParams;
false config selects defaults and directory defaults to the service directory.

#### Frontend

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

Create a client expansion context for a session. Supply borrowed clients to enable the corresponding commands. See the [client frontend](../../client/repl.md#new-repl-frontend).

#### repl-close-frontend!

```scheme def
(def (repl-close-frontend! (self : ReplFrontend))
  => :void)
```

Close live log output and an active search cursor, stop the heap observer
and its auxiliary session, then close the main REPL session. The `q` and
`quit` commands invoke this procedure. The [client frontend](../../client/repl.md#repl-close-frontend)
also exposes it for use in cleanup handlers.

#### Script arguments

```scheme def
(def current-repl-arguments (make-parameter []))
```

`current-repl-arguments` is a parameter containing the request's argument strings.

#### Source and scripts

```scheme def
(def (repl-eval-source (self : ReplFrontend)
                       (source : :t)
                       mode: (mode :~ (one-of print object) := (ReplFrontend-mode self))
                       debug: (debug : :boolean := #t)
                       arguments: (arguments : (List :string) := []))
  => EvalResult)
(def (repl-run-script (self : ReplFrontend)
                      (path : :string)
                      (arguments : (List :string) := [])
                      debug: (debug : :boolean := #f)
                      result: (on-result : :procedure := void))
  => (:- EvalResult))
```

Expand source on the client and evaluate it in the remote session. Abort a retained debugger before evaluating another form. When running a script, `result:` receives each result as it arrives. See the [client frontend](../../client/repl.md#repl-eval-source).
