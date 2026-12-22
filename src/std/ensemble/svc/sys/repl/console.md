# REPL console

A console connects the session's input and output to the client. Closing the
console releases the streams associated with that interaction.

An expression can print several lines and still return a single value. The
console carries that output while the evaluation protocol reports the result
separately.

```scheme
(import :std/ensemble/svc/sys/repl/console)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`console`](#console) | Keeps the ports and session state of an interactive remote console. |
| [`console-close!`](#console-close) | Close ports and streams before joining, releasing bounded-pipe and network waits. |
| [`console-port`](#console-port) | Return standard input for index 0, output for 1 or error for 2. |
| [`console-start!`](#console-start) | Attach the console to a stream and install a disconnect handler. |
| [`new-console`](#new-console) | Allocate separate pipes for standard input, output and error with the requested capacity. |

See also [REPL service](../repl.md).

## Reference

### Types and templates

#### console

```scheme def
(defclass console
  ((server       : :boolean)
   (stdin        : console-pipe)
   (stdout       : console-pipe)
   (stderr       : console-pipe)
   (stream       :? Stream := #f)
   (error-stream :? Stream := #f)
   (workers      : List := [])
   (closed       : :boolean := #f)
   (stdio-ready  : Completion := (make-completion))
   (stderr-ready : Completion := (make-completion))
   (ready        : Completion := (make-completion)))
  final: #t)
```

Keeps the ports and session state of an interactive remote console.

### Procedures

#### console-close!

```scheme def
(def (console-close! (self : console))
  => :void)
```

Close ports and streams before joining, releasing bounded-pipe and network
waits. Pending admission handlers are woken even if shutdown races
attachment.

#### console-port

```scheme def
(def (console-port (self  : console)
                   (index :~ (one-of 0 1 2) :- :fixnum))
  => :port)
```

Return standard input for index 0, output for 1 or error for 2. On the client, the
input port is writable and both output ports are readable.

#### console-start!

```scheme def
(def (console-start! (self         : console)
                     (stream       : Stream)
                     (stderr?      : :boolean)
                     (disconnected : :procedure))
  => :void)
```

Connect the console pipes to the stream and install the disconnection procedure,
optionally forwarding standard error.

#### new-console

```scheme def
(def (new-console (server   : :boolean)
                  (capacity : :fixnum))
  => console)
```

Allocate separate pipes for standard input, output and error with the requested
capacity. The server and client use opposite ends.
