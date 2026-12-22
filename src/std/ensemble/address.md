# Scoped addresses

Import `:std/ensemble/address` to use named routing scopes with
`string->address` and `address->string` from `:std/net/address`.

A Host may advertise one endpoint for a local network and another for a wider
network. A `ScopedAddress` says where the endpoint is usable. `scope-chain`
orders the scopes a caller can try.

```scheme
(import :std/ensemble/address)
```

## Exports

| Export | Purpose |
| --- | --- |
| [`ScopedAddress`](#scopedaddress) | Associate an endpoint with the network from which it can be dialed. |
| [`resolve-announcement-ports`](#resolve-announcement-ports) | Fill port-zero endpoints from bound TCP listeners. |
| [`scope-chain`](#scope-chain) | Build an ordered list of eligible dial scopes from a leaf through a root. |
| [`scope-name?`](#scope-name) | Check the syntax of an administrative scope name. |

## Reference

### Types and templates

#### ScopedAddress

```scheme def
(defstruct (ScopedAddress Address)
  ((scope   :~ scope-name?      :- :string)
   (address :~ scoped-endpoint? :- Address))
  transparent: #t
  acyclic: #t
  constructor: :init!
  final: #t)
```

`(ScopedAddress scope address)` accepts an Inet, DNS or Unix address. The
constructor stores the scope in lowercase. Its text form is
`scope:<scope>!<address>`, where the inner address includes its own domain.
Only the first exclamation mark is a separator.

For example, `scope:oak.vyzo.internal!unix:/run/web!v0` identifies the
socket `/run/web!v0` on the node named `oak.vyzo.internal`.
`scope:vyzo.internal!dns:web:443` identifies a DNS endpoint reachable from
the VPN. See [network configuration](network/config.md) for dial selection.

### Implemented interfaces

`ScopedAddress` implements [`Stringer`](../string/stringer.md#stringer). Its string
representation retains both the scope and the address domain.

### Procedures

#### resolve-announcement-ports

```scheme def
(def (resolve-announcement-ports (addresses : List)
                                 (listening : List))
  => List)
```

`(resolve-announcement-ports addresses listening)` supplies the bound TCP port
for each IP or DNS announcement with port zero, including scoped endpoints.
It preserves the address order, explicit ports, DNS names and scope labels.
When zero ports need filling, the listeners must supply exactly one distinct
TCP port. Otherwise the caller must specify ports on the announcements.

#### scope-chain

```scheme def
(def (scope-chain (leaf :~ scope-name? :- :string)
                  (root :~ scope-name? :- :string))
  => List)
```

`scope-chain` returns lowercase scope names from the leaf up to
and including the root. Both arguments must satisfy `scope-name?`. A root
must equal the leaf or be a whole-label ancestor, ignoring case. An unrelated
root raises a contract violation.

```scheme def
(scope-chain "office.home.vyzo.internal" "vyzo.internal")
;; => ["office.home.vyzo.internal" "home.vyzo.internal" "vyzo.internal"]
```

Pass this list as `NetworkConfig.scopes` when the office can dial the home
network and both can reach the VPN. A home client starts its chain at
`home.vyzo.internal` and skips office-only endpoints. Each scoped address
matches only its advertised scope. If the office endpoint is the only one
advertised, the office client tries it once.

#### scope-name?

```scheme def
(def (scope-name? (name : :t))
  => :boolean)
```

`scope-name?` accepts strings with one or more DNS-style labels.
The administrator assigns the names. A nickname is sufficient.
