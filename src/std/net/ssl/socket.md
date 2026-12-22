# TLS socket implementation

The implementation adapts a TLS connection to the socket interfaces used by
the rest of the I/O library. Reading and writing share the connection state.

A read on the resulting stream yields application bytes. The socket
implementation deals with TLS records underneath, so an application message
can span several records.

```scheme
(import :std/net/ssl/socket)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`ssl-server-socket`](#ssl-server-socket) | Represents a listening socket with the context used to negotiate accepted connections. |
| [`ssl-socket`](#ssl-socket) | Couples a stream socket with the TLS session that encrypts and decrypts its data. |
| [`ssl-socket-reader`](#ssl-socket-reader) | Read-side view that delivers decrypted application bytes. |
| [`ssl-socket-writer`](#ssl-socket-writer) | Write-side view that sends application bytes through the TLS session. |
| [`with-ssl-io`](#with-ssl-io) | Serialize one nonblocking TLS operation on a socket. |
| [`with-ssl-socket-close`](#with-ssl-socket-close) | Handle errors during socket shutdown while holding the write lock. |
| [`ssl-socket-close`](#ssl-socket-close) | Close the TLS connection and its underlying stream socket. |
| [`ssl-socket-recv`](#ssl-socket-recv) | Receive decrypted bytes into the destination range, waiting when the session needs I/O. |
| [`ssl-socket-send`](#ssl-socket-send) | Send bytes from the supplied range through the TLS session and return the number accepted. |
| [`ssl-socket-shutdown`](#ssl-socket-shutdown) | Shut down communication in the requested direction on the TLS stream. |

See also [SSL/TLS Sockets](../ssl.md).

## Reference

### Types and templates

#### ssl-server-socket

```scheme def
(defstruct (ssl-server-socket basic-server-socket)
  ((ctx :- :foreign))  ; SSL_CTX*
  final: #t)
```

Represents a listening socket with the context used to negotiate accepted
connections.

#### ssl-socket

```scheme def
(defstruct (ssl-socket stream-socket)
  ((ssl         :- :foreign) ; SSL*
   (peer-cert   :- :foreign) ; Maybe X509*
   (diagnostic  :- :s64vector)
   (native-lock :- :mutex))
  final: #t)
```

Couples a stream socket with the TLS session that encrypts and decrypts its data.

#### ssl-socket-reader

```scheme def
(defstruct ssl-socket-reader
  ((sock :- ssl-socket))
  final: #t )
```

Read-side view that delivers decrypted application bytes.

#### ssl-socket-writer

```scheme def
(defstruct ssl-socket-writer
  ((sock :- ssl-socket))
  final: #t )
```

Write-side view that sends application bytes through the TLS session.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| [`ssl-socket`](#ssl-socket) | [`ClientSocket`](../../io/interface/socket.md#clientsocket), [`Closer`](../../io/interface/base.md#closer), [`StreamSocket`](../../io/interface/socket.md#streamsocket), [`TLS`](interface.md#tls) |
| [`ssl-socket-reader`](#ssl-socket-reader) | [`Closer`](../../io/interface/base.md#closer), [`Reader`](../../io/interface/base.md#reader) |
| [`ssl-socket-writer`](#ssl-socket-writer) | [`Closer`](../../io/interface/base.md#closer), [`Writer`](../../io/interface/base.md#writer) |

### Macros

#### with-ssl-io

```scheme def
(with-ssl-io socket expr)
```

SSL_read and SSL_write both mutate SSL*. On SMP serialize one nonblocking
native step, then release the mutex before either direction waits for I/O.

#### with-ssl-socket-close

```scheme def
(with-ssl-socket-close self body ...)
```

Both close paths must catch inside the write lock, before its exception
handler unlocks. A dynamic-wind finalizer alone runs too late, or not at all
in a plain failing thread. Native ownership is independent of device
liveness.

### Procedures

#### ssl-socket-close

```scheme def
(def (ssl-socket-close (self :- ssl-socket)))
```

Close the TLS connection and its underlying stream socket.

#### ssl-socket-recv

```scheme def
(def (ssl-socket-recv (self         : ssl-socket)
                      (output       : :u8vector)
                      (output-start : :fixnum)
                      (output-end   : :fixnum)
                      (flags-ignore : :fixnum))
  => :fixnum)
```

Receive decrypted bytes into the destination range, waiting when the session needs
I/O.

#### ssl-socket-send

```scheme def
(def (ssl-socket-send (self         : ssl-socket)
                      (input        : :u8vector)
                      (input-start  : :fixnum)
                      (input-end    : :fixnum)
                      (flags-ignore : :fixnum))
  => :fixnum)
```

Send bytes from the supplied range through the TLS session and return the number
accepted.

#### ssl-socket-shutdown

```scheme def
(def (ssl-socket-shutdown (self : ssl-socket)))
```

Shut down communication in the requested direction on the TLS stream.
