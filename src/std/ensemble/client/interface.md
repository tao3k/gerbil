# Ensemble client interface

Service façades use a Client to send a request to a named service. The
current client lets an interactive session select a destination once for a
sequence of operations.

A service client can concentrate on which request to send. The surrounding
command or console selects the profile and target, so the same operation can
run against a test Server or a live deployment.

```scheme
(import :std/ensemble/client/interface)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`Client`](#client) | Access an open client's identity, Host and credentials. |
| [`with-request-authorization`](#with-request-authorization) | ATTEMPT returns the envelope correlated with one service request. |
| [`current-ensemble-client`](#current-ensemble-client) | Get or bind the client for the current dynamic extent. |
| [`service-request`](#service-request) | Send a protocol request to the destination and wait for its reply within the specified timeout. |

See also [Ensemble Client](../client.md).

## Reference

### Types and templates

#### Client

```scheme def
(interface (Client Closer)
  (name)
  => :string
  (identity)
  => :string
  (directory)
  => :string
  (host)
  => Host
  (call-with-authorization (operation : :procedure))
  => :t
  (connect! (peer : :string))
  => Closer)
```

See [`Client`](../client.md#client) in the Ensemble Client reference.

### Macros

#### with-request-authorization

```scheme def
(with-request-authorization (dest protocol) attempt)
```

Run the request attempt under the client's authorization policy when sending to a
remote handle.

### Procedures

#### current-ensemble-client

```scheme def
(current-ensemble-client)
(current-ensemble-client value)
```

See [`current-ensemble-client`](../client.md#current-ensemble-client) in the Ensemble Client reference.

#### service-request

```scheme def
(def (service-request (dest     :  Peer)
                      (message  :  :t)
                      (protocol :  :string)
                      timeout: (timeo : :real := default-reply-timeout)
                      expire: (expire :? :integer := #f))
  => :t)
```

Send a protocol request to the destination and wait for its reply within the
specified timeout.
