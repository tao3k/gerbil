# Named loggers

## Overview

Use a stable source name to make a component independently configurable.
Loggers are shared by name across the process.

A useful name identifies the part of the application that emitted the record,
such as a scheduler or a database client. Put information that changes on
every request in the record itself.

```scheme
(import :std/log/user)
```

### Defining a source

```scheme
(import :std/log/level :std/log/interface :std/format)
(deflogger jobs name: "/worker/jobs" level: WARN)
(jobs.level)     ; => 1
(jobs.info "job finished" id: 12)
(jobs.debugf "finished job %d" 12)
```

Both messages are filtered at this threshold. See [logging](../log.md)
for installing a destination and choosing levels.

## Exports

| Binding | Purpose |
| --- | --- |
| [`UserLogger`](#userlogger) | Send records to the system thread. |
| [`UserLoggerDecorator`](#userloggerdecorator) | Represent a decorated logger. |
| [`deflogger`](#deflogger) | Define a logger and its logging forms. |
| [`decorate-logger`](#decorate-logger) | Transform records. |
| [`get-logger`](#get-logger) | Look up a source by name. |

## Reference

### Types and templates

#### UserLogger

```scheme def
(defstruct (UserLogger BasicLogger)
  ((system   :- :thread)))
```

A `BasicLogger` carrying the dispatch thread. Normally created by `get-logger`.

#### UserLoggerDecorator

```scheme def
(defstruct UserLoggerDecorator
  ((base     ::- Logger)
   (decorate :-  :procedure)))
```

The decorator and underlying logger are stored together. Use `decorate-logger` to obtain the interface.

### Implemented interfaces

[`UserLogger`](#userlogger) and [`UserLoggerDecorator`](#userloggerdecorator)
both implement [`Logger`](interface.md#logger). A procedure accepting a
`Logger` can use either one.

### Macros

#### deflogger

```scheme def
(deflogger id name: "source" level: level)
```

Use a literal string for `name:`. The level defaults to `user-log-level` for this name. The macro defines `id.level`, `id.log` and the level-specific logging macros. The optional `decorate: (base decorator)` form wraps an existing logger.

### Procedures

#### decorate-logger

```scheme def
(def (decorate-logger (base : Logger) (decorator : :procedure))
  => Logger)
```

Call `decorator` on each record and log its result through `base`. The wrapper shares the base name and threshold.

#### get-logger

```scheme def
(def (get-logger (source : :string) (level : :fixnum))
  => Logger)
```

Create a logger with the supplied level on the first request. Later requests reuse the existing logger and its level.
