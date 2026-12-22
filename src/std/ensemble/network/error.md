# Network Errors

## Overview

Import `:std/ensemble/network/error` for Network error types and internal
classification helpers. The public `:std/ensemble/network` facade exports the
exception classes, predicates and reason/code/cause accessors, not the implementation helpers.

Distinguish a failure to establish a connection from a refusal to admit a
stream on an established connection. A caller can use the error type to report
which operation failed.

```scheme
(import :std/ensemble/network/error)
```

### Failure Contracts

Capacity checks raise `ResourceLimitExceeded` for aggregate and pending
connections, election history, local stream admission and registry slots, control
queues, protected renewal capacity, and exhausted stream/renewal ID namespaces.
Existing local translations of peer `reason-limit` OPEN rejection, RESET, renewal
RESULT/ABORT, and incoming handshake rejection use the same type. The reason codes
and peer protocol are unchanged.

Nonthrowing reservations still return `#f`; incoming admission can still reject on
the wire without raising. In particular, connector handshake rejection retains its
boolean contract and credential/address retry rules. The Network owner retains the
last handshake reason before cleanup so public `connect!` does not erase the cause
when the connector returns false. Exhaustion before any candidate uses the
no-credentials reason. Local callback exceptions, including raised `#f`, propagate
unchanged; only a callback's explicit false admission result becomes `AdmissionRefused`.

Protocol rejection codes come from the [wire protocol](wire.md).

| Reason | Code | Exception |
| --- | --- | --- |
| `reason-refused` | 2 | `AdmissionRefused` |
| `reason-auth-failed` | 3 | `AuthorizationFailure` |
| `reason-lifetime` | 4 | `AuthorizationFailure` |
| `reason-no-credentials` | 12 | `AuthorizationFailure` |
| `reason-headroom` | 13 | `AuthorizationFailure` |
| `reason-limit` | 5 | `ResourceLimitExceeded` |
| `reason-timeout` | 6 | `Timeout` (an `Error`, not an `IOError`) |
| `reason-closed`, `reason-cancelled`, `reason-duplicate` | 1, 7, 8 | `Closed` |
| Version, protocol, internal or unclassified rejection | Other | `IOError` |

This mapping covers OPEN rejection, RESET, renewal RESULT/ABORT and public handshake
rejections. Local missing credentials, failed Unix identity proof and insufficient
credential lifetime use authorization failures too. `TLSPeerIdentityError` retains
its more specific identity while becoming an `AuthorizationFailure` subclass;
its connector per-address fallback behavior is unchanged. Malformed wire input and
invalid caller arguments are not automatically relabeled as authorization failures.
Operations on already closed or expired live objects retain their lifecycle `Closed`
contract rather than pretending that a fresh admission decision was made.

These types provide evidence for caller retry policy, not a universal retry flag.
For example, missing credentials may become available after an explicit refresh,
whereas retrying an unchanged invalid proof is usually pointless. A peer's reported
reason is a claim from that peer, not independent proof of its internal state.

A resource limit does not imply that the object has closed. Ordinary local admission
failure preserves existing work. Mandatory control overflow still closes the
scheduler/connection with its original socket-first cleanup and retained ownership;
its stored failure is now `ResourceLimitExceeded`. Arbitrary failures, including
raised `#f`, retain their existing propagation and cleanup contracts.

`AuthorizationFailure` also derives from the common Ensemble
`AuthorizationError`. On an authenticated peer's refusal of an outgoing
credential offer during connection or stream admission, the exception also
satisfies `AuthorizationRequired?` and carries the target DID, protocol and
minimum expiry. Certificate failures, local verification failures, resets and
renewal failures stay outside that retry path. [Ensemble authorization](../auth.md)

### Establishment Provenance

Use the error code and cause to distinguish failures during
`Network.connect!` and `Connection.open-stream!`.

| Code | Origin | Cause |
| --- | --- | --- |
| `connect` | Final `SocketConnectError` from connector transport setup. | Original exception, including positive errno. |
| `resolve` | Final `ResolverError` from connector transport setup. | Original resolver exception. |
| `tls` | Final `SSLHandshakeError` from connector transport setup. | Original negotiation exception. |
| `timeout` | Local connection/opening deadline, timed-out connector setup or handshake read/write. | Original `Timeout` for caught IO failures; `#f` for an explicit local deadline check. |

Codes describe origin, **not automatic retry permission**. In particular, a connect
error can indicate resource exhaustion, invalid arguments or path permissions.
Callers must apply their bounded retry policy to the code and original errno/type.
Resolver/negotiation failure is not proof of transience. TLS identity failures remain
`AuthorizationFailure` subclasses, not `EstablishmentError`.

