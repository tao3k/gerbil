# Time Values And Wall-Clock Utilities

`:std/time/time` defines the common time-value hierarchy and Unix wall-clock helpers.

Use wall-clock time when recording when an event happened. For a timeout that
starts when a request arrives, keep the distinction between an instant and an
[elapsed duration](duration.md) explicit.

```scheme
(import :std/time/time)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`ExactTime`](#exacttime) | Provide the common base for exact time representations. |
| [`InexactTime`](#inexacttime) | Represent a Unix timestamp in floating-point seconds. |
| [`Time`](#time) | Provide the common base for time values. |
| [`current-time-inexact`](#current-time-inexact) | Read the wall clock as an inexact time value. |
| [`current-time-seconds`](#current-time-seconds) | Read the current Unix time in whole seconds. |
| [`time-seconds-before?`](#time-seconds-before) | Test whether the current time precedes an absolute deadline. |

Generated constructors, predicates and slot accessors are grouped with their types.
These helpers use the system wall clock, which can move when the system clock is adjusted.

## Reference

### Types and templates

#### ExactTime

```scheme def
(defstruct (ExactTime Time) ()
  transparent: #t
  acyclic: #t)
```

Transparent subtype of Time for exact time representations. Concrete representations
are supplied by other time modules.

#### InexactTime

```scheme def
(defstruct (InexactTime Time) ((time :- :flonum))
  name: time
  transparent: #t
  acyclic: #t
  final: #t)
```

Transparent final subtype of Time containing a `time` flonum slot, expressed as Unix
seconds. `InexactTime` constructs a value from that timestamp.

#### Time

```scheme def
(defstruct Time ()
  transparent: #t
  acyclic: #t)
```

Transparent base structure for time values.

### Procedures

#### current-time-inexact

```scheme def
(def (current-time-inexact)
  => InexactTime)
```

Returns the current wall-clock timestamp wrapped in an InexactTime value.

#### current-time-seconds

```scheme def
(def (current-time-seconds)
  => :integer)
```

Returns the current Unix timestamp rounded down to an exact whole number of seconds.

#### time-seconds-before?

```scheme def
(definline (time-seconds-before? (seconds : :real))
  => :boolean)
```

Inline predicate that samples the current wall clock and returns true when it is strictly
before `seconds`, an absolute Unix timestamp. The argument may be exact or inexact;
it is not a relative duration. Equality returns false, so
`(not (time-seconds-before? deadline))` treats the deadline as expired at equality.
The comparison preserves subsecond precision and does not allocate a Time value.
