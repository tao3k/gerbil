# Socket devices

## Overview

These operations expose nonblocking socket descriptors and native addresses. For buffered input and output, see [standard I/O](../io.md).

Choose this layer when you need the native descriptor or want to integrate
connection setup into a device loop. The [stream
constructors](../io/socket/api.md) cover ordinary client and server use.

```scheme
(import :std/os/socket)
```

### Own a socket device

```scheme
(import :std/os/device)
(def sock (open-client-socket-device AF_INET SOCK_STREAM))
(unwind-protect (SocketDevice? sock)
  (device-close sock))
(device-closed? sock)   ; => #t
```

Reads and writes take a half-open byte range. Supply valid offsets
within the buffer. A nonnegative count may be shorter than requested.
A pending operation can return `-EAGAIN` or `-EWOULDBLOCK`. Wait for
readiness before retrying. Other failures raise [OS errors](error.md).

## Exports

| Binding | Purpose |
| --- | --- |
| [`SocketConnectError`](#socketconnecterror), [`raise-socket-connect-error`](#socketconnecterror) | Distinguish a failed connect. |
| [`SocketDevice`](#socketdevice), [`SocketDevice?`](#socketdevice) | Identify an open or closed socket device. |
| [`AF_INET`](#af_inet), [`AF_INET6`](#af_inet), [`AF_UNIX`](#af_inet), [`SOCK_STREAM`](#af_inet), [`SOCK_DGRAM`](#af_inet) | Address families and socket types. |
| [`open-client-socket-device`](#open-client-socket-device) | Open for input and output. |
| [`open-server-socket-device`](#open-server-socket-device) | Open an input device. |
| [`open-socket-device`](#open-socket-device) | Create a socket. |
| [`socket-device-accept`](#socket-device-accept) | Accept a pending connection. |
| [`socket-device-bind`](#socket-device-bind) | Bind a local address. |
| [`socket-device-connect`](#socket-device-connect) | Initiate a connection. |
| [`socket-device-getpeername`](#socket-device-getpeername) | Get the peer address. |
| [`socket-device-getsockname`](#socket-device-getsockname) | Get the local address. |
| [`socket-device-listen`](#socket-device-listen) | Listen for stream connections. |
| [`socket-device-recv`](#socket-device-recv) | Read bytes. |
| [`socket-device-recvfrom`](#socket-device-recvfrom) | Receive a datagram. |
| [`socket-device-send`](#socket-device-send) | Write bytes. |
| [`socket-device-sendto`](#socket-device-sendto) | Send a datagram. |
| [`socket-device-shutdown`](#socket-device-shutdown) | Shut down one or both directions. |
| [`socket-shutdown-direction`](#socket-shutdown-direction) | Translate a shutdown mode. |

## Reference

### Types and templates

#### SocketConnectError

```scheme def
(deferror-class (SocketConnectError OSError IOError) () #f
  (lambda (self errno . args) ...))
```

```scheme def
(raise-socket-connect-error where errno irritant ...)
```

A subtype of both `OSError` and `IOError`. Creation and option failures use ordinary OS errors.

#### SocketDevice

```scheme def
(defstruct (SocketDevice OSDevice)
  ((domain :- :fixnum)
   (type   :- :fixnum)
   (proto  :- :fixnum)
   (local  :- sockaddr)
   (remote :- sockaddr)))
```

Extends `OSDevice` with the domain, type, protocol and cached local and remote addresses. Use the open procedures to acquire a device.

### Constants

#### AF_INET

```scheme def
AF_INET
AF_INET6
AF_UNIX
SOCK_STREAM
SOCK_DGRAM
```

Choose `AF_INET` for IPv4, `AF_INET6` for IPv6 or `AF_UNIX` for a local
socket. Use `SOCK_STREAM` for a byte stream or `SOCK_DGRAM` to preserve
message boundaries.

### Procedures

#### open-client-socket-device

```scheme def
(def (open-client-socket-device (domain    : :fixnum)
                                (type      : :fixnum)
                                (proto     : :fixnum := 0))
  => SocketDevice)
```

Returns a device ready for `socket-device-connect`. Protocol zero requests the default.

#### open-server-socket-device

```scheme def
(def (open-server-socket-device (domain    : :fixnum)
                                (type      : :fixnum)
                                (proto     : :fixnum := 0))
  => SocketDevice)
```

Bind and listen separately for a stream server.

#### open-socket-device

```scheme def
(def (open-socket-device (domain    : :fixnum)
                         (type      : :fixnum)
                         (proto     : :fixnum)
                         (direction : :fixnum))
  => SocketDevice)
```

Choose the address family, socket type, protocol and device direction. On native systems the descriptor is nonblocking and closes on exec.

#### socket-device-accept

```scheme def
(def (socket-device-accept (sock : SocketDevice))
  => :t)
```

Returns a new bidirectional device or a negative pending result. The listener remains open.

#### socket-device-bind

```scheme def
(def (socket-device-bind (sock : SocketDevice) (sa : sockaddr))
  => :void)
```

Pass a native [socket address](sockaddr.md).

#### socket-device-connect

```scheme def
(def (socket-device-connect (sock : SocketDevice) (sa : sockaddr))
  => :fixnum)
```

Returns zero on immediate success. `EINPROGRESS`, `EWOULDBLOCK` and `EAGAIN` are returned as negative numbers. Other connection failures raise `SocketConnectError`.

#### socket-device-getpeername

```scheme def
(def (socket-device-getpeername (sock : SocketDevice))
  => sockaddr)
```

Caches the address on the device.

#### socket-device-getsockname

```scheme def
(def (socket-device-getsockname (sock : SocketDevice))
  => sockaddr)
```

Caches the address on the device.

#### socket-device-listen

```scheme def
(def (socket-device-listen (sock : SocketDevice) (backlog : :fixnum))
  => :void)
```

`backlog` controls the pending connection queue.

#### socket-device-recv

```scheme def
(def (socket-device-recv (sock         : SocketDevice)
                         (output       : :u8vector)
                         (output-start : :fixnum)
                         (output-end   : :fixnum)
                         (flags        : :fixnum))
  => :fixnum)
```

Fill the selected range. A zero result for a nonempty stream read indicates end of input.

#### socket-device-recvfrom

```scheme def
(def (socket-device-recvfrom (sock         : SocketDevice)
                             (output       : :u8vector)
                             (output-start : :fixnum)
                             (output-end   : :fixnum)
                             (flags        : :fixnum)
                             (peer         : sockaddr))
  => :fixnum)
```

Supply writable address storage for the sender as the last argument.

#### socket-device-send

```scheme def
(def (socket-device-send (sock        : SocketDevice)
                         (input       : :u8vector)
                         (input-start : :fixnum)
                         (input-end   : :fixnum)
                         (flags       : :fixnum))
  => :fixnum)
```

Send the selected range with the supplied flags.

#### socket-device-sendto

```scheme def
(def (socket-device-sendto (sock        : SocketDevice)
                           (input       : :u8vector)
                           (input-start : :fixnum)
                           (input-end   : :fixnum)
                           (flags       : :fixnum)
                           (peer        : sockaddr))
  => :fixnum)
```

The last argument is the destination address.

#### socket-device-shutdown

```scheme def
(def (socket-device-shutdown (sock : SocketDevice) (how : :fixnum))
  => :void)
```

Use `SHUT_RD`, `SHUT_WR` or `SHUT_RDWR`. Close the device when finished.

#### socket-shutdown-direction

```scheme def
(def (socket-shutdown-direction (how : :fixnum))
  => :fixnum)
```

Returns the matching device direction mask. An unknown mode raises a bad argument error.
