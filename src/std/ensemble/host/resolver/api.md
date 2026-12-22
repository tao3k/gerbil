# Resolver API

## Overview

`:std/ensemble/host/resolver/api` collects the public resolver interface, protocol API,
configuration normalization and actor constructor. Applications normally import
[`:std/ensemble/host/resolver`](../resolver.md). This module requires SQLite support.

Start with the resolver supplied by the Host for ordinary lookups. The
lower-level constructor and configuration operations are useful when
assembling or testing the resolver actor itself.

```scheme
(import :std/ensemble/host/resolver/api)
```

### Boundaries

All interface and protocol exports are retained, including generated interface dispatch
and class bindings. Implementation actor state, topology helpers, bootstrap admission
internals, test fixtures and `resolver-test-snapshot` are not exported. Address-book and
actor infrastructure remain separate imports.

## Exports

| Binding | Purpose |
| --- | --- |
| [`ResolutionResult`](interface.md#resolutionresult) | Carry the status and registrations returned by a lookup. |
| [`Resolver`](interface.md#resolver) | Resolve names and addresses and manage registrations and upstreams. |
| [`ResolverConfig`](interface.md#resolverconfig) | Configure request limits, timeouts and registration policy. |
| [`ResolverError`](interface.md#resolvererror), [`ResolverError?`](interface.md#resolvererror), [`ResolverError-code`](interface.md#resolvererror), [`raise-resolver-error`](interface.md#resolvererror) | Raise, recognize or inspect a resolver error. |
| [`actor:/ensemble/resolver`](interface.md#resolver-actor-name) | Name the resolver actor. |
| [`resolver-error-denied`](interface.md#error-codes), [`resolver-error-invalid-request`](interface.md#error-codes), [`resolver-error-busy`](interface.md#error-codes), [`resolver-error-conflict`](interface.md#error-codes), [`resolver-error-storage`](interface.md#error-codes), [`resolver-error-closed`](interface.md#error-codes), [`resolver-error-timeout`](interface.md#error-codes), [`resolver-error-capacity`](interface.md#error-codes), [`resolver-error-unadvertisable`](interface.md#error-codes) | Classify resolver failures on the wire. |
| [`resolver-registration-accepted`](interface.md#registration-statuses), [`resolver-registration-stale`](interface.md#registration-statuses) | Distinguish accepted registrations from stale ones. |
| [`resolver-result-found`](interface.md#resolution-statuses), [`resolver-result-not-found`](interface.md#resolution-statuses), [`resolver-result-exhausted`](interface.md#resolution-statuses) | Distinguish a match, a miss and an exhausted search. |
| [`WireHostRegistration`](proto.md#wirehostregistration) | Represent a finite host registration for transmission. |
| [`!AddUpstream`](proto.md#control-messages), [`!RemoveUpstream`](proto.md#control-messages), [`!ListUpstreams`](proto.md#control-messages), [`!UpstreamResult`](proto.md#control-messages) | Change upstream membership or return its current state. |
| [`!ResolverMessage`](proto.md#message-hierarchy), [`!ResolverPublicMessage`](proto.md#message-hierarchy), [`!ResolverRegistrationMessage`](proto.md#message-hierarchy), [`!ResolverControlMessage`](proto.md#message-hierarchy) | Define the message families accepted by each resolver protocol. |
| [`!RegisterHost`](proto.md#registration-messages), [`!RegisterResult`](proto.md#registration-messages) | Submit a registration and report its status. |
| [`!ResolveHost`](proto.md#resolution-messages), [`!ResolveName`](proto.md#resolution-messages), [`!ResolveResult`](proto.md#resolution-messages) | Request a host or alias lookup and return matching registrations. |
| [`!ResolverError`](proto.md#resolver-errors) | Represent a resolver failure on the wire. |
| [`proto:/ensemble/resolver`](proto.md#protocols), [`proto:/ensemble/resolver/register`](proto.md#protocols), [`proto:/ensemble/resolver/control`](proto.md#protocols) | Identify lookup, registration and control protocols. |
| [`host-registration->wire`](proto.md#registration-conversion), [`normalized-host-registration->wire`](proto.md#registration-conversion), [`wire->host-registration`](proto.md#registration-conversion) | Encode and decode validated host registrations. |
| [`validate-register-result`](proto.md#validate-register-result) | Check a registration receipt. |
| [`validate-resolve-result`](proto.md#validate-resolve-result) | Validate a lookup reply. |
| [`validate-resolver-envelope`](proto.md#validate-resolver-envelope) | Check that a message belongs to its envelope's protocol. |
| [`validate-resolver-error`](proto.md#validate-resolver-error) | Validate an error reply. |
| [`validate-resolver-request`](proto.md#validate-resolver-request) | Check an incoming request against resolver limits. |
| [`validate-upstream-result`](proto.md#validate-upstream-result) | Validate the result of an upstream operation. |
| [`new-resolver`](resolver.md#new-resolver) | Start the resolver actor. |
| [`normalize-resolver-config`](util.md#normalize-resolver-config) | Validate the resolver configuration and resolve defaults. |

This module defines no new procedures or types. Its exports refer to the definitions
linked above. See the [resolver guide](../resolver.md) for lifecycle, lookup semantics,
bootstrap requirements and the Host security boundary.
