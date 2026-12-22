# Network REPL

## Overview

Start a REPL inside a running process and connect to it over a socket. The
server listens on the loopback interface by default. From that session you can
inspect state that a separate interpreter cannot see.

The session starts with Gambit evaluation. Call `(gerbil-load-expander!)` at
the prompt when you need Gerbil syntax and module imports.

```scheme
(import :std/net/repl)
```

### Loading the Expander

By default, once connected, the REPL does not load the Gerbil expander but
uses the primitive Gambit eval. This allows the REPL to be embedded in
binaries without the requirement to embed the expander's environment.

If you are debugging during development and thus have the expander environment,
you can load the expander on demand in running executables with:
```
REPL> (gerbil-load-expander!)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`start-repl-server!`](#start-repl-server) | Start a remote REPL. |
| [`stop-repl-server!`](#stop-repl-server) | Stop a remote REPL. |
| [`taint!`](#taint) | Mark a thread as tainted. |
| [`untaint!`](#untaint) | Clear the taint. |

## Reference

### Procedures

#### start-repl-server!

```scheme def
(def (start-repl-server!
      password: (passwd :? :string := #f)
      address: (address : :string := "127.0.0.1:7000"))
  => :thread)
```

Starts a network REPL server.

#### stop-repl-server!

```scheme def
(def (stop-repl-server! (server : :thread))
  => :void)
```

Stops a REPL server

#### taint!

```scheme def
(def (taint! (tgroup :? :thread-group := #f))
  => :t)
```

Redirect the thread group’s REPL ports to the REPL server so the debugger can visit its threads. Return the previous thread group state for `untaint!`. When `tgroup` is `#f`, use the primordial thread group.

#### untaint!

```scheme def
(def (untaint! (tgroup :? :thread-group := #f)
               (state : :t := #f))
  => :void)
```

Restore the state returned by `taint!`. If the thread group has no REPL state, raise `ContextError`. When `tgroup` is `#f`, use the primordial thread group.