The connector makes the same address/credential fallback decisions as before,
using original exceptions. Its `failed!` monitor sees the original setup exception;
only the final outward transport failure is wrapped. An attachment/other callback
raising a transport-error type is not classified. Context/callback exceptions,
unknown exceptions, arbitrary `IOError`, unrelated `Closed` and raised `#f` still
propagate unchanged. Cleanup can still supersede a failure under the existing
ownership contract; it does not acquire setup provenance merely because it raised
`Timeout`.

Opening selection, ACK dispatch and service cancellation distinguish a locally
elapsed opening deadline from authorization expiration or retired IO. The latter
retain their existing unclassified `Timeout`/`Closed` outcomes. Peer-reported
`reason-timeout` remains an ordinary `Timeout`: the wire carries no proof of the
peer's internal failure origin. Renewal and established-stream IO are unchanged.

The outward object for a classified transport error is new. Its cause is the exact
original object, not reconstructed text. Existing callers matching raw
`SocketConnectError`, `ResolverError` or `SSLHandshakeError` from connect/setup must
inspect `EstablishmentError-cause` instead. `Timeout?` continues matching setup
timeouts. Generic `IOError?` also matches the new timeout subtype; this does not
change the unrelated standard `Timeout` hierarchy or wire-rejection mapping.

## Exports

