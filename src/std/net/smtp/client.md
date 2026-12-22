# SMTP client sessions

A client session coordinates the command and data phases of a mail
transaction. The connection module supplies its transport.

A mail transaction begins with commands that identify the sender and
recipients. Only after the server accepts the data phase can the client send
the headers and body as message text.

```scheme
(import :std/net/smtp/client)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`client-session`](#client-session) | Send SMTP commands and read replies over a connection. |

See also [SMTP mail submission](../smtp.md).

## Reference

### Types and templates

#### client-session

```scheme def
(defstruct (client-session session) ())
```

Client-side session that sends SMTP commands and receives the server responses
over the current connection.
