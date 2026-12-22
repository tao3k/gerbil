# Durations and expiry times

`:std/time/duration` parses elapsed durations and absolute expiry times. Both procedures return real-valued seconds and raise a contract violation for invalid input.

Use `string->duration` for a retry interval and `string->expiry` for a
deadline. Compute the deadline once if several attempts have to share the same
time budget.

```scheme
(import :std/time/duration)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`string->duration`](#string-duration) | Parse a duration into elapsed seconds. |
| [`string->expiry`](#string-expiry) | Convert an expiry to absolute Unix time in seconds. |

## Reference

### Procedures

#### string->duration

```scheme def
(def (string->duration (str : :string))
  => (:- :real))
```

`string->duration` accepts a nonnegative decimal number followed by a unit. Supported units are `ns`, `us`, `ms`, `s`, `m`, `h`, and `d`. A day is 86400 seconds. Decimal fractions are exact.

```scheme def
(string->duration "250ms")  ; => 1/4
(string->duration "1.5m")   ; => 90
```

#### string->expiry

```scheme def
(def (string->expiry (str  : :string)
                     (base : :real := (##current-time-point)))
  => (:- :real))
```

`string->expiry` accepts a duration, a nonnegative decimal Unix timestamp in seconds, or a UTC date. A duration is relative to `base`, which defaults to the current Unix time. Absolute inputs are independent of the base.

`YYYY-MM-DD` denotes midnight UTC. A date can include a time as `YYYY-MM-DD HH:MM:SS`, `YYYY-MM-DDTHH:MM:SS`, or `YYYY-MM-DDTHH:MM:SSZ`. Invalid calendar dates raise a contract violation.

```scheme def
(string->expiry "30s" 1000)       ; => 1030
(string->expiry "250ms" 1000)     ; => 4001/4
(string->expiry "30" 1000)        ; => 30
(string->expiry "1970-01-02")     ; => 86400
```
