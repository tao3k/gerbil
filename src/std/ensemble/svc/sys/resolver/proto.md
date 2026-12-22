# Resolver administration messages

`:std/ensemble/svc/sys/resolver/proto` defines typed requests for `/sys/resolver/v0`.
These records are internal to the service and client; the facade exports Resolver.

A lookup asks for a current answer. An administrative request can change the
registrations or upstreams used for future answers. The request type
identifies which operation the caller intends.

```scheme
(import :std/ensemble/svc/sys/resolver/proto)
```

Every request expects a reply. Successful operations return !OK; failures return
!Error. Each record has `defobject-untaint` for slot contracts. Host and resolver
components retain authentication and semantic validation. Standard actor control
messages provide status, ping, and shutdown.

## Exports

| Binding | Purpose |
| --- | --- |
| [`!AddHost`](#addhost) | Replace a host's static registration. |
| [`!AddUpstream`](#addupstream) | Request admission of an upstream resolver. |
| [`!LookupAddresses`](#lookupaddresses) | Request addresses for a host DID. |
| [`!LookupHosts`](#lookuphosts) | Request hosts matching an alias. |
| [`!RemoveUpstream`](#removeupstream) | Request removal of an upstream resolver. |
| [`!Upstreams`](#upstreams) | Request the configured upstream resolvers. |

## Reference

### Types and templates

#### !AddHost

```scheme def
(defclass !AddHost
  ((host      :  :string)
   (addresses :  (List Address))
   (aliases   :  (List :string)))
  final: #t)
```

`host`: DID string; `addresses`: list of Address values; `aliases`: list of strings.
Replaces a complete static entry and replies with void. Empty addresses clear it.

#### !AddUpstream

```scheme def
(defclass !AddUpstream
  ((upstream : Handle))
  final: #t)
```

`upstream`: Handle with an existing static bootstrap route. Returns a change boolean.

#### !LookupAddresses

```scheme def
(defclass !LookupAddresses
  ((host : :string))
  final: #t)
```

`host`: DID string. Success returns a list of address values.

#### !LookupHosts

```scheme def
(defclass !LookupHosts
  ((alias :  :string)
   (limit :? :fixnum := #f))
  final: #t)
```

`alias`: string; `limit`: nullable fixnum. Success returns distinct DID strings.

#### !RemoveUpstream

```scheme def
(defclass !RemoveUpstream
  ((upstream : Handle))
  final: #t)
```

`upstream`: Handle. Returns a change boolean without deleting its static route.

#### !Upstreams

```scheme def
(defclass !Upstreams () final: #t)
```

No fields. Returns the current upstream Handles.
