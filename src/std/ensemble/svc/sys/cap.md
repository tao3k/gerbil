# Capability administration service

## Overview

`:std/ensemble/svc/sys/cap` administers the Server's live capability context through
`/sys/cap/v0`. The local `Server.capabilities()` facade and remote client implement
the same `Cap` interface.

A management tool can take a `Cap` argument and display the same status from
inside the Server or from a console. Only the code that obtains the interface
needs to know where the tool runs.

```scheme
(import :std/ensemble/svc/sys/cap)
```

### Installation and ownership

```scheme
(import :std/ensemble/server
        :std/ensemble/svc/sys/cap)

(new-server home passphrase
  system: [(cons actor:/sys/cap new-cap-params)])
```

The Server constructs one administration facade over the capability context already
owned by its Host. Cap borrows that facade. It does not open another database or
keystore, expose private keys, or implement `Closer`. Local inventory entries and
Token graphs are borrowed immutable values; remote requests/results use the existing
serde representation and canonical UCAN signature format.

The service runs in its own service directory and publishes readiness after its
borrowed facade and controller are ready. The supervisor reserves/registers the
service name. Standard actor control provides status, ping, and shutdown. Restart
belongs to the Server/supervisor and uses the existing dependency order.

A bounded set of subactors performs database and cryptographic operations. The
controller remains responsive to control requests while work is pending. Concurrent
requests may complete in any order; await a mutation reply before issuing work
that depends on it. Capacity exhaustion fails immediately rather than adding a
second queue. Shutdown stops admission and joins all admitted workers, including
failed reply workers, before allowing the Server to close the Host and storage.

Authentication and authorization remain at the Host boundary. Capability to invoke
`/sys/cap/v0` grants administration of trust and issuance under the Server identity;
network connectivity alone does not confer this permission. Local access through
`Server.capabilities()` is trusted in-process administration.

Lifecycle and successful mutations are logged at INFO under `/ensemble/svc/sys/cap`.
Request activity uses VERBOSE; request failures and capacity use DEBUG. Operation
and worker-join failures include `exception: (exception->string e)`. Operation
errors are also returned to the authorized caller as actor errors; a failed reply
is not retried and does not crash the controller.

### Trust and issuance

Explicit roots, anchors, and saved tokens use the existing persistent context and
its synchronization. Changes are visible to subsequent live context operations.
Adding an anchor verifies signatures, expiration, and delegation without requiring
existing trust in that anchor. Output anchors supply outgoing delegations; they do
not establish input trust.

`roots()` lists all effective trust roots, including inherited Server roots.
`roots(#f)` lists only explicit persisted roots. Principals present when the context opened
also establish implicit roots. Removing an explicit root does not remove that
implicit trust. Removing a root or anchor is not token revocation and does not cancel
already admitted operations or streams.

Grant/delegation sign using the configured Server identity and save the resulting
token before replying. Signing or persistence failure returns an error without
publishing a token. Saving records issuance; it does not install an anchor. A lost
reply may leave a saved token, and retrying issuance creates a new token.

Delegation reuses the UCAN extension's parent validation, protocol/group narrowing,
and expiration clamp. Issuers cannot be selected remotely. This API does
not support revocation, private-key management or identity rotation. Token
signatures cover arguments, but the grant and delegation operations do not
accept argument restrictions.

## Exports

