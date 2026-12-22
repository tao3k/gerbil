# Subsecond timestamps

CoarseTime uses a timeval with microsecond fields. PreciseTime uses a
timespec with nanosecond fields. Both implement the ExactTime representation
used by the time library.

Choose the representation that matches the native interface. The number of
digits a timestamp can hold describes its resolution as a value. The clock
supplying it may advance in larger steps.

```scheme
(import :std/time/precise)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`CoarseTime`](#coarsetime) | Represents a wall clock sample as whole seconds and a microsecond fraction. |
| [`PreciseTime`](#precisetime) | Represents a wall clock sample as whole seconds and a nanosecond fraction. |
| [`CoarseTime-seconds`](#coarsetime-seconds) | Return the whole seconds component of a coarse timestamp. |
| [`CoarseTime-useconds`](#coarsetime-useconds) | Return the fractional component in microseconds. |
| [`current-time-coarse`](#current-time-coarse) | Sample the wall clock in the coarse representation. |
| [`current-time-precise`](#current-time-precise) | Sample the wall clock in the nanosecond representation. |
| [`PreciseTime-nseconds`](#precisetime-nseconds) | Return the fractional component in nanoseconds. |
| [`PreciseTime-seconds`](#precisetime-seconds) | Return the whole seconds component of a precise timestamp. |

See also [Time, dates and deadlines](../time.md).

## Reference

### Types and templates

#### CoarseTime

```scheme def
(defstruct (CoarseTime ExactTime) ((time :- timeval))
  name: time
  transparent: #t
  acyclic: #t
  final: #t)
```

Represents a wall clock sample as whole seconds and a microsecond fraction.

#### PreciseTime

```scheme def
(defstruct (PreciseTime ExactTime) ((time :- timespec))
  name: time
  transparent: #t
  acyclic: #t
  final: #t)
```

Represents a wall clock sample as whole seconds and a nanosecond fraction.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| [`CoarseTime`](#coarsetime) | `AbsTimeout` |
| [`PreciseTime`](#precisetime) | `AbsTimeout` |

### Procedures

#### CoarseTime-seconds

```scheme def
(definline (CoarseTime-seconds (t : CoarseTime))
  => :integer)
```

Return the whole seconds component of a coarse timestamp.

#### CoarseTime-useconds

```scheme def
(definline (CoarseTime-useconds (t : CoarseTime))
  => :integer)
```

Return the fractional component in microseconds.

#### current-time-coarse

```scheme def
(def (current-time-coarse)
  => CoarseTime)
```

Sample the wall clock in the coarse representation.

#### current-time-precise

```scheme def
(def (current-time-precise)
  => PreciseTime)
```

Sample the wall clock in the nanosecond representation.

#### PreciseTime-nseconds

```scheme def
(definline (PreciseTime-nseconds (t : PreciseTime))
  => :integer)
```

Return the fractional component in nanoseconds.

#### PreciseTime-seconds

```scheme def
(definline (PreciseTime-seconds (t : PreciseTime))
  => :integer)
```

Return the whole seconds component of a precise timestamp.
