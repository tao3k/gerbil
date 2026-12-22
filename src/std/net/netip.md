# IP prefixes and address scope

`:std/net/netip` provides CIDR operations and numeric address classifications
for the `IPAddress` types in `:std/net/address`.

Use `ip-prefix-contains?` to check a single address against a subnet. When
comparing two subnet allocations, use `ip-prefix-overlaps?` so that a smaller
range entirely inside a larger one also counts.

```scheme
(import :std/net/netip)
```

## Exports

| Export | Purpose |
| --- | --- |
| [`IPPrefix`](#ipprefix) | Construct a prefix from an IP address and bit count. |
| [`private-ip-prefixes`](#private-ip-prefixes) | Standard private IPv4 and IPv6 ranges. |
| [`string->ip-prefix`, `ip-prefix->string`](#cidr-text) | Read and write numeric CIDR notation. |
| [`ip-prefix-size`](#ip-prefix-size) | Count addresses in a prefix. |
| [`ip-scope`](#ip-scope) | Classify a numeric address. |
| [`ip-prefix-contains?`, `ip-prefix-overlaps?`](#membership-and-overlap) | Test membership or intersection. |
| [`ip-private?`, `ip-multicast?`, `ip-loopback?`, `ip-unspecified?`, `ip-public?`](#scope-predicates) | Test common address classes. |

## Reference

### Types and templates

#### IPPrefix

```scheme def
(defstruct IPPrefix
  ((address :- IPAddress)
   (bits    :- :fixnum))
  transparent: #t
  final: #t
  constructor: :init!)
```

`(IPPrefix address bits)` fixes the first `bits` of `address`. IPv4 allows
0 through 32 and IPv6 allows 0 through 128. The constructor retains the
supplied address, including its host bits. `IPPrefix-address` and
`IPPrefix-bits` retrieve the fields. Treat the prefix and its IP bytes as
immutable. For an `InetAddress`, pass its `net` field.

### Constants

#### private-ip-prefixes

```scheme def
private-ip-prefixes
```

A shared list of four prefixes covering RFC 1918 IPv4 private use and IPv6
unique-local addresses. Shared carrier space has its own classification.

### Procedures

#### CIDR text

```scheme def
(def (ip-prefix->string (prefix : IPPrefix))
  => :string)
(def (string->ip-prefix (text : :string))
  => IPPrefix)
```

`(string->ip-prefix "172.31.4.1/12")` constructs a prefix with the same
membership as `172.16.0.0/12`. `ip-prefix->string` prints the supplied IP
and its prefix length. Parsing accepts numeric addresses, including compressed
IPv6 and IPv6 with a dotted IPv4 tail.

#### ip-prefix-size

```scheme def
(def (ip-prefix-size (prefix : IPPrefix))
  => :integer)
```

`ip-prefix-size` returns the exact count of addresses, including the
network and broadcast addresses where applicable. An IPv4 /24 contains 256
addresses. An IPv6 /64 contains 2⁶⁴.

#### ip-scope

```scheme def
(def (ip-scope (address : IPAddress))
  => (:- :symbol))
```

`ip-scope` returns one of `unspecified`, `loopback`, `private`,
`shared`, `link-local`, `multicast`, `documentation`, `benchmark`,
`translation`, `reserved`, or `public`. For IPv4-mapped IPv6 literals,
classification follows the embedded IPv4 address.

This is a conservative peer-dialing policy. For example, `100.64.0.0/10`
is shared space, and both NAT64 allocations have the `translation` class.
Public candidates include ordinary IPv4 unicast and IPv6 in `2000::/3`
after special-use exclusions. The policy reserves the IPv6 protocol
assignment block `2001::/23` except for more specific classifications in the
table. Actual reachability depends on the network and the listener. Ensemble
routing scopes such as `vyzo.internal` are assigned separately by the
operator. See the [multiaddr public-address policy](https://github.com/multiformats/go-multiaddr/blob/master/net/private.go)
and the IANA [IPv4](https://www.iana.org/assignments/iana-ipv4-special-registry/)
and [IPv6](https://www.iana.org/assignments/iana-ipv6-special-registry/) registries.

#### Membership and overlap

```scheme def
(def (ip-prefix-contains? (prefix  : IPPrefix)
                          (address : IPAddress))
  => :boolean)
(def (ip-prefix-overlaps? (a : IPPrefix)
                          (b : IPPrefix))
  => :boolean)
```

`(ip-prefix-contains? prefix address)` compares the leading bits within the
same address family. `(ip-prefix-overlaps? a b)` tests whether two prefixes
share any addresses. An IPv4-mapped IPv6 address retains its IPv6 width in
both operations. These semantics follow [Go's netip.Prefix](https://pkg.go.dev/net/netip#Prefix.Contains).

#### Scope predicates

```scheme def
(def (ip-loopback? (address : IPAddress))
  => :boolean)
(def (ip-multicast? (address : IPAddress))
  => :boolean)
(def (ip-private? (address : IPAddress))
  => :boolean)
(def (ip-public? (address : IPAddress))
  => :boolean)
(def (ip-unspecified? (address : IPAddress))
  => :boolean)
```

Each predicate takes an `IPAddress` and tests its named class.
`ip-loopback?` recognizes the full IPv4 loopback block and IPv6 `::1`.
`ip-unspecified?` recognizes the all-zero wildcard addresses.
