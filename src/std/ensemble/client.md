# Ensemble Client

## Overview

A Client runs an outbound-only Host. Open a named profile with `open-client`
to reuse its identity, credentials and static routes across sessions. A Client
can discover peers through the resolver without starting a service tree,
listener or publisher.

Use `call-with-client` for the duration of a command. For a test with a fresh
identity, consider `new-ephemeral-client`.

```scheme
(import :std/ensemble/client)
```

### Provisioning and use

Create a profile once with `create-client!` from
[client/util](client/util.md). Choose a semantic name such as `alice.laptop`.
The default home follows the [standalone client data directory](client/config.md#client-directory).
Provisioning also accepts an explicit directory. Provision trust and tokens for the resulting stable DID, and
install static routes before opening it. Upstreams need static bootstrap routes.

```scheme
(import :std/ensemble/client :std/ensemble/client/util)

;; Once, with passphrase supplied by the application:
(create-client! "alice.laptop" passphrase)

;; Each session, after provisioning credentials and routes:
(call-with-client "alice.laptop" passphrase
  (lambda ((client : Client))
    (displayln (client.name))))
```

Import `:std/ensemble/client/repl` explicitly for the debug console. The base
Client module does not import the frontend or the expander. See
[REPL frontend](client/repl.md) for session, script and log commands.
To start an interactive shell and reattach later, see the
[programmatic shell example](client/shell.md#running-bash).

### On-demand actor authority

Clients first send the request with their existing credentials. If the destination
Host rejects its authority before dispatch, the calling actor can ask an operator
for a delegation. To use the profile agent when opening a remote REPL:

```scheme
(import :std/actor :std/ensemble/client :std/ensemble/agent :std/ensemble/svc/sys/repl)

(with-client client
  (lambda ()
    (using ((repl (new-repl-client (Handle peer actor:/sys/repl)) : Repl)
            (session (repl.open) : ReplSession))
      (unwind-protect (session.eval '(+ 40 2)) (session.close))))
  agent: (new-profile-auth-agent (agent-socket-path "work")))
```

An AuthAgent receives the Client DID and an AuthorizationRequired exception with
the target DID, protocol and required expiration. It returns a list of signed
delegations. The Client validates and installs them as output anchors. Later operations, including calls after reopening a named
Client, use it while it covers their requested lifetime. Input trust stays with
the receiving Host.

The caller checks the correlated reply's source and the common
`actor-error-auth-required` code. Each new grant allows a retry with a fresh
continuation. A cold call can acquire connection, actor-stream and service
authority in turn. The actor transport can use a shorter grant than the
connection it travels over. Network renews the linked stream with available
authority. The service invocation proof must still cover the message deadline.
A repeated requirement for the same peer and protocol ends
the call. A relative timeout starts again for each attempt. An explicit
absolute expiry still applies. Service
errors and transport timeouts propagate directly. One-way sends have no
rejection to act on. With the default agent (`#f`), the caller receives the typed rejection.
See [Ensemble authorization](auth.md) for the retry boundary and error types.

## Exports

| Binding | Purpose |
| --- | --- |
| [`Client`](#client) | Access an open client's identity, Host and credentials. |
| [`call-with-client`](#call-with-client) | Open a profile, run a procedure in a client actor and close the client. |
| [`:std/ensemble/client/config`](client/config.md#exports) | Configure a client profile and locate its files. |
| [`current-ensemble-auth-agent`](#on-demand-actor-authority) | Select the agent that supplies additional request authority. |
| [`current-ensemble-client`](#current-ensemble-client) | Get or bind the client for the current dynamic extent. |
| [`new-client`](#new-client) | Open an existing client home. |
| [`new-ephemeral-client`](#new-ephemeral-client) | Create a session with a fresh identity and in-memory credentials. |
| [`open-client`](#open-client) | Open a client profile by name. |
| [`service-request`](#service-requests), [`with-request-authorization`](#service-requests) | Send a service request with authorization and retry handling. |
| [`with-client`](#with-client) | Run a thunk in an actor using an already open client. |

## Reference

### Types and templates

#### Client

```scheme def
(interface (Client Closer)
  (name)
  => :string
  (identity)
  => :string
  (directory)
  => :string
  (host)
  => Host
  (call-with-authorization (operation : :procedure))
  => :t
  (connect! (peer : :string))
  => Closer)
```

Implements `Closer` separately, so it can be downcast to that interface.

- `name()` returns the configured semantic name; `identity()` returns its DID.
- `directory()` returns the absolute profile directory.
- `host()` borrows the live Host, including its resolver and network facades.
- `call-with-authorization(operation)` runs one retryable operation against the Client capability context using `with-agent-authorization`.
- `connect!(peer)` ensures a connection to a DID and returns an independently
  owned `Closer` keepalive. Close it when no longer needed. Service calls can
  establish connections implicitly; an explicit keepalive is optional.
- `close()` closes the Host before its keystore and releases profile ownership.
  Close is idempotent. A failed Host shutdown retains the storage and lock so
  close can be retried. Name, identity and directory remain readable afterward.

### Implemented interfaces

The local implementation of `Client` implements [`Closer`](../io.md#closer).
Close the client when its session ends.

### Procedures

#### call-with-client

```scheme def
(def (call-with-client (name       :~ client-name? :- :string)
                       (passphrase : :u8vector)
                       (proc       : :procedure)
                       root: (root :? :string := #f)
                       agent: (agent :? AuthAgent := (current-ensemble-auth-agent)))
  => :t)
```

Opens the named profile with `open-client` and calls `(proc client)` in a
fresh registered actor. It joins the actor and closes the client when the
callback returns or raises. A later call can reopen the same profile. Complete
service calls and join workers that borrow the client within the callback.

#### current-ensemble-client

```scheme def
(def current-ensemble-client
  (make-parameter #f
    (lambda ((client :? Client)) client)))
```

A parameter containing the Client within `call-with-client` or `with-client`,
otherwise `#f`.

#### new-client

```scheme def
(def (new-client (directory  : :string)
                 (passphrase : :u8vector)
                 profile: (profile :? ClientConfig := #f))
  => Client)
```

Opens existing configuration, encrypted keys, capability DB and address book.
Passphrase bytes are borrowed and are not retained or modified. The configured
identity must exist in the keystore. Missing databases are rejected rather than
recreated. One live Client may own a profile at a time; `client.lock` enforces
this lifetime restriction. Failed startup releases acquired resources.

#### new-ephemeral-client

```scheme def
(def (new-ephemeral-client (directory : :string))
  => Client)
```

Creates a fresh session DID and an in-memory capability context with the profile
DID as a trust root. The Host uses the profile's address book and configured
resolver upstreams. Several sessions can share a profile. Each caller owns its
Client and closes it after use. Closing discards the session key and grants.
Pass a profile agent to `with-client` to acquire authority during a service call.

#### open-client

```scheme def
(def (open-client (name       :~ client-name? :- :string)
                  (passphrase : :u8vector)
                  root: (root :? :string := #f))
  => Client)
```

Opens the existing home returned by `client-directory`. An explicit `root:`
selects `root/ensemble/name`. No identity or
storage is created. For an explicit profile directory, use `new-client`.

#### Service requests

```scheme def
(def (service-request (dest     :  Peer)
                      (message  :  :t)
                      (protocol :  :string)
                      timeout: (timeo : :real := default-reply-timeout)
                      expire: (expire :? :integer := #f))
  => :t)
```

Service facades use `(service-request peer message protocol timeout: seconds expire: deadline)`
inside `defcall-actor`. It returns the reply message. A raw `->>` or `->>>`
returns the ordinary actor reply even inside `with-client`.

A custom facade can use `(with-request-authorization (peer protocol) attempt)`.
The attempt must send one request and return its correlated reply envelope.
Each retry evaluates that attempt again. Keep any subsequent stream setup,
application work, or additional requests outside its body.

#### with-client

```scheme def
(def (with-client (client : Client)
                  (thunk  : :procedure)
                  agent: (agent :? AuthAgent := (current-ensemble-auth-agent)))
  => :t)
```

Runs `(thunk)` in a fresh registered actor with `current-ensemble-client`, `current-host`
and `current-actor-host` installed. It joins the actor and propagates its result
or error. The caller owns the open client and can use it for several calls
before closing it. Nested calls get independent actor identities. Both entry
points bind the selected agent for the callback. Omitting `agent:` inherits
the surrounding binding.
