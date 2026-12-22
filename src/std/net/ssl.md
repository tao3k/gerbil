# SSL/TLS Sockets

Open a TLS connection, listen for clients or upgrade an existing stream
socket. A context selects the credentials and trust settings. Use
[mutual TLS](#make-mutual-tls-context) when both peers must present
certificates.

Some protocols begin with TLS as soon as the connection opens. Others exchange
a greeting and negotiate an upgrade. Choose the constructor according to which
bytes the peer expects first.

```scheme
(import :std/net/ssl)
```

## Migration notes

Use [make-mutual-tls-context](#make-mutual-tls-context) for mutual TLS.
The v0.18 name `make-actor-tls-context` remains an alias.

## Exports

| Binding | Purpose |
| --- | --- |
| [`SSLSocket`](#sslsocket) | Use TLS over a stream socket. |
| [`TLS`](#tls) | Inspect the TLS session. |
| [`default-client-ssl-context`](#default-client-ssl-context) | Obtain the default client context. |
| [`insecure-client-ssl-context`](#insecure-client-ssl-context) | Create a client context without peer verification. |
| [`make-client-ssl-context`](#make-client-ssl-context) | Configure client TLS. |
| [`make-mutual-tls-context`](#make-mutual-tls-context) | Require certificates from both peers. |
| [`make-server-ssl-context`](#make-server-ssl-context) | Configure server TLS. |
| [`ssl-client-upgrade`](#ssl-client-upgrade) | Upgrade a connected client. |
| [`ssl-connect`](#ssl-connect) | Connect a TLS client. |
| [`ssl-error?`](#ssl-error) | Recognize a TLS error. |
| [`ssl-listen`](#ssl-listen) | Listen for TLS connections. |
| [`ssl-server-upgrade`](#ssl-server-upgrade) | Upgrade an accepted connection. |

## Reference

### Types and templates

#### SSLSocket

```scheme def
(interface (SSLSocket StreamSocket TLS))
```

Combines stream socket operations with access to the peer certificate over a TLS
connection.

#### TLS

```scheme def
(interface TLS
  (peer-certificate))
```

Provides access to the certificate presented by the remote peer.

### Implemented interfaces

A connected `SSLSocket` exposes the [stream socket](../io.md#stream-sockets) operations
and the `TLS` peer certificate. A TLS listener implements `ServerSocket`.

### Procedures

#### default-client-ssl-context

```scheme def
(def (default-client-ssl-context))
```

Returns the default SSL client context, which uses the system's PKI certificates.

This context is appropriate for making http requests.

#### insecure-client-ssl-context

```scheme def
(def (insecure-client-ssl-context))
```

Returns a client SSL context that performs no validation.

This context is suitable for debugging and connecting to legacy
systems with broken SSL and systems with expired or self-signed
certificates.

#### make-client-ssl-context

```scheme def
(def (make-client-ssl-context (min-protocol-version TLS1_2_VERSION)))
```

Creates a client SSL context for some minimum supported TLS version.

#### make-mutual-tls-context

```scheme def
(make-mutual-tls-context caroot ca-file ca-path cert-chain-path key-path)
```

Create a context for either end of a mutual TLS connection. Both peers
must present a trusted certificate. The minimum protocol version is TLS 1.2.

Supply the root certificate in `caroot`, the CA bundle in `ca-file` and
the CA directory in `ca-path` (or `#f` for no directory). The last two
paths name the local certificate chain and its private key in PEM format.

#### make-server-ssl-context

```scheme def
(def (make-server-ssl-context cert-path key-path
                              (min-protocol-version TLS1_2_VERSION)))
```

Creates a server SSL context:
- `cert-path` is the path to the PEM encoded certificate.
- `key-path` is the path to the PEM encoded private key.

Contexts created with this procedure are suitable for servers, for
example the [embedded HTTP server](http/server.md).

#### ssl-client-upgrade

```scheme def
(def (ssl-client-upgrade (ssock : StreamSocket)
                         timeout: (timeo : IOTimeout := default-connect-timeout)
                         context: (ctx   :~ SSL_CTX? :- :foreign := (default-client-ssl-context))
                         host:    (host  : :string))
  => StreamSocket)
```

Upgrades a client-side `StreamSocket`
(see the [Standard IO Interfaces](../io.md)
for details of this interface) to use SSL;
this is the programmatic equivalent of `STARTTLS`.

#### ssl-connect

```scheme def
(def (ssl-connect (addr : Address)
                  timeout: (timeo   : IOTimeout := default-connect-timeout)
                  context: (context :~ SSL_CTX? :- :foreign := (default-client-ssl-context))
                  host:    (host    : :string := (resolve->host addr)))
  => StreamSocket)
```

Connects to `address` using `context` for the SSL context.

The optional `host` parameter can be used to specify the expected
hostname for verification; useful if the address is an IP address.  If
it is not supplied, it defaults to he car of the address.

#### ssl-error?

```scheme def
(def ssl-error? SSLError?)
```

Recognize an error raised by the TLS implementation.

#### ssl-listen

```scheme def
(def (ssl-listen (addr :  InetAddress)
                 (ctx  :~ SSL_CTX? :- :foreign)
                 backlog:  (backlog  : :fixnum := default-listen-backlog)
                 sockopts: (sockopts : (AList SockOpt :t) := default-listen-sockopts))
  => ServerSocket)
```

Listens for incoming TLS connections in `addr`

#### ssl-server-upgrade

```scheme def
(def (ssl-server-upgrade (clisock : StreamSocket)
                         (ctx      :~ SSL_CTX? :- :foreign)
                         timeout: (timeo : IOTimeout := default-connect-timeout))
  => StreamSocket)
```

Upgrades a server-side `StreamSocket` (see the [Standard IO
Interfaces](../io.md) for details of this interface) to
use SSL; this is the programmatic equivalent of responding of `STARTTLS`.
