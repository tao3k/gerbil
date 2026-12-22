# SMTP interface

The SMTP contract separates mail submission from the transport and session
state of an individual client.

Code that already has an `SMTP` session can concentrate on the envelope and
message. The caller decides how to establish the connection and when to finish
the conversation.

```scheme
(import :std/net/smtp/interface)
```

## Exports

| Binding | Description |
| --- | --- |
| [`SMTP`](#smtp) | Exchange SMTP commands and replies. |

See also [SMTP mail submission](../smtp.md).

## Reference

### Types and templates

#### SMTP

```scheme def
(interface (SMTP Socket)
  (send-mail (return-path  : :string)
             (forward-path : (U :string (List :string))) . data)
  => (List :string)
  (send-command (cmd : (U :string :u8vector))) => :void
  (read-all) => :u8vector
  (read-lines) => (List :string)
  (keywords) => (List :string)
  (socket) => StreamSocket
  (reader) => BufferedReader
  (writer) => BufferedWriter
  (EHLO (domain-or-address : :string)) => (List :string)
  (HELO (domain : :string)) => (List :string)
  (MAIL (from : :string)) => (List :string)
  (RCPT (to : :string)) => (List :string)
  (DATA) => (List :string)
  (RSET) => (List :string)
  (NOOP (str : :string := "")) => (List :string)
  (QUIT) => (List :string)
  (VRFY (address : :string)) => (List :string)
  (STARTTLS) => (List :string))
```

See [`SMTP`](../smtp.md#smtp) in the SMTP mail submission reference.
