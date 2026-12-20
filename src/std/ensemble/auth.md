# Ensemble authorization

`(import :std/ensemble/auth)` provides the common error types and the interface between outgoing operations and an authorization agent.

| Binding | Contract |
| --- | --- |
| `AuthorizationError` | Base exception with `target` (peer DID), `protocol`, and `expire` (minimum Unix expiry in seconds). A field can be false when the failure occurs before that information exists, such as an invalid peer certificate. |
| `AuthorizationRequired` | A refusal before dispatch with all three fields available. Supplying credentials can repair the operation. |
| `current-ensemble-auth-agent` | A dynamically scoped `AuthAgent`, initially `#f`. |
| `current-ensemble-auth-context` | An optional caller-supplied object describing the operation, initially `#f`. Bind it once around the outer metashell command. |
| `AuthAgent.authorize(identity, request)` | Return a list of signed DELEGATE tokens usable by the local identity. The request is an `AuthorizationRequired`. An approved ancestor scope can cover multiple protocols. An empty list declines acquisition. |
| `(request-authorization! ctx identity request)` | Ask the current agent and add the returned delegations to the UCAN context as output anchors. Returns true if at least one covers the required expiry. |
| `(with-agent-authorization (ctx identity) body ...)` | Run one operation with its existing credentials. On a new `AuthorizationRequired`, log at DEBUG, consult the agent and retry after acquiring a covering grant. A repeated requirement or terminal error escapes to the caller. |

One cold service request can need three grants in sequence: connection, actor
stream, and service invocation. The outer authorization call tracks each
target DID and protocol it requests. Nested calls share that history. If
the agent itself needs another capability, the client obtains it and retries
the interrupted authorization before retrying the service request.

A second refusal for the same DID and protocol ends recovery, even if the
retry has a later deadline. A denial or a grant that cannot cover the request
also ends recovery. Terminal authorization failures after acquisition was
attempted are logged at WARN. Each independent call starts a fresh history.

Place the macro around an operation whose refusal guarantees that the peer has
yet to accept it. For example, opening a stream and writing application data
have different delivery guarantees. The Host handles connection establishment
and stream admission separately. An explicit stream ticket selects the
credential for that stream. Transport errors after admission and connection
renewals do not initiate an approval.

The profile agent presents the triggering peer, grant recipient, protocol and
required lifetime. An operator can grant a shorter lifetime for future use.
Each signed grant goes through the context's ordinary output-anchor validation.
The next invocation automatically considers matching anchors, including after a
named Client is reopened. Installing output anchors grants no inbound trust.

For example, a metashell command can bind its name and selected host around
its entire implementation. Nested connection and service calls inherit the
description, including on a retry.

```scheme
(parameterize ((current-ensemble-auth-context '(shell site)))
  (shell "site"))
```

An in-process agent sees the original object. The foreground profile agent
receives printable text over the local socket and labels it as caller-supplied
context. The description is independent of the signed grant.
