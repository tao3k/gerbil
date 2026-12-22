# SASL client exchanges

## Overview

Use a separate SCRAM context for each authentication exchange. The caller exchanges messages with the server and advances the context in protocol order.

A SCRAM exchange spans several messages. Keep the context with the connection
while processing the challenge and final reply so that two simultaneous logins
can progress independently.

```scheme
(import :std/net/sasl)
```

### Client state

```scheme
(def (start-exchange user password)
  (def ctx (scram-sha-256-begin user password))
  (values ctx (scram-client-first-message ctx)))
```

Pass the first server reply to `scram-client-first-server-message!`,
send the result of `scram-client-final-message` and pass the final
reply to `scram-client-final-server-message!`. The exchange is complete
only when the last operation returns successfully.

## Exports

| Binding | Purpose |
| --- | --- |
| [`scram-client-final-message`](#scram-client-final-message) | Produce the client response. |
| [`scram-client-final-server-message!`](#scram-client-final-server-message) | Check the server response. |
| [`scram-client-first-message`](#scram-client-first-message) | Produce the first message. |
| [`scram-client-first-server-message!`](#scram-client-first-server-message) | Process the challenge. |
| [`scram-sha-1-begin`](#scram-sha-1-begin) | Start SCRAM-SHA-1. |
| [`scram-sha-256-begin`](#scram-sha-256-begin) | Start SCRAM-SHA-256. |
| [`ScramContext?`](#scramcontext) | Recognize an exchange context. |

## Reference

### Procedures

#### scram-client-final-message

```scheme def
(def (scram-client-final-message (ctx : ScramContext))
  => :string)
```

Requires the first server message. The context retains information needed to verify the final reply.

#### scram-client-final-server-message!

```scheme def
(def (scram-client-final-server-message! (ctx : ScramContext) (smsg : :string))
  => :void)
```

Raises on a server error, missing verifier or mismatched verifier.

#### scram-client-first-message

```scheme def
(def (scram-client-first-message (ctx : ScramContext) (nonce :? :string := #f))
  => :string)
```

Generates a nonce by default and stores the nonce and message in the context.

#### scram-client-first-server-message!

```scheme def
(def (scram-client-first-server-message! (ctx : ScramContext) (sfm : :string))
  => :void)
```

Parses and records the server data for the next step. Malformed input can raise an error.

#### scram-sha-1-begin

```scheme def
(def (scram-sha-1-begin (user : :string) (pass : :string))
  => ScramContext)
```

Use when the server and client have selected this mechanism.

#### scram-sha-256-begin

```scheme def
(def (scram-sha-256-begin (user : :string) (pass : :string))
  => ScramContext)
```

Creates a new context for the supplied credentials.

#### ScramContext?

```scheme def
(ScramContext? obj)
```

Returns a boolean. The context contains mutable exchange state.
