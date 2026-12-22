# Socket interfaces

Socket contracts distinguish connected streams, listening sockets and
datagrams. The shared operations cover addressing, timeouts, socket options
and lifetime.

A server owns a listener for its lifetime and a separate connected socket for
each client. The distinction lets a handler close one conversation while the
listener continues to accept others.

```scheme
(import :std/io/interface/socket)
```

## Exports

| Binding | Description |
| --- | --- |
| [`ClientSocket`](#clientsocket) | Send and receive on a socket. |
| [`DatagramSocket`](#datagramsocket) | Send and receive datagrams. |
| [`NetworkTimeout`](#networktimeout) | Set per-direction timeouts. |
| [`ServerSocket`](#serversocket) | Accept incoming connections. |
| [`Socket`](#socket) | Inspect endpoints and set socket options. |
| [`StreamSocket`](#streamsocket) | Open byte streams on a connection. |

See also [I/O interfaces](../interface.md).

## Reference

### Types and templates

#### ClientSocket

```scheme def
(interface (ClientSocket Socket)
  (recv (u8v   :  :u8vector)
        (start :~ (in-range? 0 (u8vector-length u8v))               :- :fixnum :=  0)
        (end   :~ (in-range-inclusive? start (u8vector-length u8v)) :- :fixnum := (u8vector-length u8v))
        (flags :  :fixnum                                                      :=  0))
  => :fixnum
  (send (u8v   :  :u8vector)
        (start :~ (in-range? 0 (u8vector-length u8v))               :- :fixnum :=  0)
        (end   :~ (in-range-inclusive? start (u8vector-length u8v)) :- :fixnum := (u8vector-length u8v))
        (flags :  :fixnum                                                      :=  0))
  => :fixnum)
```

See [`ClientSocket`](../../io.md#clientsocket) in the I/O interfaces reference.

#### DatagramSocket

```scheme def
(interface (DatagramSocket ClientSocket)
  (recvfrom (peer   :  :box)
            (u8v    :  :u8vector)
            (start  :~ (in-range? 0 (u8vector-length u8v))               :- :fixnum :=  0)
            (end    :~ (in-range-inclusive? start (u8vector-length u8v)) :- :fixnum := (u8vector-length u8v))
            (flags  :  :fixnum                                           :=  0))
  => :fixnum
  (sendto (peer   :  Address)
          (u8v    :  :u8vector)
          (start  :~ (in-range? 0 (u8vector-length u8v))               :- :fixnum :=  0)
          (end    :~ (in-range-inclusive? start (u8vector-length u8v)) :- :fixnum := (u8vector-length u8v))
          (flags  :  :fixnum                                                      :=  0))
  => :fixnum
  (connect (peer : Address))
  => :void)
```

See [`DatagramSocket`](../../io.md#datagramsocket) in the I/O interfaces reference.

#### NetworkTimeout

```scheme def
(interface NetworkTimeout
  (set-input-timeout! (timeo : IOTimeout))
  => :void
  (set-output-timeout! (timeo : IOTimeout))
  => :void)
```

See [`NetworkTimeout`](../../io.md#networktimeout) in the I/O interfaces reference.

#### ServerSocket

```scheme def
(interface (ServerSocket Socket)
  (accept) => StreamSocket)
```

See [`ServerSocket`](../../io.md#serversocket) in the I/O interfaces reference.

#### Socket

```scheme def
(interface (Socket NetworkTimeout Closer)
  (domain) => :fixnum
  (address) => Address
  (peer-address) => Address
  (getsockopt (opt : SockOpt))
  => :t
  (setsockopt (opt : SockOpt)
              (arg  :  :t))
  => :void)
```

See [`Socket`](../../io.md#socket) in the I/O interfaces reference.

#### StreamSocket

```scheme def
(interface (StreamSocket ClientSocket)
  (reader) => Reader
  (writer) => Writer
  (shutdown (direction : :fixnum))
  => :void)
```

See [`StreamSocket`](../../io.md#streamsocket) in the I/O interfaces reference.
