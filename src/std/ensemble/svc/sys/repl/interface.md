# REPL service interface

These contracts distinguish an interactive session from an individual
evaluation. The result records carry values or exception information back to
the caller.

One interactive session can run many expressions. Use the session to manage
the conversation and the result of each evaluation to decide what to display
at the prompt.

```scheme
(import :std/ensemble/svc/sys/repl/interface)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`EvalResult`](#evalresult) | Carries the printed values or encoded object payload of a remote evaluation, or an error. |
| [`Repl`](#repl) | Opens remote evaluation sessions, checking version compatibility by default. |
| [`ReplConfig`](#replconfig) | Sets limits on concurrent sessions and how long a session may remain open. |
| [`ReplSession`](#replsession) | Evaluates code and handles inspection and debugging requests until the client closes the session. |
| [`ReplSource`](#replsource) | Serializable source annotation. Containers are paths, never open ports. |
| [`ReplStatus`](#replstatus) | Reports the session state and activity visible to the client. |
| [`ReplThreadInfo`](#replthreadinfo) | Describes a thread or group by its serial number, name and parent. |
| [`ReplTicket`](#replticket) | Pairs the session peer with the token needed for subsequent requests. |
| [`actor:/sys/repl`](#actorsysrepl) | Constant `"/sys/repl/v0"` |
| [`proto:/sys/repl`](#protosysrepl) | Constant `"/sys/repl/v0"` |
| [`repl-positive?`](#repl-positive) | Check that a REPL limit or width is a positive fixnum. |
| [`current-repl-arguments`](#current-repl-arguments) | Dynamic arguments available to code running in the current REPL evaluation. |

See also [REPL service](../repl.md).

## Reference

### Types and templates

#### EvalResult

```scheme def
(defclass EvalResult
  ((mode    :~ (one-of print object))
   (printed : List := [])
   (payload :? :u8vector := #f)
   (error   :? :string := #f)
   (debug   : :boolean := #f))
  final: #t)
```

Carries the printed values or encoded object payload of a remote evaluation, or an
error.

#### Repl

```scheme def
(interface Repl
  (open check-version: (check-version? : :boolean := #t))
  => ReplSession)
```

Opens remote evaluation sessions, checking version compatibility by default.

#### ReplConfig

```scheme def
(defclass ReplConfig
  ((max-sessions :~ repl-positive? :- :fixnum := 16)
   (ttl          :~ repl-positive? :- :fixnum := 3600)
   (io-capacity  :~ repl-positive? :- :fixnum := 65536))
  final: #t)
```

Sets limits on concurrent sessions and how long a session may remain open.

#### ReplSession

```scheme def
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

Evaluates code and handles inspection and debugging requests until the client
closes the session.

#### ReplSource

```scheme def
(defclass ReplSource
  ((code  : :t)
   (path  :? :string := #f)
   (start :? :integer := #f)
   (end   :? :integer := #f))
  final: #t)
```

Associates code with its original path and source range for diagnostics.

#### ReplStatus

```scheme def
(defclass ReplStatus
  ((state    :~ (one-of idle running debugging closing))
   (sessions : :fixnum := 0)
   (thread   :? :integer := #f))
  final: #t)
```

Reports the session state and activity visible to the client.

#### ReplThreadInfo

```scheme def
(defclass ReplThreadInfo
  ((serial : :integer)
   (kind   :~ (one-of thread group))
   (name   : :string)
   (parent :? :integer := #f)
   (state  : :string))
  final: #t)
```

Describes a thread or group by its serial number, name and parent.

#### ReplTicket

```scheme def
(defclass ReplTicket
  ((peer  : Peer)
   (token : Token))
  final: #t)
```

Pairs the session peer with the token needed for subsequent requests.

### Constants

#### actor:/sys/repl

```scheme def
(def actor:/sys/repl "/sys/repl/v0")
```

Registered actor name for the `repl` service.

#### proto:/sys/repl

```scheme def
(def proto:/sys/repl "/sys/repl/v0")
```

Protocol identifier used for requests to the `repl` service.

### Macros

#### repl-positive?

```scheme def
(repl-positive? x)
```

Check that a REPL limit or width is a positive fixnum.

### Procedures

#### current-repl-arguments

```scheme def
(current-repl-arguments)
(current-repl-arguments value)
```

Dynamic arguments available to code running in the current REPL evaluation.
