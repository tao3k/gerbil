<!-- © Gerbil contributors -->
# Logging Macros

## Overview

`:std/log/macros` defines exception logging and generators for level-filtered
logging macros. These exports are also available through `:std/log` and
`:std/log/api`.

A component can define its logging vocabulary alongside its logger. Calls then
name the severity directly, and the same source name and filtering policy
apply throughout the component.

```scheme
(import :std/log/macros)
```

### Error Handling

Use `log-errors` when a body failure should be reported rather than propagated.
Successful evaluation preserves the body's results, including zero or multiple
values. A handled exception produces void, not the logger's result.

The logger remains in operator position in the expansion. It can therefore be
a macro, such as a generated `log.error`, or a procedure accepting a message
and the `exception:` keyword. A disabled generated logging macro skips
`exception->string` entirely. Procedure loggers receive eagerly evaluated
arguments and cannot provide that formatting laziness by filtering internally.

`log-errors` is not a guarantee against failure: exceptions from formatting or
logging propagate to the caller. For critical cleanup where even reporting
failure must be suppressed, wrap the whole `log-errors` form in `ignore-errors`
from `:std/error`. Neither macro retries the body or logger. Any cleanup that
must proceed after a failed step should be outside that step's protected body.

### Example

This example captures a report without creating a logger or background thread:

```scheme
(import :std/log)

(def captured #f)
(defrule (capture message exception: detail)
  (set! captured [message detail]))

(log-errors capture (values 1 2)) ; returns two values; no report
(log-errors capture (raise #f))  ; returns void; captured holds the report
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`deflogf`](#deflogf) | Generate a format-string logging macro. |
| [`deflogger-macros`](#deflogger-macros) | Generate all standard logging macros for a logger. |
| [`deflogr`](#deflogr) | Generate a structured-record logging macro. |
| [`log-errors`](#log-errors) | Catch body exceptions and log their formatted details. |

## Reference

### Macros

#### deflogf

```scheme def
(deflogf id level source get-level log-it)
```

Use the generated macro as `(id format-string arg ...)`.

Define a format-string logging macro with the same threshold, source, and
emission conventions as `deflogr`. When enabled, use `:std/format`'s `format`
to construct the record's message and `wanull` for its empty structured data.
The format string and all arguments are evaluated only when the level is
enabled. Formatting and emission failures propagate. The result is that of
`log-it` when enabled, or void when disabled.

#### deflogger-macros

```scheme def
(deflogger-macros id name)
```

`id` is an identifier and `name` is a literal string identifying the source.
Generate `id.critical`, `id.error`, `id.warn`, `id.info`, `id.debug`, and
`id.verbose`, plus their format-string variants with an `f` suffix.

The caller must supply `id.level`, callable with no arguments to return the
current fixnum threshold, and `id.log`, callable with one `Record` to emit it.
Those bindings may themselves be macros. This form defines only the logging
macros; it does not create a logger, register a source, or start a thread.
`:std/log`'s `deflogger` uses this generator after defining those bindings.

#### deflogr

```scheme def
(deflogr id level source get-level log-it)
```

Use the generated macro as `(id message key value ...)`.

Define a structured-record logging macro named `id`. It evaluates the fixnum
comparison `(fx<= level (get-level))`. When enabled, it constructs a `Record`
with the current coarse timestamp, `level`, quoted `source`, `message`, and
the key/value pairs collected with `wacollect`, then passes it to `log-it`.
Use a literal string for `source` and a string-valued expression for `message`.
Keys and values must occur in pairs; keywords such as `exception:` are ordinary
keys in the resulting wrapped associative list.

`get-level` is called with no arguments; `log-it` is called with the record.
Both remain in operator position and may be macros. When disabled, no record
is constructed, and the message, keys, values, and `log-it` are not evaluated.
When enabled, the result is that of `log-it`; when disabled, the result is void.
Level checks, record construction, and emission failures propagate.

#### log-errors

```scheme def
(log-errors logf body ...)
```

Evaluate `body ...` in order under an exception catcher. On success, forward
the final expression's exact results without evaluating `logf`. Catch any
raised value, including `#f`, and invoke:

```text
(logf "unhandled exception" exception: (exception->string e))
```

After the logger returns, discard its results and return void. The logger
invocation is outside the body catcher: errors evaluating the logger,
formatting the exception, or logging are not caught again. The body is not
retried and expressions after a raise are not evaluated.

`logf` must accept the structured logging call above. Use the record-style
macros produced by `deflogr` (such as `log.error`), not the format-string
macros produced by `deflogf` (such as `log.errorf`). Keeping `logf` as syntax,
rather than binding it as a procedure, preserves disabled-level laziness.
