# Local capability administration facade

`:std/ensemble/server/capabilities` constructs the borrowed local implementation of
[Cap](../svc/sys/cap.md#cap) used by `Server.capabilities()` and the Cap service.

A local service and a remote administrator can both address the same running
capability context. The Server owns that context and gives each caller a view
of its operations.

```scheme
(import :std/ensemble/server/capabilities)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`new-cap-facade`](#new-cap-facade) | Restrict capability operations to the Server's identity. |

## Reference

### Implemented interfaces

The server exposes its capability operations through `Cap`.

### Procedures

#### new-cap-facade

```scheme def
(def (new-cap-facade (backend : CapabilityContext)
                     (issuer  : :string))
  => Cap)
```

`backend` is the live owning UCAN `CapabilityContext`; `issuer` is the canonical
Server identity, already validated against its keystore. The Host retains context
ownership. The facade does not implement `Closer`, expose the backend, return
private keys, or maintain additional caches.

Operations delegate to the context. Mutators explicitly return void rather than
letting unspecified backend results (including internal caches) escape locally or
into remote replies. Root mutations normalize unsigned DID inputs;
signed token graphs remain unchanged. Grant and delegation normalize the audience,
use the existing UCAN extensions with the fixed issuer, and save the issued token
before returning. Verification translates the context's result into readable
`CapVerification`; underlying operational failures propagate unchanged.

Lists borrow immutable backend entries and omit expired tokens according to the
context's normal listing rules. The facade remains valid through service shutdown;
using it after Host shutdown fails through the backend's ordinary closed checks.
