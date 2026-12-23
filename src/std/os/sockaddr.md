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
| [`sockaddr_un-path`](#sockaddr_un), [`sockaddr_un-path-set!`](#sockaddr_un), [`sockaddr_un-path-size`](#sockaddr_un) | Copy the local socket path out or in, and the size of `sun_path`. |

See also [Operating system interfaces](../os.md).

## Reference

### Types and templates

Each type is a Gerbil struct whose body is a zero-filled `u8vector` holding the
C struct. `(sockaddr)` allocates one large enough for any of the three
families. `sockaddr::sockaddr_in`, `sockaddr::sockaddr_in6` and
`sockaddr::sockaddr_un` view the same bytes as one family, so a change through
the view shows in the union. The accessors read and write the C fields
directly and don't check the family. Their contracts check what they copy:
a port must be in 0 to 65535, an address vector must have exactly the size of
the native field, and a path must fit in `sun_path`. A value that doesn't
raises a contract violation before any native memory is touched. The checks
are the same on the js target, where `sockaddr_in`, `sockaddr_in6` and
`sockaddr_un` are names for the one `sockaddr` struct.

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
(def (sockaddr_in-port-set! (sa : sockaddr_in)
                            (port :~ (in-range-inclusive? 0 65535) :- :fixnum))
  => :void)
(def (sockaddr_in-addr (sa : sockaddr_in) (addr :~ (address-bytes? 4) :- :u8vector)) => :void)
(def (sockaddr_in-addr-set! (sa : sockaddr_in) (addr :~ (address-bytes? 4) :- :u8vector)) => :void)
```

Layout of the native `struct sockaddr_in` socket address. The port accessors
convert between host and network byte order with `ntohs` and `htons`; the
setter refuses a port outside 0 to 65535. `sockaddr_in-addr` copies the 4
address bytes into `addr`, and `sockaddr_in-addr-set!` copies them from
`addr`. `(address-bytes? 4)` accepts a `u8vector` of exactly 4 bytes.

#### sockaddr_in6

```scheme def
(def-C-struct sockaddr_in6)
(def (sockaddr_in6-port (sa : sockaddr_in6)) => :fixnum)
(def (sockaddr_in6-port-set! (sa : sockaddr_in6)
                             (port :~ (in-range-inclusive? 0 65535) :- :fixnum))
  => :void)
(def (sockaddr_in6-addr (sa : sockaddr_in6) (addr :~ (address-bytes? 16) :- :u8vector)) => :void)
(def (sockaddr_in6-addr-set! (sa : sockaddr_in6) (addr :~ (address-bytes? 16) :- :u8vector)) => :void)
```

Layout of the native `struct sockaddr_in6` socket address. The port accessors
work as for `sockaddr_in`. `sockaddr_in6-addr` copies the 16 address bytes
into `addr`, and `sockaddr_in6-addr-set!` copies them from `addr`, which must
have exactly 16 bytes. The flow information and scope ID fields
have no accessors.

#### sockaddr_un

```scheme def
(def-C-struct sockaddr_un)
(def (sockaddr_un-path (sa : sockaddr_un) (addr :~ path-bytes? :- :u8vector)) => :void)
(def (sockaddr_un-path-set! (sa : sockaddr_un) (addr :~ path-bytes? :- :u8vector)) => :void)
(def (sockaddr_un-path-size) => :fixnum)
```

Layout of the native `struct sockaddr_un` socket address. `sockaddr_un-path`
copies as many bytes of `sun_path` as `addr` holds, and
`sockaddr_un-path-set!` copies all of `addr` into `sun_path` and clears any
remaining bytes in the native field. A full-width path has no trailing NUL.
`path-bytes?` accepts
a `u8vector` of at most `(sockaddr_un-path-size)` bytes: the size of
`sun_path`, 108 on Linux and 104 on macOS and the BSDs. On the js target it
is 108, the limit of a [`UnixAddress`](../net/address.md) path.
