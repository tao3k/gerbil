# Local capability administration facade

`:std/ensemble/server/capabilities` constructs the borrowed local implementation of
[Cap](../svc/sys/cap.md#cap) used by `Server.capabilities()` and the Cap service.

## Exports

| Export | Reference |
| --- | --- |
| `new-cap-facade` | [Construction](#new-cap-facade) |

## Reference

### new-cap-facade

```scheme
(new-cap-facade backend issuer) => Cap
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
