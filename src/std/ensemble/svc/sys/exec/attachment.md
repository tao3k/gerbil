# Execution attachments

An attachment connects a client to the streams of a running execution. The
attachment has a separate lifetime so the client can detach while the
process continues.

For an interactive command the attachment may carry input as well as output. A
lost terminal connection concerns that attachment. Consult the execution
status to find out how the process ended.

```scheme
(import :std/ensemble/svc/sys/exec/attachment)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`!Disconnected`](#disconnected) | Tells the owner which attachment lost its connection. |
| [`attachment`](#attachment) | Tracks the live streams and workers for one client attached to an execution. |
| [`input-source`](#input-source) | Serialize writes to a process across I/O attachments. |
| [`proto:exec/local`](#protoexeclocal) | Constant `"/sys/exec/local"` |
| [`close-attachment!`](#close-attachment) | Release the streams and workers associated with an attachment. |
| [`close-input-source!`](#close-input-source) | Close the input side that feeds the running program. |
| [`input-thread`](#input-thread) | Copy incoming attachment data to the program's standard input. |
| [`open-attachment!`](#open-attachment) | Connects a client to the execution streams, resuming output at the requested positions. |

See also [Exec service](../exec.md).

## Reference

### Types and templates

#### !Disconnected

```scheme def
(defstruct !Disconnected ((id : :string)) final: #t)
```

Tells the owner which attachment lost its connection.

#### attachment

```scheme def
(defclass attachment
  ((id      : :string)
   (owner   : Peer)
   (input   : input-source)
   (output  : Reader)
   (errors  :? Reader)
   (control : NetworkControl)
   (mutex   :- :mutex := (make-mutex 'exec-attachment))
   (closed  : :boolean := #f)
   (paths   : List := [])
   (streams : List := [])
   (workers : List := []))
  final: #t)
```

Tracks the live streams and workers for one client attached to an execution.

#### input-source

```scheme def
(defclass input-source
  ((mutex   :- :mutex := (make-mutex 'exec-input))
   (ready   :  Completion := (make-completion))
   (stream  :? Stream := #f)
   (closed  :  :boolean := #f))
  final: #t)
```

A single pump serializes writes across attachments. A write already accepted
by the pipe may complete after detach. Only the latest pending stream is
kept.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `attachment-handler` | `StreamHandler` |

### Constants

#### proto:exec/local

```scheme def
(def proto:exec/local "/sys/exec/local")
```

Protocol identifier used for local exec messages.

### Procedures

#### close-attachment!

```scheme def
(def (close-attachment! (io : attachment)))
```

Release the streams and workers associated with an attachment.

#### close-input-source!

```scheme def
(def (close-input-source! (source : input-source)))
```

Close the input side that feeds the running program.

#### input-thread

```scheme def
(def (input-thread (source : input-source) (writer : Writer)))
```

Copy incoming attachment data to the program's standard input.

#### open-attachment!

```scheme def
(def (open-attachment! (control : NetworkControl) (context : CapabilityContext)
                       (client : :string) (expire : :integer) (input : input-source)
                       (out : replay) (err :? replay) (resume :? ExecutionPosition))
  => (Values attachment AttachmentTicket))
```

Connects a client to the execution streams, resuming output at the requested
positions. Returns the live attachment and the ticket the client uses to
open its streams.
