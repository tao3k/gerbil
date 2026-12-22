# Shared socket operations

The socket implementations share close, socket option and address
operations. A listener and the sockets accepted from it have independent
lifetimes.

A stream and a datagram socket have different transfer semantics, but both
have a local endpoint and a device lifetime. These helpers keep the common
operations consistent across the two implementations.

```scheme
(import :std/io/socket/basic)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`do-basic-socket-wait-io!`](#do-basic-socket-wait-io) | Wait for the requested direction to become ready, observing the socket timeout. |
| [`basic-socket-close`](#basic-socket-close) | Close the underlying socket device under the socket lock. |
| [`basic-socket-getsockopt`](#basic-socket-getsockopt) | Read the current value of a socket option from the device. |
| [`basic-socket-local-address`](#basic-socket-local-address) | Return the address bound to the local end of the socket. |
| [`basic-socket-peer-address`](#basic-socket-peer-address) | Return the remote address of the connected socket. |
| [`basic-socket-set-input-timeout!`](#basic-socket-set-input-timeout) | Set the timeout used when an input operation must wait for readiness. |
| [`basic-socket-set-output-timeout!`](#basic-socket-set-output-timeout) | Set the timeout used when an output operation must wait for readiness. |
| [`basic-socket-setsockopt`](#basic-socket-setsockopt) | Apply a socket option to the underlying device. |

See also [Socket I/O](../socket.md).

## Reference

### Macros

#### do-basic-socket-wait-io!

```scheme def
(do-basic-socket-wait-io! sock mode)
```

Wait for the requested direction to become ready, observing the socket timeout.

### Procedures

#### basic-socket-close

```scheme def
(def (basic-socket-close (sock : basic-socket)))
```

Close the underlying socket device under the socket lock.

#### basic-socket-getsockopt

```scheme def
(def (basic-socket-getsockopt (sock : basic-socket) (opt : SockOpt)))
```

Read the current value of a socket option from the device.

#### basic-socket-local-address

```scheme def
(def (basic-socket-local-address (sock : basic-socket))
  => Address)
```

Return the address bound to the local end of the socket.

#### basic-socket-peer-address

```scheme def
(def (basic-socket-peer-address (sock : basic-socket)))
```

Return the remote address of the connected socket.

#### basic-socket-set-input-timeout!

```scheme def
(def (basic-socket-set-input-timeout! (sock : basic-socket) (timeo : IOTimeout)))
```

Set the timeout used when an input operation must wait for readiness.

#### basic-socket-set-output-timeout!

```scheme def
(def (basic-socket-set-output-timeout! (sock : basic-socket) (timeo : IOTimeout)))
```

Set the timeout used when an output operation must wait for readiness.

#### basic-socket-setsockopt

```scheme def
(def (basic-socket-setsockopt (sock : basic-socket)
                              (opt  : SockOpt)
                              (val  : :t))
  => :void)
```

Apply a socket option to the underlying device.
