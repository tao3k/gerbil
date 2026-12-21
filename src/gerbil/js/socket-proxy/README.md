# gerbil-socket-proxy

A page can't open sockets, only WebSockets. With this proxy, the sockets of `:std` work in a
browser too: each connection is a WebSocket to the proxy, which connects to the host.

It only serves users with a token, and only connects to the hosts on its list.

## Start it

```
$ node cli.js token
token for the user:   …
hash for the config:  …
$ node cli.js config.json
```

```json
{
  "users": { "someone": "<hash>" },
  "allow": ["example.com:443", "*.example.com:443", "[2606:4700::1111]:53"],
  "origins": ["https://repl.example.com"]
}
```

| | |
|---|---|
| `users` | The hash of the token of each user. The token itself isn't in the file. |
| `allow` | Hosts and ports. `*.` stands for all the names below a domain, but not for itself, and `host:*` for all ports. A connection to an address needs that address on the list. |
| `origins` | The pages that can use it. Without this, all can that have a token. |
| `private` | `true` to connect when a name on the list has an address that isn't public, such as `localhost`. |
| `connections` | The most for each user at once, 64 by default. |
| `host`, `port` | Where it listens, `127.0.0.1` and 8030 by default. |

It has no TLS itself. Put a web server with TLS before it, so that the token isn't readable on
the way, and because a page from `https:` can only use `wss:`.

## Use it

```js
const gerbil = await createGerbil({
  env: { GERBIL_SOCKET_PROXY: 'wss://proxy.example.com/', GERBIL_SOCKET_TOKEN: token }
});
await gerbil.eval('(import :std/net/http/client)');
await gerbil.eval('(utf8->string (Request-content (http-get "https://example.com/")))');
```

Everybody who can read the page can read a token in it. Ask the user for it, or get it after a
login. With these variables node uses the proxy too.

What doesn't work: servers, UDP, Unix sockets, and TLS with a certificate of the client.

**The proxy can read everything**, also with TLS: it does the TLS to the host, as a browser can't,
and checks the certificate. So only use one that you trust.

## Messages

Binary messages are the data of the connection. The others are JSON:

| from the client | |
|---|---|
| `{ token, host, port }` | the first message. With only the token, it just checks that |
| `{ end: true }` | no more data, but still reads |
| `{ ack: n }` | it has read `n` more bytes. The proxy stops at 1 MB that aren't read |
| `{ tls: { host, minVersion, rejectUnauthorized } }` | start TLS |

| from the proxy | |
|---|---|
| `{ user: "someone" }` | the token is right, for a message without a host |
| `{ open: true }` | the connection is there |
| `{ end: true }` | the host sends no more data |
| `{ tls: true }` | TLS is ready, and what follows is the data in it |
| `{ error: "ECONNREFUSED", message }` | then it closes |

The proxy gets the name of the host, and checks the address when it connects. In Gerbil a name has
an address from 198.18.0.0/15 that means nothing elsewhere.
