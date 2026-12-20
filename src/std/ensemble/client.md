# Ensemble Client

`(import :std/ensemble/client)` opens a named persistent client profile as an
outbound-only Host. Its identity, credentials and static routes survive sessions.
It starts no service tree, listener or publisher. Resolver discovery remains
available through the Host.

## Exports

| Export | Reference |
| --- | --- |
| `Client` | [Client](#client) |
| `current-ensemble-client` | [Ambient client](#current-ensemble-client) |
| `service-request`, `with-request-authorization` | [Service requests](#service-requests) |
| `current-ensemble-auth-agent` | [On-demand actor authority](#on-demand-actor-authority) |
| `new-client` | [Open](#new-client) |
| `new-ephemeral-client` | [Start a session](#new-ephemeral-client) |
| `open-client` | [Open by name](#open-client) |
| `call-with-client` | [Open a profile for a callback](#call-with-client) |
| `with-client` | [Use an open client](#with-client) |
| Configuration exports | [Client configuration](client/config.md) |

## Provisioning and use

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

## Reference

### Client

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

### current-ensemble-client

A parameter containing the Client within `call-with-client` or `with-client`,
otherwise `#f`.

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

### Service requests

Service facades use `(service-request peer message protocol timeout: seconds expire: deadline)`
inside `defcall-actor`. It returns the reply message. A raw `->>` or `->>>`
returns the ordinary actor reply even inside `with-client`.

A custom facade can use `(with-request-authorization (peer protocol) attempt)`.
The attempt must send one request and return its correlated reply envelope.
Each retry evaluates that attempt again. Keep any subsequent stream setup,
application work, or additional requests outside its body.

### open-client

`(open-client name passphrase root: #f) => Client`

Opens the existing home returned by `client-directory`. An explicit `root:`
selects `root/ensemble/name`. No identity or
storage is created. For an explicit profile directory, use `new-client`.

### new-client

`(new-client directory passphrase) => Client`

Opens existing configuration, encrypted keys, capability DB and address book.
Passphrase bytes are borrowed and are not retained or modified. The configured
identity must exist in the keystore. Missing databases are rejected rather than
recreated. One live Client may own a profile at a time; `client.lock` enforces
this lifetime restriction. Failed startup releases acquired resources.

### call-with-client

`(call-with-client name passphrase proc root: #f agent: (current-ensemble-auth-agent)) => result`

Opens the named profile with `open-client` and calls `(proc client)` in a
fresh registered actor. It joins the actor and closes the client when the
callback returns or raises. A later call can reopen the same profile. Complete
service calls and join workers that borrow the client within the callback.

### with-client

`(with-client client thunk agent: (current-ensemble-auth-agent)) => result`

Runs `(thunk)` in a fresh registered actor with `current-ensemble-client`, `current-host`
and `current-actor-host` installed. It joins the actor and propagates its result
or error. The caller owns the open client and can use it for several calls
before closing it. Nested calls get independent actor identities. Both entry
points bind the selected agent for the callback. Omitting `agent:` inherits
the surrounding binding.

### new-ephemeral-client

`(new-ephemeral-client profile-directory) => Client`

Creates a fresh session DID and an in-memory capability context with the profile
DID as a trust root. The Host uses the profile's address book and configured
resolver upstreams. Several sessions can share a profile. Each caller owns its
Client and closes it after use. Closing discards the session key and grants.
Pass a profile agent to `with-client` to acquire authority during a service call.
