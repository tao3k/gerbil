# Resolving addresses

Resolution connects a host name or a service name to concrete endpoints.
Choose a resolver appropriate to the kind of address the next operation
accepts.

A hostname can designate several endpoints. Keep the name when recording a
configuration choice and the selected numeric address when recording which
machine a connection actually reached.

```scheme
(import :std/net/address/resolver)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`EndpointAddressResolver`](#endpointaddressresolver) | Resolves an address to a concrete endpoint suitable for a socket operation. |
| [`HostAddressResolver`](#hostaddressresolver) | Resolves an address to a host string. |
| [`ResolverError`](#resolvererror) | Report a lookup failure. |
| [`raise-resolver-error`](#raise-resolver-error) | Signal a resolution failure with the operation and details of the address lookup. |
| [`lookup-host`](#lookup-host) | Look up the host's network addresses and report lookup failures as resolver errors. |
| [`resolve->endpoint`](#resolve-endpoint) | Obtain a concrete endpoint. |
| [`resolve->host`](#resolve-host) | Extract the host string. |
| [`u8vector->ip-address`](#u8vector-ip-address) | Select IPv4 or IPv6 from the length of the address bytes and construct the corresponding address. |

See also [Network addresses](../address.md).

## Reference

### Types and templates

#### EndpointAddressResolver

```scheme def
(interface EndpointAddressResolver
  (resolve) =>  EndpointAddress)
```

Resolves an address to a concrete endpoint suitable for a socket operation.

#### HostAddressResolver

```scheme def
(interface HostAddressResolver
  (resolve) =>  :string)
```

Resolves an address to a host string.

#### ResolverError

```scheme def
(deferror-class (ResolverError IOError) ())
```

See [`ResolverError`](../address.md#resolvererror) in the Network addresses reference.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `DNSAddress` | [`EndpointAddressResolver`](#endpointaddressresolver), [`HostAddressResolver`](#hostaddressresolver) |
| `InetAddress` | [`EndpointAddressResolver`](#endpointaddressresolver), [`HostAddressResolver`](#hostaddressresolver) |
| `UnixAddress` | [`EndpointAddressResolver`](#endpointaddressresolver) |

### Macros

#### raise-resolver-error

```scheme def
(raise-resolver-error where message irritants ...)
```

Signal a resolution failure with the operation and details of the address lookup.

### Procedures

#### lookup-host

```scheme def
(lookup-host host)
```

Look up the host's network addresses and report lookup failures as resolver
errors.

#### resolve->endpoint

```scheme def
(resolve->endpoint addr)
```

See [`resolve->endpoint`](../address.md#resolve-endpoint) in the Network addresses reference.

#### resolve->host

```scheme def
(resolve->host addr)
```

See [`resolve->host`](../address.md#resolve-host) in the Network addresses reference.

#### u8vector->ip-address

```scheme def
(def (u8vector->ip-address (ip : :u8vector))
  => IPAddress)
```

Select IPv4 or IPv6 from the length of the address bytes and construct the
corresponding address.
