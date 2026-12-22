# HTTP request logging

This module formats a completed request for the server's logging
destination. The server configuration selects the destination.

A completed request gives the logger both the original request information and
the outcome. Keep this access log separate from diagnostics a handler emits
while processing a request.

```scheme
(import :std/net/http/server/log)
```

## Exports

| Binding | Description |
| --- | --- |
| [`write-request-log`](#write-request-log) | Format a request log record on the buffered writer and return the byte count. |

See also [HTTP server](../server.md).

## Reference

### Procedures

#### write-request-log

```scheme def
(def (write-request-log (writer : BufferedWriter)
                        (record : Record))
  => :fixnum)
```

Format a request log record on the buffered writer and return the byte count.
