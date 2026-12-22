# Signal handlers

## Overview

Arrange for a Gerbil procedure to handle a process signal on Linux and BSD systems. Import [signal constants](signal.md) separately.

A service can use a handler to request a configuration reload. Keep the
registration scoped to the service lifetime so restarting it in the same
process leaves just one handler.

```scheme
(import :std/os/signal-handler)
```

### Scope a handler

```scheme
(import :std/os/signal)
(def (with-reload-handler reload! work)
  (add-signal-handler! SIGHUP reload!)
  (unwind-protect (work)
    (remove-signal-handler! SIGHUP)))
```

Use this pattern when the application owns the signal. Removing the handler does not reinstall a previously registered Gerbil thunk.

## Exports

| Binding | Purpose |
| --- | --- |
| [`add-signal-handler!`](#add-signal-handler) | Install or replace a handler. |
| [`remove-signal-handler!`](#remove-signal-handler) | Remove the registered handler. |

## Reference

### Procedures

#### add-signal-handler!

```scheme def
(def (add-signal-handler! (signo : :fixnum) (thunk : :procedure))
  => :void)
```

The dispatcher calls `thunk` without arguments and logs an exception raised by the thunk. Keep it short. Registration is shared across the process.

#### remove-signal-handler!

```scheme def
(def (remove-signal-handler! (signo : :fixnum))
  => :void)
```

Pass the same signal number as at registration. Removing an unregistered valid signal does nothing.
