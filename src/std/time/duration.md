# Durations and expiry times

`:std/time/duration` parses elapsed durations and absolute expiry times. Both procedures return real-valued seconds and raise a contract violation for invalid input.

## Exports

| Procedure | Result |
| --- | --- |
| [string->duration](#string-duration) | Elapsed seconds |
| [string->expiry](#string-expiry) | Absolute Unix time in seconds |

## Reference

<a id="string-duration"></a>

### string->duration

`(string->duration text)` accepts a nonnegative decimal number followed by a unit. Supported units are `ns`, `us`, `ms`, `s`, `m`, `h`, and `d`. A day is 86400 seconds. Decimal fractions are exact.

```scheme
(string->duration "250ms")  ; => 1/4
(string->duration "1.5m")   ; => 90
```

<a id="string-expiry"></a>

### string->expiry

`(string->expiry text [base])` accepts a duration, a nonnegative decimal Unix timestamp in seconds, or a UTC date. A duration is relative to `base`, which defaults to the current Unix time. Absolute inputs are independent of the base.

`YYYY-MM-DD` denotes midnight UTC. A date can include a time as `YYYY-MM-DD HH:MM:SS`, `YYYY-MM-DDTHH:MM:SS`, or `YYYY-MM-DDTHH:MM:SSZ`. Invalid calendar dates raise a contract violation.

```scheme
(string->expiry "30s" 1000)       ; => 1030
(string->expiry "250ms" 1000)     ; => 4001/4
(string->expiry "30" 1000)        ; => 30
(string->expiry "1970-01-02")     ; => 86400
```
