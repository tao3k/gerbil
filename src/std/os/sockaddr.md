# Native socket addresses

Native socket addresses have different layouts. IPv4 uses `sockaddr_in`, IPv6
uses `sockaddr_in6`, and a local socket uses `sockaddr_un`. The family tells
the caller which fields it can read.

For conversions between native records and Gerbil network addresses, see
[socket address conversion](../io/socket/sockaddr.md).

```scheme
(import :std/os/sockaddr)
```

## Exports

| Binding | Description |
| --- | --- |
| [`sockaddr`](#sockaddr) | Layout of the native `struct sockaddr` socket address. |
| [`sockaddr_in`](#sockaddr_in) | Layout of the native `struct sockaddr_in` socket address. |
| [`sockaddr_in6`](#sockaddr_in6) | Layout of the native `struct sockaddr_in6` socket address. |
| [`sockaddr_un`](#sockaddr_un) | Layout of the native `struct sockaddr_un` socket address. |

See also [Operating system interfaces](../os.md).

## Reference

### Types and templates

#### sockaddr

```scheme def
(def-C-union sockaddr
  sockaddr_in
  sockaddr_in6
  sockaddr_un)
```

Layout of the native `struct sockaddr` socket address.

#### sockaddr_in

```scheme def
(def-C-struct sockaddr_in)
```

Layout of the native `struct sockaddr_in` socket address.

#### sockaddr_in6

```scheme def
(def-C-struct sockaddr_in6)
```

Layout of the native `struct sockaddr_in6` socket address.

#### sockaddr_un

```scheme def
(def-C-struct sockaddr_un)
```

Layout of the native `struct sockaddr_un` socket address.
