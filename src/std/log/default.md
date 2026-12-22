# The default logger

## Overview

Use the shared `user` source for messages that need no separate component
name. Import [`:std/log`](../log.md) to configure destinations as well.

Start here for a script with a single stream of diagnostics. When two parts of
the program need different verbosity settings, give each a [named
logger](user.md) so one can trace requests while the other stays quiet.

```scheme
(import :std/log/default :std/format)
```

```scheme
(import :std/log/default)
```

### Choosing a form

```scheme
(log.info "received request" path: "/index" bytes: 42)
(log.infof "received %d bytes" 42)
```

Use fields when the destination should be able to inspect values
independently of the message text.

## Exports

| Binding | Purpose |
| --- | --- |
| [`log.criticalf`, `log.errorf`, `log.warnf`, `log.infof`, `log.debugf`, `log.verbosef`](#formatted-messages) | Format a message at the chosen level. |
| [`log.critical`, `log.error`, `log.warn`, `log.info`, `log.debug`, `log.verbose`](#structured-messages) | Emit a message with structured fields. |
| [`default-logger`](#default-logger) | Get the shared logger. |

## Reference

### Macros

#### Formatted messages

```scheme def
(log.infof format-string arg ...)
```

The `f` suffix selects [`format`](../format.md). These forms submit a
record with the formatted message and an empty field list.

#### Structured messages

```scheme def
(log.info message key: value ...)
```

Replace `info` with any [level](level.md) in lowercase. If the level is
enabled, the macro constructs a timestamped record containing the message
and a wrapped association list of fields.

### Procedures

#### default-logger

```scheme def
(def (default-logger) => Logger)
```

The first call obtains the source named `user` with its [configured
threshold](level.md). Subsequent calls reuse it.
