# SMTP commands and replies

The session tracks the connection used for the current conversation.
Commands and their responses must remain in protocol order.

Each command has a corresponding server reply. When diagnosing a rejected
message, track which step failed. A refusal during recipient selection occurs
before the server sees any message content.

```scheme
(import :std/net/smtp/session)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`session`](#session) | Keeps the current SMTP socket and the input and output streams used for the exchange. |
| [`send-command`](#send-command) | Send a single command. |
| [`session-put-socket!`](#session-put-socket) | Install a new stream socket and update the session's I/O wrappers. |
| [`session-read-all`](#session-read-all) | Read a reply as bytes. |
| [`session-read-lines`](#session-read-lines) | Read a multiline reply. |
| [`smtp-check-line`](#smtp-check-line) | Reject an SMTP command line containing an embedded carriage return or line feed. |
| [`smtp-expect`](#smtp-expect) | The status check returns the original, already checked reply. |

See also [SMTP mail submission](../smtp.md).

## Reference

### Types and templates

#### session

```scheme def
(defstruct session
  ((sock   :- StreamSocket)
   (reader :- BufferedReader)
   (writer :- BufferedWriter)
   (this   :- SMTP)))
```

Keeps the current SMTP socket and the input and output streams used for the
exchange.

### Procedures

#### send-command

```scheme def
(def (send-command (self : session)
                   (cmd  : (U :string :u8vector)))
  => :void)
```

See [`send-command`](../smtp.md#send-command) in the SMTP mail submission reference.

#### session-put-socket!

```scheme def
(def (session-put-socket! (self : session) (sock : StreamSocket))
  => :void)
```

Install a new stream socket and update the session's I/O wrappers.

#### session-read-all

```scheme def
(def (session-read-all (self : session))
  => :u8vector)
```

See [`session-read-all`](../smtp.md#session-read-all) in the SMTP mail submission reference.

#### session-read-lines

```scheme def
(def (session-read-lines (self : session))
  => (:- (List :string)))
```

Read through the final status line, independently of TCP packet boundaries.
Only validated substrings enter the fresh list.

See [`session-read-lines`](../smtp.md#session-read-lines) in the SMTP mail submission reference.

#### smtp-check-line

```scheme def
(def (smtp-check-line (text : :string))
  => :void)
```

Reject an SMTP command line containing an embedded carriage return or line feed.

#### smtp-expect

```scheme def
(def (smtp-expect (reply : (List :string))
                  (code  : :string))
  => (:- (List :string)))
```

Return the reply if its first line starts with the expected code. An empty or
unexpected reply raises an I/O error.
