# Resolver administration messages

`:std/ensemble/svc/sys/resolver/proto` defines typed requests for `/sys/resolver/v0`.
These records are internal to the service and client; the facade exports Resolver.

## Exports

| Record and generated bindings | Reference |
| --- | --- |
| `!LookupAddresses` | [Address lookup](#lookupaddresses) |
| `!LookupHosts` | [Alias lookup](#lookuphosts) |
| `!AddHost` | [Static replacement](#addhost) |
| `!AddUpstream` | [Upstream admission](#addupstream) |
| `!RemoveUpstream` | [Upstream removal](#removeupstream) |
| `!Upstreams` | [Upstream snapshot](#upstreams) |

Every request expects a reply. Successful operations return !OK; failures return
!Error. Each record has `defobject-untaint` for slot contracts. Host and resolver
components retain authentication and semantic validation. Standard actor control
messages provide status, ping, and shutdown.

## Reference

### !LookupAddresses

`host`: DID string. Success returns a list of address values.

### !LookupHosts

`alias`: string; `limit`: nullable fixnum. Success returns distinct DID strings.

### !AddHost

`host`: DID string; `addresses`: list of Address values; `aliases`: list of strings.
Replaces a complete static entry and replies with void. Empty addresses clear it.

### !AddUpstream

`upstream`: Handle with an existing static bootstrap route. Returns a change boolean.

### !RemoveUpstream

`upstream`: Handle. Returns a change boolean without deleting its static route.

### !Upstreams

No fields. Returns the current upstream Handles.
