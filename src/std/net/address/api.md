# Network address API

This façade combines address types, parsers, printers and resolution. A
parsed name can still require a resolver before it can be used as a socket
endpoint.

A client usually crosses this boundary twice. It reads a destination from
configuration, then prints the chosen endpoint in diagnostics. Importing the
complete API gives both operations a common address representation.

```scheme
(import :std/net/address/api)
```

## Exports

| Module | Re-exported bindings |
| --- | --- |
| [`:std/net/address/parser`](parser.md) | [`string->address`](parser.md#string-address) |
| [`:std/net/address/resolver`](resolver.md) | [`resolve->endpoint`](resolver.md#resolve-endpoint), [`resolve->host`](resolver.md#resolve-host), [`ResolverError`](resolver.md#resolvererror) |
| [`:std/net/address/stringer`](stringer.md) | [`address->string`](stringer.md#address-string) |
| [`:std/net/address/types`](types.md) | [`Address`](types.md#address), [`DNSAddress`](types.md#dnsaddress), [`EndpointAddress`](types.md#endpointaddress), [`inaddr-any4`](types.md#inaddr-any4), [`inaddr-any6`](types.md#inaddr-any6), [`InetAddress`](types.md#inetaddress), [`IP4Address`](types.md#ip4address), [`IP6Address`](types.md#ip6address), [`IPAddress`](types.md#ipaddress) |
| [`:std/net/address/types`](types.md) | [`localhost4`](types.md#localhost4), [`localhost6`](types.md#localhost6), [`NullAddress`](types.md#nulladdress-binding), [`UnixAddress`](types.md#unixaddress) |

See also [Network addresses](../address.md).
