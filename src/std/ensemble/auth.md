# Ensemble authorization

## Overview

An authorization agent supplies credentials for outgoing operations.
When an operation needs a grant, `with-agent-authorization` asks the
current agent for it and retries the operation.

Place the authorization scope around the operation that may need another
grant. Keep unrelated work outside it so that retrying a request does not also
repeat an earlier side effect.

```scheme
(import :std/ensemble/auth)
```

### Nested requests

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

## Exports

| Binding | Purpose |
| --- | --- |
| [`AuthAgent`](#authagent) | Acquire delegations for the current identity. |
| [`AuthorizationError`](#authorizationerror) | Describe an authorization failure. |
| [`AuthorizationRequired`](#authorizationrequired) | Report missing credentials. |
| [`with-agent-authorization`](#with-agent-authorization) | Retry an operation after authorization. |
| [`current-ensemble-auth-agent`](#current-ensemble-auth-agent) | Choose an authorization agent. |
| [`current-ensemble-auth-context`](#current-ensemble-auth-context) | Describe the calling operation. |
| [`request-authorization!`](#request-authorization) | Request a covering grant. |

## Reference

### Types and templates

#### AuthAgent

```scheme def
(interface AuthAgent
  (authorize (identity : :string) (request : AuthorizationRequired))
  => List)
```

Return a list of signed DELEGATE tokens usable by the local identity. The request is an `AuthorizationRequired`. An approved ancestor scope can cover multiple protocols. An empty list declines acquisition.

#### AuthorizationError

```scheme def
(deferror-class AuthorizationError
  ((target   :? :string := #f)
   (protocol :? :string := #f)
   (expire   :? :integer := #f)))
```

Base exception with `target` (peer DID), `protocol`, and `expire` (minimum Unix expiry in seconds). A field can be false when the failure occurs before that information exists, such as an invalid peer certificate.

#### AuthorizationRequired

```scheme def
(deferror-class (AuthorizationRequired AuthorizationError) () #f
  (lambda (self message (target : :string) (protocol : :string) (expire : :integer)) ...))
```

A refusal before dispatch with all three fields available. Supplying credentials can repair the operation.

### Macros

#### with-agent-authorization

```scheme def
(with-agent-authorization (context identity) body rest ...)
```

Run one operation with its existing credentials. On a new `AuthorizationRequired`, log at DEBUG, consult the agent and retry after acquiring a covering grant. A repeated requirement or terminal error escapes to the caller.

### Procedures

#### current-ensemble-auth-agent

```scheme def
(def current-ensemble-auth-agent
  (make-parameter #f (lambda ((agent :? AuthAgent)) agent)))
```

A dynamically scoped `AuthAgent`, initially `#f`.

#### current-ensemble-auth-context

```scheme def
(def current-ensemble-auth-context (make-parameter #f))
```

An optional caller-supplied object describing the operation, initially `#f`. Bind it once around the outer metashell command.

#### request-authorization!

```scheme def
(def (request-authorization! (ctx : CapabilityContext) (identity : :string)
                             (request : AuthorizationRequired))
  => :boolean)
```

Ask the current agent and add the returned delegations to the UCAN context as output anchors. Returns true if at least one covers the required expiry.
