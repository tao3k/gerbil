# Standard actor protocols

## Overview

The control protocol lets actors with unrelated application protocols
answer the same ping, status and shutdown requests. The result records
also work with application messages. Import [`:std/actor`](../actor.md)
for these bindings together with the send and receive forms.

A supervisor can ask each worker for its status without understanding how that
worker handles jobs. The worker decides where to handle those requests in its
receive loop.

```scheme
(import :std/actor/proto)
```

### A local control loop

```scheme
(import :std/actor)

(def worker
  (spawn
   (lambda ()
     (let/cc stop
       (while #t
         (<- protocol: proto:/actor/control
             ,(@ping)
             ,(@shutdown (stop 'done))))))))
(def peer (LocalActor worker))
(ping-actor peer)      ; => OK
(shutdown-actor peer)  ; => shutdown
(thread-join! worker)  ; => done
```

The comma inserts one reaction into the [receive form](interaction.md).
Joining the thread after the acknowledgement waits for the loop to exit.

## Exports

| Binding | Purpose |
| --- | --- |
| [`!Error`](#error) | Return a failure as a message. |
| [`!OK`](#ok) | Return a successful result. |
| [`!Ping`](#ping), [`!Shutdown`](#shutdown), [`!Status`](#status) | Request a control operation. |
| [`!Result`](#result) | Recognize either kind of reply. |
| [`ActorError`, `actor-error?`](#actorerror) | Handle a failure raised in the calling actor. |
| [`actor-error-auth-required`](#actor-error-auth-required) | Recognize a request for authority. |
| [`proto:/actor/control`](#protoactorcontrol) | Name the control protocol. |
| [`@ping`](#ping-1), [`@shutdown`](#shutdown-1), [`@status`](#status-1), [`@unexpected`](#unexpected) | Add standard reactions to a receive form. |
| [`defcall-actor`](#defcall-actor) | Define a procedure that interprets a result reply. |
| [`raise-actor-error`](#raise-actor-error) | Raise an actor error locally. |
| [`with-result`](#with-result) | Extract a value or handle an error reply. |
| [`ping-actor`](#ping-actor) | Check that a peer is answering requests. |
| [`shutdown-actor`](#shutdown-actor) | Ask a peer to shut down. |

## Reference

### Types and templates

#### !Error

```scheme def
(defstruct (!Error !Result)
  ((message : :string)
   (code :? :integer)
   (protocol :? :string))
  constructor: :init!)
```

`(!Error message code protocol)` carries a string and two optional
fields. The integer code and protocol string both default to `#f`.
Receiving this record does not itself raise an exception.

#### !OK

```scheme def
(defstruct (!OK !Result)
  ((value : :t))
  final: #t)
```

`(!OK value)` carries one value, including `#f`. This distinguishes a
successful negative answer from a failure.

#### !Ping

```scheme def
(defstruct !Ping () final: #t)
```

`(!Ping)` requests a liveness reply.

#### !Result

```scheme def
(defstruct !Result ())
```

Both `!OK` and `!Error` extend `!Result`. Use `!Result?` to recognize
a result and `with-result` to distinguish the two cases.

#### !Shutdown

```scheme def
(defstruct !Shutdown () final: #t)
```

`(!Shutdown)` requests shutdown. The acknowledgement can arrive before
the actor has released its resources.

#### !Status

```scheme def
(defstruct !Status () final: #t)
```

`(!Status)` asks for a service-specific report.

#### ActorError

```scheme def
(deferror-class ActorError ((code :? :integer) (protocol :? :string)) actor-error?
  (lambda (self message code: (code :? :integer := #f)
                protocol: (protocol :? :string := #f)
                where: (where #f) irritants: (irritants [])) ...))
```

An [`Error`](../error.md#error) with optional `code:` and `protocol:`
fields. Both `ActorError?` and `actor-error?` recognize the exception.

### Constants

#### actor-error-auth-required

```scheme def
(def actor-error-auth-required -1)
```

The code `-1` is reserved across protocols. The receiving application
decides whether to grant the requested authority.

#### proto:/actor/control

```scheme def
(def proto:/actor/control "/actor/control/v0")
```

The string `"/actor/control/v0"` identifies the protocol used by the
control reactions and their callers.

### Macros

#### @ping

```scheme def
(@ping)
```

`,(@ping)` answers `!Ping` with `(!OK 'OK)`.

#### @shutdown

```scheme def
(@shutdown exit ...)
```

`,(@shutdown body ...)` sends `(!OK 'shutdown)` and then runs the body.
The body decides how to end the loop and clean up.

#### @status

```scheme def
(@status body ...)
```

`,(@status body ...)` handles `!Status`. Supply a reply in the body,
for example `,(@status (--> (!OK 'ready)))`.

#### @unexpected

```scheme def
(@unexpected log-it)
```

Splice `,@(@unexpected log-it)` **last**. It catches unmatched messages,
logs the source, message and protocol, and sends an error if the sender
expects a reply.

#### defcall-actor

```scheme def
(defcall-actor (proc arg ...) expr)
(defcall-actor (proc arg ...) expr error: error-msg error-irritant ...)
```

`(defcall-actor (name arg ...) expr)` defines a procedure that evaluates
`expr`, unwraps an `!OK` reply and raises `ActorError` for an `!Error`.
Use `error: prefix irritant ...` after `expr` to add context.

#### raise-actor-error

```scheme def
(raise-actor-error where message irritants ...)
(raise-actor-error where message code: code irritants ...)
(raise-actor-error where message code: code protocol: protocol irritants ...)
```

`(raise-actor-error where message code: code protocol: protocol irritant ...)`
raises an `ActorError`. The protocol may be omitted, or both the code and
protocol may be omitted.

#### with-result

```scheme def
(with-result expr fail!)
```

`(with-result reply fail!)` returns the payload of `!OK` or calls
`(fail! message code protocol)` for `!Error`.

### Procedures

#### ping-actor

```scheme def
(def (ping-actor (dest : Peer)))
```

`(ping-actor peer)` sends `!Ping` and returns the successful reply's
value, normally `'OK`.

#### shutdown-actor

```scheme def
(def (shutdown-actor (dest : Peer)))
```

`(shutdown-actor peer)` sends `!Shutdown` and waits for the reply,
normally `'shutdown`.
