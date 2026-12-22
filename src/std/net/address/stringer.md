# Formatting addresses

Use these conversions when a structured address needs a textual
representation. The address family determines the notation and how a port is
separated from its host.

In an endpoint such as `[::1]:8080`, the brackets make it clear which colon
introduces the port. Let the address printer handle that distinction instead
of joining the host and port by hand.

```scheme
(import :std/net/address/stringer)
```

## Exports

| Binding | Description |
| --- | --- |
| [`address->string`](#address-string) | Print the canonical form. |
| [`dns-address->string`](#dns-address-string) | Format the DNS host and port as an endpoint string. |
| [`inet-address->string`](#inet-address-string) | Append a colon and the decimal port number to the string representation of the IP address. |
| [`ip4-address->string`](#ip4-address-string) | Render the four address bytes as dotted decimal. |
| [`ip6-address->string`](#ip6-address-string) | Render the address bytes in hexadecimal IPv6 notation. |

See also [Network addresses](../address.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `DNSAddress` | `Stringer` |
| `InetAddress` | `Stringer` |
| `IP4Address` | `Stringer` |
| `IP6Address` | `Stringer` |
| `UnixAddress` | `Stringer` |

### Procedures

#### address->string

```scheme def
(def (address->string (addr : Address))
  => :string)
```

See [`address->string`](../address.md#address-string) in the Network addresses reference.

#### dns-address->string

```scheme def
(def (dns-address->string (addr : DNSAddress))
  => :string)
```

Format the DNS host and port as an endpoint string.

#### inet-address->string

```scheme def
(def (inet-address->string (addr : InetAddress))
  => :string)
```

Append a colon and the decimal port number to the string representation of the IP
address.

#### ip4-address->string

```scheme def
(def (ip4-address->string (addr : IP4Address))
  => :string)
```

Render the four address bytes as dotted decimal.

#### ip6-address->string

```scheme def
(def (ip6-address->string (addr : IP6Address))
  => :string)
```

Render the address bytes in hexadecimal IPv6 notation.
