# Actor Interactions

## Overview

Send messages and select which ones to receive from an actor’s mailbox.
Use `->` to send a message, `->>` to wait for a reply or `<-` to match
an incoming [envelope](message.md#envelope).

The [actor API](api.md) also exports the [message](message.md) and
[state](state.md) bindings.

A request can arrive while an actor is waiting for a reply to an earlier one.
Choose a receive pattern that identifies the message you want and leaves
unrelated messages available for the next receive.

```scheme
(import :std/actor/interaction)
```

### Sending

`send-message!` takes a complete `Envelope`. It silently drops expired envelopes,
sends directly to a `LocalActor`'s mailbox, and delegates `Handle` and `ActorGroup`
destinations to `actor-local-host`'s `send!`. Other peer kinds are invalid.
Host lookup and send failures propagate. A group send does not imply a
multi-reply collector; group-reply handling is deferred.

Sending [moves the envelope and mutable metadata](host.md#send-ownership).
After `send-message!`, callers must not mutate or resend that envelope, including
after an exception or silent drop. Construct fresh envelope/metadata wrappers for
another send; only immutable content may be shared. The send macros create fresh
envelopes, but do not deep-copy the supplied message payload.

All destinations are `Peer` values. Wrap a local thread with `LocalActor`.
For caller-supplied auth or other envelope fields, construct an `Envelope` and
use `send-message!`; `->`, `->>`, and `->>>` do not take an `auth:` keyword.

Both `->>` and `->>>` accept `timeout:` (real seconds, default
`default-reply-timeout`, initially 5) and `expire:` (an integer absolute Unix time
or `#f`). A supplied expiration takes precedence. Otherwise the local deadline
is the precise current time plus the timeout. The transmitted `Envelope.expire`
is the exact integer ceiling of that deadline, while the local wait uses the
unrounded deadline. For example, `timeout: 0.2` is a fractional wait, not a wait
rounded to the next Unix second. `expire: #f` here means use the timeout, not an
unbounded interaction.

Each call allocates a fresh ephemeral protocol from
`actor-next-interaction-protocol!`, advertises it in `Continue`, and waits for
that protocol, not the request protocol. This is correlation, not a one-shot
authorization grant or automatic consumption of every later reply.

### Receiving

`<-` selects envelopes by `protocol:` and payload pattern. There is no
`continue:` receive filter: reply correlation is protocol-only, not comparison
of continuation descriptors or sequence numbers. Matching does not implicitly
check the sender or authenticate the envelope. Expired envelopes are removed;
unmatched live envelopes remain available for a later receive. Raw messages are
also left in the mailbox for `<<`, rather than subjected to envelope contracts.

Each clause needs a preceding `protocol:` specification; another specification
changes the protocol for subsequent clauses. Literal `protocol: _` matches any
envelope protocol without evaluating `_`. Other protocol expressions are evaluated
once, in order, before scanning and in the enclosing reaction context. Thus a nested
`protocol: @protocol` refers to its caller's protocol, not each candidate's protocol.
The wildcard is the unbound `_` syntax marker; a lexically bound `_` remains an
ordinary protocol expression.
`timeout:` accepts relative real
seconds, an absolute time object, or `#f` for no deadline. Expiration of the wait
raises `Timeout`. A final `else` clause provides a nonblocking fallback and cannot
be combined with `timeout:`. `<<` is the raw-message counterpart and does not
accept a protocol specification.

Clauses are tried in order for each envelope. Put exact handlers before a final
wildcard catch-all; `protocol: "_"` is still an exact string protocol. The actor
protocol macro `,@(@unexpected logf)` splices a wildcard protocol directive and a
payload catch-all into the receive. It logs the matched source, message and protocol,
then uses `-->?` to send `!Error "unexpected message"` only if a reply was requested.
Use the spliced form, not `,(@unexpected logf)`. This is a matched-envelope reaction,
unlike literal `else`, which runs only when no available envelope matches and has
no new reaction bindings. An empty mailbox does not trigger the catch-all.

Under `protocol: proto:/actor/control`, `,(@status body ...)` supplies the
`!Status` reaction pattern, alongside `,(@ping)` and `,(@shutdown exit ...)`.
Its body owns the status reply and error handling, and has the usual reaction
bindings. For example, `,(@status (--> (!OK (service-status self))))`; services
can instead use their existing reply/logging wrapper inside the body.

In a reaction body, `@envelope`, `@source`, `@message`, `@protocol`, and
`@continue` refer to the matched envelope and its fields. These are lexical
syntax-parameter bindings, not transferable actor identity. Nested reactions
bind their own context; after they return, the enclosing bindings apply again.

### Reply Construction

`send-reply!` constructs a fresh outgoing envelope and, when needed, a fresh `Auth`
wrapper. Its optional `continue:` descriptor is installed directly and consumed
with the reply, not copied. Do not reuse or mutate that `Continue` after the call,
even if the call raises. Separate replies need separate mutable descriptors;
their immutable grant references may be shared. The received request is borrowed
for reply construction, not itself resent or consumed by this helper.

The standard result types in [standard protocols](proto.md), `!OK` and `!Error`, are
structs. `(!Error message)` defaults its code and protocol to `#f`;
`(!Error message code protocol)` supplies an integer code and a string identifying
the reporting protocol. Every protocol uses `actor-error-auth-required` (`-1`)
to report that authorization is required. Raw callers can recognize this code
in `!Error-code`, and callers using `defcall-actor` can recognize it in
`ActorError-code`. The other codes have protocol-specific meanings.
The protocol argument is optional even when
a code is supplied. This is not the envelope's ephemeral reply-delivery protocol
and does not establish authorization. Zero is
a valid code. A missing or unknown code requires the caller's generic error policy;
do not parse human-readable messages for machine decisions. Message-only positional
patterns continue to match coded errors.

`with-result` returns an `!OK` value or calls its failure procedure with three
arguments: the error message, code, and protocol. `defcall-actor` propagates these into
`ActorError-code` and `ActorError-protocol`. Its exception message is `context: remote message`, and it also
preserves the remote-message irritant. The default context is `actor error`.
`raise-actor-error` accepts `(raise-actor-error where message code: code protocol: protocol irritants ...)`;
the `protocol:` clause can be omitted, as can both clauses for a message-only error.
Direct `ActorError` construction accepts optional `code:` and `protocol:` keywords.
Missing or unknown protocol/code pairs use generic error handling.

`send-reply!` takes a payload and the request envelope, with optional
`continue:` (`Continue` or `#f`). It requires the request to advertise a
continuation and its source to be a `LocalActor` or `Handle`. The new envelope
uses the current local peer as source, the request source as destination, the
advertised reply protocol, and the request's expiration unchanged.

If the request's `Continue.auth` is nonfalse, the reply gets a new `Auth` whose
`auth` field carries that hint. Otherwise its auth is `#f`. The request's
`Envelope.auth` and its nonce are never copied into the reply; the new `Auth`
leaves its nonce unset for the Host to fill. Envelope signatures are detached
transport data and are not stored in Auth.

Inside a reaction, `-->` sends a reply; `-->?` sends only when a continuation is
present. `-->>` sends a reply advertising another fresh ephemeral protocol, then
receives on that protocol using its supplied reaction clauses. Its wait inherits
the enclosing envelope's absolute expiration, without resetting a timeout. If
that expiration is `#f`, the wait has no deadline; it does not acquire the default
five-second timeout.

Context example: after importing `:std/actor/api`, this handler expects a caller
to send `"start"` with a continuation, then reply `"finish"` to its `"ready"`
envelope. It is not a standalone client/server example. The initial receive's
five-second timeout does not bound the subsequent `-->>` wait.

```scheme
(<- protocol: "/example/request/v0" timeout: 5
    ((equal? "start")
     (-->> "ready"
       ((equal? "finish") @message))))
```

`--->` takes a destination, payload, protocol, and reaction clauses. It calls
`->>>` with defaults and matches the reply payload in a new reaction context.
An independent nested `->>>` (including one started by `--->`) does not
automatically inherit an ancestor's expiration. Pass `expire:` explicitly to
`->>>` when that bound is required; this differs from `-->>`'s inherited bound.

## Exports

The index includes implementation exports exposed by this module's `export #t`.
Compiler-generated procedure wrappers belong to their source procedure's entry.
Expansion helpers are phase-1 exports. Gambit extern bindings are out of scope.

| Symbol | Kind / purpose |
| --- | --- |
| [`default-reply-timeout`](#default-reply-timeout) | Default request timeout. |
| [`mailbox-empty`](#mailbox-empty) | Empty traversal sentinel. |
| [`mailbox-timeout`](#mailbox-timeout) | Timeout sentinel. |
| [`--->`](#request-and-react) | Request and react to the reply. |
| [`-->`](#reply) | Reply in a reaction. |
| [`-->>`](#reply-and-react) | Reply and continue an interaction. |
| [`-->?`](#reply-if-expected) | Reply only if requested. |
| [`<-`](#receive-envelope) | Selectively receive an envelope. |
| [`<<`](#receive-raw) | Selectively receive a raw mailbox value. |
| [`@@continue`](#parameter-continue) | Backing syntax parameter. |
| [`@@envelope`](#parameter-envelope) | Backing syntax parameter. |
| [`@@message`](#parameter-message) | Backing syntax parameter. |
| [`@@protocol`](#parameter-protocol) | Backing syntax parameter. |
| [`@@source`](#parameter-source) | Backing syntax parameter. |
| [`@continue`](#reaction-continue) | Current reaction continuation. |
| [`@envelope`](#reaction-envelope) | Current reaction envelope. |
| [`@message`](#reaction-message) | Current reaction payload. |
| [`@protocol`](#reaction-protocol) | Current reaction protocol. |
| [`@source`](#reaction-source) | Current reaction source. |
| [`->`](#send) | Send without requesting a reply. |
| [`->>`](#request-message) | Request and return the reply payload. |
| [`->>>`](#request-envelope) | Request and return the reply envelope. |
| [`generate-receive`](#generate-receive) | Phase-1 receive expansion. |
| [`generate-receive-envelope`](#generate-receive-envelope) | Phase-1 envelope receive expansion. |
| [`generate-receive-envelope-e`](#generate-receive-envelope-e) | Phase-1 envelope matcher generation. |
| [`generate-receive-raw`](#generate-receive-raw) | Phase-1 raw receive expansion. |
| [`generate-receive-raw-e`](#generate-receive-raw-e) | Phase-1 raw matcher generation. |
| [`mailbox-extract-and-next`](#mailbox-extract-and-next) | Remove the current value and continue traversal. |
| [`mailbox-next`](#mailbox-next) | Nonblocking mailbox traversal. |
| [`parse-receive`](#parse-receive) | Phase-1 receive parser. |
| [`reaction-timeout`](#reaction-timeout) | Normalize a receive timeout. |
| [`send-message!`](#send-message) | Send a complete envelope. |
| [`send-reply!`](#send-reply) | Construct and send a reply. |

## Reference

### Constants

#### default-reply-timeout

```scheme def
(def default-reply-timeout 5)
```

Value initially `5`, in seconds. Supplies the default `timeout:` for `->>` and
`->>>`; it is not a dynamic parameter and does not bound an unexpired `-->>`.

#### mailbox-empty

```scheme def
(def mailbox-empty '#(empty))
```

Distinct vector sentinel returned when nonblocking mailbox traversal has no next
value. Compare by identity with `eq?`; do not mutate it or send it as a message.

#### mailbox-timeout

```scheme def
(def mailbox-timeout '#(timeout))
```

Distinct vector sentinel used as the timeout result of a mailbox wait. Compare
by identity with `eq?`, not by structure; do not mutate it or send it as a message.

### Macros

#### ---> {#request-and-react}

```scheme def
(---> dest msg protocol continue ...)
```

`(---> dest payload protocol clause ...)` calls `->>>` with its defaults and
matches the reply payload against the supplied match clauses. Installs the
reply's reaction bindings and returns the selected clause's result. It does not
inherit an enclosing expiration or accept request timeout keywords; use `->>>`
directly when explicit timeout or expiration arguments are required.

#### --> {#reply}

```scheme def
(--> reply)
```

`(--> payload)` sends a reply to `@envelope` and returns void. Requires a reaction
context and inherits `send-reply!`'s continuation requirement and failure behavior.

#### -->> {#reply-and-react}

```scheme def
(-->> reply continue ...)
```

`(-->> payload clause ...)` replies to `@envelope` with a fresh continuation,
then receives on that new protocol and returns the selected reaction's result.
The wait inherits the enclosing envelope's expiration, or has no deadline when
it is `#f`. Supply receive clauses, not another `timeout:` or an `else` fallback:
the macro supplies its own timeout specification. See
[Reply Construction](#reply-construction) for the conversation example.

#### -->? {#reply-if-expected}

```scheme def
(-->? reply)
```

`(-->? payload)` sends only when `@envelope` has a continuation. Otherwise does
nothing, without evaluating `payload`. Requires a reaction context; errors from
an attempted reply still propagate.

#### <- {#receive-envelope}

```scheme def
(<- protocol: protocol clause ...)
```

Envelope receive macro with `protocol:`, optional `timeout:`, and payload match
clauses. Returns the selected reaction's result, or the final `else` result when
no available envelope matches. Removes the selected envelope and rewinds the
mailbox cursor before running the body. Expired envelopes are discarded; other
unmatched values remain. See [Receiving](#receiving) for protocol evaluation,
timeouts, and reaction context. No `continue:` selector is accepted.

#### << {#receive-raw}

```scheme def
(<< clause ...)
```

Raw receive macro with match clauses and optional `timeout:` or a final `else`.
Matches the mailbox value itself, including any envelope, without protocol or
expiration filtering. Removes the selected value and rewinds before evaluating
the body. Does not install envelope reaction bindings. Rejects `protocol:`;
otherwise shares `<-`'s wait and fallback rules.

#### @@continue {#parameter-continue}

```scheme def
@@continue
```

Backing syntax parameter binding `@continue` to the selected continuation.
Used by reaction expanders, not a runtime parameter.

#### @@envelope {#parameter-envelope}

```scheme def
@@envelope
```

Backing syntax parameter used by reaction expanders to bind `@envelope` to a
lexical identifier. Application reaction bodies normally use `@envelope` instead.

#### @@message {#parameter-message}

```scheme def
@@message
```

Backing syntax parameter binding `@message` to the selected payload.
Used by reaction expanders, not a runtime parameter.

#### @@protocol {#parameter-protocol}

```scheme def
@@protocol
```

Backing syntax parameter binding `@protocol` to the selected protocol.
Used by reaction expanders, not a runtime parameter.

#### @@source {#parameter-source}

```scheme def
@@source
```

Backing syntax parameter binding `@source` to the selected envelope's source.
Used by reaction expanders, not a runtime parameter.

#### @continue {#reaction-continue}

```scheme def
@continue
```

Syntax referring to the reaction's `Continue` descriptor or `#f`, not a sequence
number or the protocol selector. Its backing parameter is `@@continue`.

#### @envelope {#reaction-envelope}

```scheme def
@envelope
```

Syntax referring to the matched `Envelope` in a reaction. Use outside a reaction
is a syntax error. Its backing parameter is `@@envelope`.

#### @message {#reaction-message}

```scheme def
@message
```

Syntax referring to the reaction payload, of any type. Its backing parameter is
`@@message`.

#### @protocol {#reaction-protocol}

```scheme def
@protocol
```

Syntax referring to the reaction's string protocol. A nested receive's protocol
expression sees the enclosing binding. Its backing parameter is `@@protocol`.

#### @source {#reaction-source}

```scheme def
@source
```

Syntax referring to the reaction envelope's source `Peer`, which also satisfies
`Source?`. It is message data,
not an authenticated identity. Its backing parameter is `@@source`.

### Procedures

#### -> {#send}

```scheme def
(def (-> (dest     : Peer)
         (msg      : :t)
         (protocol : :string))
  => :void)
```

`->` takes a `Peer`, any payload, and a string protocol;
returns void. Uses the current local peer as source and sends with no
continuation, expiration, or auth. Delivery follows `send-message!`.

#### ->> {#request-message}

```scheme def
(def (->> (dest     : Peer)
          (msg      : :t)
          (protocol : :string)
          timeout: (timeo : :real := default-reply-timeout)
          expire:  (expire :? :integer := #f))
  => :t)
```

`->>` takes the same
positional arguments as `->` and returns the reply payload. `timeout:` is real
seconds, defaulting to `default-reply-timeout`; `expire:` is an integer absolute
Unix time or `#f`, defaulting to `#f`. Delegates to `->>>`, including its timeout
and failure behavior.

#### ->>> {#request-envelope}

```scheme def
(def (->>> (dest           :  Peer)
           (msg            :  :t)
           (protocol       :  :string)
           timeout: (timeo :  :real := default-reply-timeout)
           expire: (expire :? :integer := #f))
  => Envelope)
```

`(->>> dest payload protocol timeout: seconds expire: expiration)` has the same
arguments and defaults as `->>`, but returns the reply `Envelope`. Allocates a
fresh reply protocol, advertises it in `Continue`, and receives on that protocol.
A nonfalse `expire:` overrides `timeout:`; otherwise the deadline is computed
from precise current time. See [Sending](#sending) for wire rounding. Raises
`Timeout` when the wait expires; send failures propagate. Does not aggregate
group replies or authenticate the reply's source.

#### generate-receive

```scheme def
(def (generate-receive stx generate-recv-e raw?))
```

Phase-1 helper taking `stx`, a matcher generator, and `raw?`. Parses the receive
form and returns syntax for a blocking, timed, or nonblocking receive loop.
Captures protocol expressions in an outer `let*` before candidate matching.

#### generate-receive-envelope

```scheme def
(def (generate-receive-envelope stx))
```

Phase-1 helper taking `stx` and returning envelope receive expansion through
`generate-receive`. This is the expander implementation used by `<-`.

#### generate-receive-envelope-e

```scheme def
(def (generate-receive-envelope-e stx clauses loop))
```

Phase-1 matcher generator taking `stx`, parsed `clauses`, and a `loop` identifier.
Returns syntax that discards expired envelopes, matches protocol and payload,
and installs lexical reaction bindings. Non-envelope values remain unmatched.

#### generate-receive-raw

```scheme def
(def (generate-receive-raw stx))
```

Phase-1 helper taking `stx` and returning raw receive expansion through
`generate-receive`. This is the expander implementation used by `<<`.

#### generate-receive-raw-e

```scheme def
(def (generate-receive-raw-e stx clauses loop))
```

Phase-1 matcher generator taking `stx`, parsed `clauses`, and a `loop` identifier.
Returns syntax matching a raw value, extracting and rewinding on success, and
continuing the loop on a miss.

#### mailbox-extract-and-next

```scheme def
(def (mailbox-extract-and-next))
```

`(mailbox-extract-and-next)` removes the current traversal value and returns its
successor without rewinding. Returns `mailbox-empty` if there is no current value
or no successor. The caller must maintain a valid mailbox cursor; receive
expansion uses this to discard expired envelopes without losing its position.

#### mailbox-next

```scheme def
(def (mailbox-next))
```

`(mailbox-next)` returns the next value in the current thread's mailbox traversal,
or `mailbox-empty` immediately. Advances the traversal cursor without removing
the selected value or rewinding. This low-level operation shares the cursor with
Gambit's mailbox primitives; normal actor code should use `<-` or `<<`.

#### parse-receive

```scheme def
(def (parse-receive stx body raw?))
```

Phase-1 helper taking the enclosing `stx`, receive `body`, and `raw?`. Returns
four values: clauses, optional else body, optional timeout syntax, and ordered
protocol bindings.
Expands unquoted clause macros and spliced clause macros. Rejects missing
protocols in envelope clauses, protocols in raw receives, duplicate timeouts,
and a timeout combined with `else` or a nonfinal `else`.

#### reaction-timeout

```scheme def
(def (reaction-timeout timeo))
```

`reaction-timeout` preserves an absolute time object, converts relative
real seconds to an absolute deadline, or maps `#f` to `absent-obj` for an unbounded
Gambit mailbox wait. Other inputs raise a bad argument error. This is receive
machinery, not the integer wire-expiration conversion.

#### send-message!

```scheme def
(def (send-message! (e : Envelope))
  => :void)
```

`send-message!` takes an `Envelope` and returns void. Drops expired
envelopes, delivers `LocalActor` destinations directly, and sends `Handle` or
`ActorGroup` destinations through the local Host. Invalid peer kinds raise a bad
argument error; Host failures propagate. See [Sending](#sending).

#### send-reply!

```scheme def
(def (send-reply! (msg                :  :t)
                  (in-reply           :  Envelope)
                  continue: (continue :? Continue := #f))
  => :void)
```

`send-reply!` returns void. `request`
must be an `Envelope`; the optional `continuation` is a `Continue` or `#f`,
defaulting to `#f`. Requires the request's continuation and a `LocalActor` or
`Handle` source, otherwise raises a bad argument error. Uses the advertised reply
protocol, inherited expiration, and fresh auth hint described in
[Reply Construction](#reply-construction).
