# Server definition language

This prelude gives a Server definition file its module syntax. Use the
definition module from Gerbil code that constructs or inspects the same data
directly.

A `defserver` declaration collects the parts of a deployment in one place. An
ordinary Gerbil build tool can then load the definition and prepare the
release before the target Server starts.

```scheme
#lang :std/ensemble/server/lang
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`defserver`](#defserver) | Expand a server declaration in an Ensemble service module. |

| Module | Re-exported bindings |
| --- | --- |
| [`:std/ensemble/address`](../address.md) | [`resolve-announcement-ports`](../address.md#resolve-announcement-ports), [`scope-chain`](../address.md#scope-chain), [`scope-name?`](../address.md#scope-name), [`ScopedAddress`](../address.md#scopedaddress) |
| [`:std/net/address/parser`](../../net/address/parser.md) | [`string->address`](../../net/address/parser.md#string-address) |
| [`:std/net/address/resolver`](../../net/address/resolver.md) | [`resolve->endpoint`](../../net/address/resolver.md#resolve-endpoint), [`resolve->host`](../../net/address/resolver.md#resolve-host), [`ResolverError`](../../net/address/resolver.md#resolvererror) |
| [`:std/net/address/stringer`](../../net/address/stringer.md) | [`address->string`](../../net/address/stringer.md#address-string) |
| [`:std/net/address/types`](../../net/address/types.md) | [`Address`](../../net/address/types.md#address), [`DNSAddress`](../../net/address/types.md#dnsaddress), [`EndpointAddress`](../../net/address/types.md#endpointaddress), [`inaddr-any4`](../../net/address/types.md#inaddr-any4), [`inaddr-any6`](../../net/address/types.md#inaddr-any6), [`InetAddress`](../../net/address/types.md#inetaddress), [`IP4Address`](../../net/address/types.md#ip4address), [`IP6Address`](../../net/address/types.md#ip6address), [`IPAddress`](../../net/address/types.md#ipaddress) |
| [`:std/net/address/types`](../../net/address/types.md) | [`localhost4`](../../net/address/types.md#localhost4), [`localhost6`](../../net/address/types.md#localhost6), [`NullAddress`](../../net/address/types.md#nulladdress-binding), [`UnixAddress`](../../net/address/types.md#unixaddress) |

See also [Server runtime](../server.md).

## Reference

### Macros

#### defserver

```scheme def
(defserver name clause ...)
```

Expand a server declaration in an Ensemble service module.
