# Connected socket transfers

These procedures handle sending and receiving on a connected socket. The
stream and datagram implementations determine how callers observe the
transferred bytes.

A stream protocol may need several receives to assemble a record. With a
datagram protocol, size the receive buffer for a complete packet and process
each arrival separately.

```scheme
(import :std/io/socket/client)
```

## Exports

| Binding | Description |
| --- | --- |
| [`client-socket-recv`](#client-socket-recv) | Receive into the destination range with the supplied flags and return the byte count. |
| [`client-socket-send`](#client-socket-send) | Send the selected byte range with the supplied flags and return the number accepted. |

See also [Socket I/O](../socket.md).

## Reference

### Procedures

#### client-socket-recv

```scheme def
(def (client-socket-recv (sock         : basic-client-socket)
                         (output       : :u8vector)
                         (output-start : :fixnum)
                         (output-end   : :fixnum)
                         (flags        : :fixnum))
  => :fixnum)
```

Receive into the destination range with the supplied flags and return the byte
count.

#### client-socket-send

```scheme def
(def (client-socket-send (sock        : basic-client-socket)
                         (input       : :u8vector)
                         (input-start : :fixnum)
                         (input-end   : :fixnum)
                         (flags       : :fixnum))
  => :fixnum)
```

Send the selected byte range with the supplied flags and return the number
accepted.
