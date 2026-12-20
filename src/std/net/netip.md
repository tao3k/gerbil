# IP prefixes and address scope

`:std/net/netip` provides CIDR operations and numeric address classifications
for the `IPAddress` types in `:std/net/address`.

| Export | Purpose |
| --- | --- |
| [`IPPrefix`](#ipprefix) | Construct a prefix from an IP address and bit count. |
| [`string->ip-prefix`, `ip-prefix->string`](#cidr-text) | Read and write numeric CIDR notation. |
| [`ip-prefix-size`](#ip-prefix-size) | Count addresses in a prefix. |
| [`ip-prefix-contains?`, `ip-prefix-overlaps?`](#membership-and-overlap) | Test membership or intersection. |
| [`private-ip-prefixes`](#private-ip-prefixes) | Standard private IPv4 and IPv6 ranges. |
| [`ip-scope`](#ip-scope) | Classify a numeric address. |
| [`ip-private?`, `ip-multicast?`, `ip-loopback?`, `ip-unspecified?`, `ip-public?`](#scope-predicates) | Test common address classes. |

## Reference

### IPPrefix

`(IPPrefix address bits)` fixes the first `bits` of `address`. IPv4 allows
0 through 32 and IPv6 allows 0 through 128. The constructor retains the
supplied address, including its host bits. `IPPrefix-address` and
`IPPrefix-bits` retrieve the fields. Treat the prefix and its IP bytes as
immutable. For an `InetAddress`, pass its `net` field.

### CIDR text

`(string->ip-prefix "172.31.4.1/12")` constructs a prefix with the same
membership as `172.16.0.0/12`. `ip-prefix->string` prints the supplied IP
and its prefix length. Parsing accepts numeric addresses, including compressed
IPv6 and IPv6 with a dotted IPv4 tail.

### ip-prefix-size

`(ip-prefix-size prefix)` returns the exact count of addresses, including the
network and broadcast addresses where applicable. An IPv4 /24 contains 256
addresses. An IPv6 /64 contains 2⁶⁴.

### Membership and overlap

`(ip-prefix-contains? prefix address)` compares the leading bits within the
same address family. `(ip-prefix-overlaps? a b)` tests whether two prefixes
share any addresses. An IPv4-mapped IPv6 address retains its IPv6 width in
both operations. These semantics follow [Go's netip.Prefix](https://pkg.go.dev/net/netip#Prefix.Contains).

### private-ip-prefixes

A shared list of four prefixes covering RFC 1918 IPv4 private use and IPv6
unique-local addresses. Shared carrier space has its own classification.

### ip-scope

`(ip-scope address)` returns one of `unspecified`, `loopback`, `private`,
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

### Scope predicates

Each predicate takes an `IPAddress` and tests its named class.
`ip-loopback?` recognizes the full IPv4 loopback block and IPv6 `::1`.
`ip-unspecified?` recognizes the all-zero wildcard addresses.
