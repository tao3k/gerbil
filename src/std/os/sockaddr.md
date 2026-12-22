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
| [`sockaddr-family`](#sockaddr), [`sockaddr-family-set!`](#sockaddr) | Read or set the address family. |
| [`sockaddr_in`](#sockaddr_in) | Layout of the native `struct sockaddr_in` socket address. |
| [`sockaddr_in-port`](#sockaddr_in), [`sockaddr_in-port-set!`](#sockaddr_in), [`sockaddr_in-addr`](#sockaddr_in), [`sockaddr_in-addr-set!`](#sockaddr_in) | Read or set the IPv4 port and address. |
| [`sockaddr_in6`](#sockaddr_in6) | Layout of the native `struct sockaddr_in6` socket address. |
| [`sockaddr_in6-port`](#sockaddr_in6), [`sockaddr_in6-port-set!`](#sockaddr_in6), [`sockaddr_in6-addr`](#sockaddr_in6), [`sockaddr_in6-addr-set!`](#sockaddr_in6) | Read or set the IPv6 port and address. |
| [`sockaddr_un`](#sockaddr_un) | Layout of the native `struct sockaddr_un` socket address. |
| [`sockaddr_un-path`](#sockaddr_un), [`sockaddr_un-path-set!`](#sockaddr_un) | Copy the local socket path out or in. |

See also [Operating system interfaces](../os.md).

## Reference

### Types and templates

Each type is a Gerbil struct whose body is a zero-filled `u8vector` holding the
C struct. `(sockaddr)` allocates one large enough for any of the three
families. `sockaddr::sockaddr_in`, `sockaddr::sockaddr_in6` and
`sockaddr::sockaddr_un` view the same bytes as one family, so a change through
the view shows in the union. The accessors are low-level FFI bindings that read
and write the C fields directly. They do not check the family or the size of
the buffer they copy to or from.

```scheme
(import :std/os/sockaddr :std/os/socket)
(def sa (sockaddr))
(sockaddr-family-set! sa AF_INET)
(def sa_in (sockaddr::sockaddr_in sa))
(sockaddr_in-port-set! sa_in 8080)
(sockaddr_in-addr-set! sa_in (u8vector 127 0 0 1))
(def out (make-u8vector 4))
(sockaddr_in-addr sa_in out)
(list (sockaddr-family sa) (sockaddr_in-port sa_in) out)
; => (2 8080 #u8(127 0 0 1))
```

#### sockaddr

```scheme def
(def-C-union sockaddr
  sockaddr_in
  sockaddr_in6
  sockaddr_un)
(def (sockaddr-family (sa : sockaddr)) => :fixnum)
(def (sockaddr-family-set! (sa : sockaddr) (family : :fixnum)) => :void)
```

Layout of the native `struct sockaddr` socket address. `sockaddr-family`
reads the `sa_family` field and `sockaddr-family-set!` writes it. Compare the
family with `AF_INET`, `AF_INET6` or `AF_UNIX` from
[`:std/os/socket`](socket.md) before choosing a view.

#### sockaddr_in

```scheme def
(def-C-struct sockaddr_in)
(def (sockaddr_in-port (sa : sockaddr_in)) => :fixnum)
(def (sockaddr_in-port-set! (sa : sockaddr_in) (port : :fixnum)) => :void)
(def (sockaddr_in-addr (sa : sockaddr_in) (addr : :u8vector)) => :void)
(def (sockaddr_in-addr-set! (sa : sockaddr_in) (addr : :u8vector)) => :void)
```

Layout of the native `struct sockaddr_in` socket address. The port accessors
convert between host and network byte order with `ntohs` and `htons`. The
setter keeps only the low 16 bits, so a port of 70000 reads back as 4464.
`sockaddr_in-addr` copies the 4 address bytes into `addr`, and
`sockaddr_in-addr-set!` copies 4 bytes from `addr`. The vector must have at
least 4 bytes.

#### sockaddr_in6

```scheme def
(def-C-struct sockaddr_in6)
(def (sockaddr_in6-port (sa : sockaddr_in6)) => :fixnum)
(def (sockaddr_in6-port-set! (sa : sockaddr_in6) (port : :fixnum)) => :void)
(def (sockaddr_in6-addr (sa : sockaddr_in6) (addr : :u8vector)) => :void)
(def (sockaddr_in6-addr-set! (sa : sockaddr_in6) (addr : :u8vector)) => :void)
```

Layout of the native `struct sockaddr_in6` socket address. The port accessors
work as for `sockaddr_in`. `sockaddr_in6-addr` copies the 16 address bytes
into `addr`, and `sockaddr_in6-addr-set!` copies 16 bytes from `addr`. The
vector must have at least 16 bytes. The flow information and scope ID fields
have no accessors.

#### sockaddr_un

```scheme def
(def-C-struct sockaddr_un)
(def (sockaddr_un-path (sa : sockaddr_un) (addr : :u8vector)) => :void)
(def (sockaddr_un-path-set! (sa : sockaddr_un) (addr : :u8vector)) => :void)
```

Layout of the native `struct sockaddr_un` socket address. `sockaddr_un-path`
copies as many bytes of `sun_path` as `addr` holds, and
`sockaddr_un-path-set!` copies all of `addr` into `sun_path`. No terminating
NUL is added, so set the path on a zero-filled address. The length of `addr`
is not checked against the size of `sun_path`, which is 108 bytes on Linux;
a longer vector overruns the native buffer.