| Binding | Purpose |
| --- | --- |
| [`Cap`](#cap) | Manage capability grants and delegation. |
| [`CapConfig`](#capconfig) | Set limits for the capability service. |
| [`CapStatus`](#capstatus) | Inspect the capability service's current state. |
| [`CapVerification`](#capverification) | Report the outcome of checking a capability. |
| [`actor:/sys/cap`](#endpoint-constants), [`proto:/sys/cap`](#endpoint-constants) | Identify the capability actor and its request protocol. |
| [`cap-capacity?`](#cap-capacity) | Check a capability service capacity limit. |
| [`new-cap-client`](#new-cap-client) | Create a client for the capability service. |
| [`new-cap-params`](#new-cap-params) | Build the supervised actor parameters for the capability service. |

## Reference

### Types and templates

#### Cap

```scheme def
(interface Cap
  (principals)
  => List
  (roots (implicit? : :boolean := #t))
  => List
  (add-root! (did : :string))
  => :void
  (remove-root! (did : :string))
  => :void
  (input-anchors)
  => List
  (output-anchors)
  => List
  (add-input-anchor! (token : Token))
  => :void
  (remove-input-anchor! (token : Token))
  => :void
  (add-output-anchor! (token : Token))
  => :void
  (remove-output-anchor! (token : Token))
  => :void
  (list-tokens)
  => List
  (grant! (type     :~ (one-of ,DELEGATE ,INVOKE ,BROADCAST) :- :fixnum)
          (audience :  :string)
          (subject  :  :string)
          (protocol :  :string)
          (expire   :~ uint64? :- :integer)
          (group    :? :string := #f))
  => Token
  (delegate! (parent   :  Token)
             (type     :~ (one-of ,DELEGATE ,INVOKE ,BROADCAST) :- :fixnum)
             (audience :  :string)
             (subject  :  :string)
             (protocol :  :string)
             (expire   :~ uint64? :- :integer)
             (group    :? :string := #f))
  => Token
  (verify (token : Token))
  => CapVerification)
```

| Method | Result | Meaning |
| --- | --- | --- |
| `principals()` | list of DID strings | All principals in the live keystore. |
| `roots([implicit?])` | list of DID strings | Effective roots by default. Pass `#f` for explicit persisted roots only. |
| `add-root!(did)`, `remove-root!(did)` | void | Normalize unsigned DID input and update explicit trust. |
| `input-anchors()`, `output-anchors()` | list of Token | Current unexpired anchors. |
| `add-input-anchor!(token)`, `remove-input-anchor!(token)` | void | Install/remove incoming trust. |
| `add-output-anchor!(token)`, `remove-output-anchor!(token)` | void | Install/remove outgoing delegation credentials. |
| `list-tokens()` | list of Token | Saved unexpired issued tokens. |
| `grant!(type, audience, subject, protocol, expire, group = #f)` | Token | Issue and save a root token under the Server identity. |
| `delegate!(parent, type, audience, subject, protocol, expire, group = #f)` | Token | Issue and save a child token. Pass the parent’s subject to retain its scope, or narrow a wildcard to a Server DID. |
| `verify(token)` | CapVerification | Verify signatures, chain validity, expiration, and live input trust. |

`type` is one of `DELEGATE`, `INVOKE`, or `BROADCAST` from
`:std/ensemble/ucan/interface`. `audience` is a DID or `"*"`; unsigned DID inputs
are normalized. `protocol` is a string, `expire` an unsigned 64-bit absolute Unix
second value, and `group` a string or false. Delegation clamps expiration to the
parent's expiration. Signed Token fields are never rewritten or normalized.

Inventory has no pagination or remote predicate execution. It returns the existing
backend lists and is subject to the Host's message-size limits. Mutations return
only after the corresponding backend operation completes. Local exceptions retain
their native types; remote operation failures become `ActorError` through the client.

#### CapConfig

```scheme def
(defclass CapConfig
  ((max-requests :~ cap-capacity? :- :fixnum := 16))
  final: #t)
```

Format-readable class with `max-requests`, a positive fixnum defaulting to `16`.
This bounds concurrent service request subactors, not the contents of inventory
results. The Server reads it from the service's `config` file.

#### CapStatus

```scheme def
(defclass CapStatus
  ((active       : :fixnum)
   (max-requests : :fixnum))
  final: #t)
```

Readable response to standard `!Status`, containing `active` and `max-requests`
fixnums. The controller reaps finished workers before taking the count.

#### CapVerification

```scheme def
(defclass CapVerification
  ((valid? :  :boolean)
   (reason :? :string := #f))
  final: #t)
```

Readable class with boolean `valid?` and optional string `reason`. Successful
verification returns true and no reason. Invalid credentials or absent input trust
return false with the backend reason. Key, codec, and storage exceptions propagate
as operation errors rather than being represented as invalid credentials.

### Constants

#### Endpoint constants

```scheme def
(def actor:/sys/cap "/sys/cap/v0")
(def proto:/sys/cap "/sys/cap/v0")
```

`actor:/sys/cap` and `proto:/sys/cap` both equal `"/sys/cap/v0"`.

### Macros

#### cap-capacity?

```scheme def
(cap-capacity? x)
```

Contract macro accepting positive fixnums.

### Procedures

#### new-cap-client

```scheme def
(def (new-cap-client (peer : Peer)
                     timeout: (timeout : :real := 30))
  => Cap)
```

Constructs a remote facade using `defcall-actor`. Timeout is in seconds. The caller
must run in an actor/Host context and have the capability for the service protocol.
The facade owns no connection or actor and has no close operation.

#### new-cap-params

```scheme def
(def (new-cap-params (config :? CapConfig := #f)
                     directory: (directory : :string := (service-directory actor:/sys/cap)))
  => ActorParams)
```

Construct in a live `current-server` context, normally through the Server's system
factory list. Captures its borrowed administration facade, configuration snapshot,
and expanded directory for all supervised incarnations. False configuration uses
`CapConfig` defaults. The owning supervisor handles registration and restarts.
