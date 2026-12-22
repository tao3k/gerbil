# TLS clients

The client operations establish TLS over a connection using a client
context. The default context and an explicitly configured context have
separate lifetimes.

Use `ssl-client-upgrade` when an application protocol negotiates TLS on an
existing stream. After the upgrade, continue the conversation through the
returned TLS socket.

```scheme
(import :std/net/ssl/client)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`default-client-ssl-context`](#default-client-ssl-context) | Obtain the default client context. |
| [`insecure-client-ssl-context`](#insecure-client-ssl-context) | Create a client context without peer verification. |
| [`ssl-client-handshake`](#ssl-client-handshake) | Negotiate a client TLS session, waiting for socket readiness as needed. |
| [`ssl-client-upgrade`](#ssl-client-upgrade) | Upgrade a connected client. |
| [`ssl-connect`](#ssl-connect) | Connect a TLS client. |

See also [SSL/TLS Sockets](../ssl.md).

## Reference

### Procedures

#### default-client-ssl-context

```scheme def
(def (default-client-ssl-context))
```

See [`default-client-ssl-context`](../ssl.md#default-client-ssl-context) in the SSL/TLS Sockets reference.

#### insecure-client-ssl-context

```scheme def
(def (insecure-client-ssl-context))
```

See [`insecure-client-ssl-context`](../ssl.md#insecure-client-ssl-context) in the SSL/TLS Sockets reference.

#### ssl-client-handshake

```scheme def
(def (ssl-client-handshake (sock : ssl-socket)))
```

Drive the client side of the handshake, waiting for socket readiness when the TLS
backend needs more I/O.

#### ssl-client-upgrade

```scheme def
(def (ssl-client-upgrade (ssock : StreamSocket)
                         timeout: (timeo : IOTimeout := default-connect-timeout)
                         context: (ctx   :~ SSL_CTX? :- :foreign := (default-client-ssl-context))
                         host:    (host  : :string))
  => StreamSocket)
```

See [`ssl-client-upgrade`](../ssl.md#ssl-client-upgrade) in the SSL/TLS Sockets reference.

#### ssl-connect

```scheme def
(def (ssl-connect (addr : Address)
                  timeout: (timeo   : IOTimeout := default-connect-timeout)
                  context: (context :~ SSL_CTX? :- :foreign := (default-client-ssl-context))
                  host:    (host    : :string := (resolve->host addr)))
  => StreamSocket)
```

See [`ssl-connect`](../ssl.md#ssl-connect) in the SSL/TLS Sockets reference.
