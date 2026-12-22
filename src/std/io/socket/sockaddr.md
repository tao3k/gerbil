# Socket address conversion

Convert between Gerbil address objects and the native representations
expected by socket operations. The address family determines the layout.

Choose the address family before translating the endpoint. A local socket
names a path, while an Internet socket needs both a network address and a
port.

```scheme
(import :std/io/socket/sockaddr)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`address->sockaddr`](#address-sockaddr) | Encode a Gerbil endpoint address in the native socket address representation. |
| [`address->socket-domain`](#address-socket-domain) | Select the socket address family appropriate for the endpoint. |
| [`sockaddr->address`](#sockaddr-address) | Decode a native socket address as a Gerbil endpoint. |

See also [Socket I/O](../socket.md).

## Reference

### Procedures

#### address->sockaddr

```scheme def
(def (address->sockaddr (addr  : EndpointAddress))
  => sockaddr)
```

Encode a Gerbil endpoint address in the native socket address representation.

#### address->socket-domain

```scheme def
(def (address->socket-domain (addr : Address)))
```

Select the socket address family appropriate for the endpoint.

#### sockaddr->address

```scheme def
(def (sockaddr->address (sa : sockaddr))
  => Address)
```

Decode a native socket address as a Gerbil endpoint.