| Export | Description |
| --- | --- |
| [`AdmissionRefused`, `AdmissionRefused?`, `AdmissionRefused-reason`](#admissionrefused) | Explicit policy refusal, distinct from failed authorization. |
| [`AuthorizationFailure`, `AuthorizationFailure?`, `AuthorizationFailure-reason`](#authorizationfailure) | Credential or identity authorization failure with an optional reason code. |
| [`EstablishmentError`, `EstablishmentError?`, `EstablishmentError-code`, `EstablishmentError-cause`](#establishmenterror) | Source-classified setup failure with the original cause. |
| [`EstablishmentTimeout`, `EstablishmentTimeout?`](#establishmenttimeout) | Setup deadline failure, also a `Timeout` and `EstablishmentError`. |
| [`ResourceLimitExceeded`, `ResourceLimitExceeded?`](#resourcelimitexceeded) | Typed `IOError` subclass for exhausted network resources. |
| [`raise-establishment-error`](#raise-establishment-error) | Contextual setup-error raiser. |
| [`raise-establishment-timeout`](#raise-establishment-timeout) | Contextual setup-timeout raiser. |
| [`raise-resource-limit-exceeded`](#raise-resource-limit-exceeded) | Contextual raising macro for implementation modules. |
| [`network-rejection-error`](#network-rejection-error) | Convert an explicit protocol rejection into an exception value. |
| [`peer-authorization-error`](#peer-authorization-error) | Convert a peer's rejection of an offered credential into an exception value. |

## Reference

### Types and templates

#### AdmissionRefused

```scheme def
(deferror-class (AdmissionRefused IOError)
  ((reason :? :fixnum := #f))
  #f
  (lambda (self message
                reason: (reason :? :fixnum := #f)
                where: (where #f)
                irritants: (irritants [])) ...))
```

`(AdmissionRefused message reason: code where: context irritants: details)`

An `IOError` subclass recognized by `AdmissionRefused?`, distinct from authorization
and capacity failures. `AdmissionRefused-reason` returns a fixnum or `#f`, defaulting
to `#f` for manually constructed errors. Network's explicit local false-admission
results and peer refusals carry `reason-refused` (2). An application callback that
raises its own exception is not converted into this type.

#### AuthorizationFailure

```scheme def
(deferror-class (AuthorizationFailure AuthorizationError IOError)
  ((reason :? :fixnum := #f)))
```

`(AuthorizationFailure message reason: code where: context irritants: details)`

An `IOError` subclass recognized by `AuthorizationFailure?`, but not by `Closed?`,
`AdmissionRefused?` or `ResourceLimitExceeded?`. `AuthorizationFailure-reason` returns
the retained reason as a fixnum, or `#f` when no wire reason applies (for example,
TLS identity verification). The reason defaults to `#f`. Standard Error accessors
retain the diagnostic message, context and irritants.

#### EstablishmentError

```scheme def
(deferror-class (EstablishmentError IOError)
  ((code : :symbol)
   (cause : :t))
  #f
  (lambda (self message . args) ...))
```

`(EstablishmentError message where: context irritants: details)` constructs an
`IOError` with symbol `code` and arbitrary `cause` slots. The message is required.
When nonempty, `details` begins with the contextual symbol, followed by named
`code:` and `cause:` entries. The constructor uses `pgetq` on the remaining
irritants; it neither parses exception messages nor searches a global error
registry. Omitting `irritants:` or supplying `irritants: []` is valid. Missing code
defaults to the symbol `unknown`, preserving the symbol slot contract; missing
cause defaults to `#f`. These defaults do not imply transience.
The public accessors are `EstablishmentError-code` and `EstablishmentError-cause`.

#### EstablishmentTimeout

```scheme def
(deferror-class (EstablishmentTimeout EstablishmentError Timeout) ()
  #f
  (lambda (self message . args) ...))
```

`(EstablishmentTimeout message where: context irritants: details)` uses the same
message-first, contextual-irritant convention. It inherits both `EstablishmentError`
and `Timeout`, fixes its code to `timeout`, and extracts optional `cause:` with
`pgetq`. Omitting `irritants:` or supplying `irritants: []` is valid and retains
code `timeout` with cause `#f`. Direct constructions used for stored opening
failures include the context symbol just like constructions through a raiser.
A false cause is not an indication that the operation succeeded.

#### ResourceLimitExceeded

```scheme def
(deferror-class (ResourceLimitExceeded IOError) ())
```

`(ResourceLimitExceeded message where: context irritants: details)` constructs a
transparent subclass of `IOError` using the standard `Error` constructor. It is
recognized by `ResourceLimitExceeded?`, `IOError?` and `Error?`, but not `Closed?`.
The standard message, context and irritant accessors apply. Existing `IOError?`
handlers continue to catch resource failures.

### Macros

#### raise-establishment-error

```scheme def
(raise-establishment-error where code cause)
```

`(raise-establishment-error where code cause)` is defined with `defraise/context`.
It supplies the bounded message `Network establishment failed`, source context,
the contextual symbol, and named code/cause irritants. It does not decide retry
policy. Exported by the error module, not the public facade.

#### raise-establishment-timeout

```scheme def
(raise-establishment-timeout where cause)
```

`(raise-establishment-timeout where cause)` is defined with `defraise/context`.
It supplies `Network establishment timed out`, source context and named cause
irritants. Use it only at an actual setup deadline or setup-IO timeout boundary,
not in a catch around arbitrary context/callback work. Exported by the error
module, not the public facade.

#### raise-resource-limit-exceeded

```scheme def
(raise-resource-limit-exceeded where message irritants ...)
```

`(raise-resource-limit-exceeded where message irritant ...)` raises the exception
with source context and the symbolic `where` followed by diagnostic irritants.
The `where` argument is required, just as with `raise-io-error`. This helper is
exported only by the internal error module, not the public network facade.

### Procedures

#### network-rejection-error

```scheme def
(def (network-rejection-error (where     : :t)
                              (message   : :string)
                              (reason    : :fixnum)
                              (irritants : List := []))
  => Error)
```

Internal typed procedure accepting a context value, string message, fixnum wire
reason and optional irritant list. Constructs, but does not raise, the exception
selected by the table above. All resulting exceptions retain `reason:` and the
numeric reason at the front of `Error-irritants`, followed by supplied irritants.
Authorization/refusal errors also expose the dedicated reason accessor. Unknown
reasons remain generic `IOError`. Never use this helper to replace a caught
application exception; it is only for explicit rejection/status paths.

#### peer-authorization-error

```scheme def
(def (peer-authorization-error (where    : :t)
                               (message  : :string)
                               (reason   : :fixnum)
                               (target   : :string)
                               (protocol : :string)
                               (expire   : :integer))
  => Error)
```

Constructs, but does not raise, the exception for a peer's rejection of a
credential this side offered for `target` (a DID) and `protocol`. `expire` is
the minimum credential expiry the caller needs.

For `reason-auth-failed` (3) and `reason-lifetime` (4) the result is an
internal subclass of both
[`AuthorizationRequired`](../auth.md#authorizationrequired) and
[`AuthorizationFailure`](#authorizationfailure). It carries `reason`,
`target`, `protocol` and `expire` in its slots, and its irritants are
`(reason: reason target)`. An authorization agent can use it to request a
new grant. Any other reason gives the same result as
`(network-rejection-error where message reason [target])`, which does not
satisfy `AuthorizationRequired?`.

```scheme
> (import :std/ensemble/network/error :std/ensemble/network/wire
          :std/ensemble/auth :std/error)
> (def e (peer-authorization-error 'open "refused" reason-auth-failed
                                   "did:key:z6Mk" "/x/1" 1700000000))
> [(AuthorizationRequired? e) (AuthorizationFailure-reason e)
   (AuthorizationError-protocol e) (Error-irritants e)]
(#t 3 "/x/1" (reason: 3 "did:key:z6Mk"))
> (AuthorizationRequired?
   (peer-authorization-error 'open "refused" reason-limit "did:key:z6Mk" "/x/1" 0))
#f
```
