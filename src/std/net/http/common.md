# HTTP message framing

The [HTTP client](client.md) and [server](server.md) share the code that
reads and writes HTTP/1.x messages. Both work over
[buffered byte streams](../../io/bio.md). Applications normally use
their request and response interfaces directly.

The start line and headers describe how the body travels. The routines here
let a client reading a response and a server reading a request interpret the
same framing rules.

## Shared modules

- [`:std/net/http/common/ioutil`](common/ioutil.md) parses and
  writes request lines, status lines and headers.
- [`:std/net/http/common/chunked`](common/chunked.md) exposes a
  chunked body as an ordinary `Reader` or `Writer`. Applications reading
  from that view see payload bytes without the chunk lengths.

On a persistent connection, a response can finish while the connection
stays open. `(open-chunked-writer writer #f)` lets the caller close the
chunked body and keep the underlying buffered writer for the next response.
