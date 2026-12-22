# Native time values

The two native clock representations differ in the unit of the fractional
field. A timeval holds microseconds and a timespec holds nanoseconds.

Take care when transferring the fractional field between records. A
microsecond is a thousand nanoseconds. Copying that field unchanged can turn a
short timeout into a much shorter one.

```scheme
(import :std/os/time)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`timespec`](#timespec) | Holds whole seconds and a nanosecond fraction in the operating system's clock representation. |
| [`timeval`](#timeval) | Holds whole seconds and a microsecond fraction in the operating system's clock representation. |
| [`current-system-time-coarse`](#current-system-time-coarse) | Sample the system wall clock and return a `timeval`. |
| [`current-system-time-precise`](#current-system-time-precise) | Sample the real-time clock and return a `timespec`. |
| [`timespec-tv_nsec`](#timespec-tv_nsec) | Return the nanosecond fraction of the timestamp. |
| [`timespec-tv_sec`](#timespec-tv_sec) | Return the whole seconds component of the nanosecond clock reading. |
| [`timeval-tv_sec`](#timeval-tv_sec) | Return the whole seconds component of the microsecond clock reading. |
| [`timeval-tv_usec`](#timeval-tv_usec) | Return the microsecond fraction of the timestamp. |

See also [Operating system interfaces](../os.md).

## Reference

### Types and templates

#### timespec

```scheme def
(defstruct timespec
  ((tv_sec :- :integer) (tv_nsec :- :integer)))
```

Holds whole seconds and a nanosecond fraction in the operating system's clock
representation.

#### timeval

```scheme def
(defstruct timeval ((tv_sec :- :integer) (tv_usec :- :integer)))
```

Holds whole seconds and a microsecond fraction in the operating system's clock
representation.

### Procedures

#### current-system-time-coarse

```scheme def
(def (current-system-time-coarse)
  => timeval)
```

Sample the system wall clock and return a `timeval`.

#### current-system-time-precise

```scheme def
(def (current-system-time-precise)
  => timespec)
```

Sample the real-time clock and return a `timespec`.

#### timespec-tv_nsec

```scheme def
(def (timespec-tv_nsec (ts : timespec))
  => :integer)
```

Return the nanosecond fraction of the timestamp.

#### timespec-tv_sec

```scheme def
(def (timespec-tv_sec (ts : timespec))
  => :integer)
```

Return the whole seconds component of the nanosecond clock reading.

#### timeval-tv_sec

```scheme def
(def (timeval-tv_sec (tv : timeval))
  => :integer)
```

Return the whole seconds component of the microsecond clock reading.

#### timeval-tv_usec

```scheme def
(def (timeval-tv_usec (tv : timeval))
  => :integer)
```

Return the microsecond fraction of the timestamp.
