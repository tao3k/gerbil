# Agent protocol

The agent and its clients exchange framed requests and replies. The framing
procedures delimit a single exchange and the validation procedures check the
values inside it.

Follow a request in two stages when diagnosing a failed exchange. First check
whether the receiver obtained a complete frame. Then check whether its
contents describe a request the agent understands.

```scheme
(import :std/ensemble/agent/proto)
```

## Exports

| Binding | Description |
| --- | --- |
| [`call-with-agent-frame`](#call-with-agent-frame) | Read one length-prefixed frame and return the result of applying `proc` to its bytes. |
| [`check-agent-directory!`](#check-agent-directory) | Check both ends, including explicit socket paths. |
| [`read-agent-message`](#read-agent-message) | Decode the next JSON frame, check its protocol version and return the body without the version marker. |
| [`write-agent-frame`](#write-agent-frame) | Send the byte vector preceded by its length as a four-byte big-endian integer. |
| [`write-agent-message`](#write-agent-message) | Prefix the message body with the protocol version and send it as a framed JSON value. |

See also [Operator profiles and the local agent](../agent.md).

## Reference

### Procedures

#### call-with-agent-frame

```scheme def
(def (call-with-agent-frame (socket : StreamSocket)
                            (proc   : :procedure))
  => :t)
```

Read one length-prefixed frame and return the result of applying `proc` to its
bytes. The buffer is wiped on exit, so copy any bytes that must outlive the call.

#### check-agent-directory!

```scheme def
(def (check-agent-directory! (path : :string))
  => :void)
```

Check both ends, including explicit socket paths. POSIX user-name obtains
the account for the effective uid. The ancestors must be trusted.

#### read-agent-message

```scheme def
(def (read-agent-message (socket : StreamSocket))
  => List)
```

Decode the next JSON frame, check its protocol version and return the body without
the version marker.

#### write-agent-frame

```scheme def
(def (write-agent-frame (socket : StreamSocket)
                        (bytes  : :u8vector))
  => :void)
```

Send the byte vector preceded by its length as a four-byte big-endian integer.

#### write-agent-message

```scheme def
(def (write-agent-message (socket : StreamSocket)
                          (body   : List))
  => :void)
```

Prefix the message body with the protocol version and send it as a framed JSON
value.
