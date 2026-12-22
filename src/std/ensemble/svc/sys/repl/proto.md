# REPL service messages

The service distinguishes requests to open a session, evaluate code, inspect
state and enter the debugger. Clients normally invoke the corresponding
interface methods.

Follow the evaluation request to see how code reaches the service. Inspection
has its own messages because it needs to identify the execution state the user
wants to examine.

```scheme
(import :std/ensemble/svc/sys/repl/proto)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`!Debug`](#debug) | Ask the service to run a debugger command with the given argument. |
| [`!Eval`](#eval) | Ask the service to evaluate the encoded expression and return results in the requested mode. |
| [`!Inspect`](#inspect) | Ask the service to inspect the requested thread, group or execution state. |
| [`!Open`](#open) | Ask the service to open a session with optional client version checking. |
| [`!Request`](#request) | Common message type for requests addressed to the REPL. |

See also [REPL service](../repl.md).

## Reference

### Types and templates

#### !Debug

```scheme def
(defclass (!Debug !Request)
  ((command  :~ (one-of b be bed e ed y i frame exception abort))
   (argument : :t))
  final: #t)
```

Requests that the service run a debugger command with the given argument.

#### !Eval

```scheme def
(defclass (!Eval !Request)
  ((code        :  :u8vector)
   (mode        :~ (one-of print object))
   (pretty      :  :boolean := #f)
   (width       :~ repl-positive? :- :fixnum := 80)
   (serials     :  :boolean := #f)
   (class-names :  :boolean := #t)
   (debug       :  :boolean)
   (arguments   :  (List :string)))
  final: #t)
```

Requests that the service evaluate the encoded expression and return results in
the requested mode.

#### !Inspect

```scheme def
(defclass (!Inspect !Request)
  ((command :~ (one-of threads groups state backtrace))
   (target  : :t))
  final: #t)
```

Requests that the service inspect the requested thread, group or execution state.

#### !Open

```scheme def
(defclass (!Open !Request)
  ((version        : :string)
   (check-version? : :boolean := #t))
  final: #t)
```

Requests that the service open a session with optional client version checking.

#### !Request

```scheme def
(defstruct !Request ())
```

Common message type for requests addressed to the REPL.
