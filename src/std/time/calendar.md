# Calendar arithmetic

The calendar module supplies Scheme implementations of broken-down time
operations on targets without libc. It works on field vectors shared with
the date module.

The broken-down representation exposes calendar fields individually. It lets a
formatter ask for the month or day of the week without first constructing and
parsing a complete date string.

```scheme
(import :std/time/calendar)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`gmtime!`](#gmtime) | Fill the supplied calendar fields with the UTC date and time for the given epoch seconds. |
| [`make-tm-fields`](#make-tm-fields) | Allocate the calendar field vector used by the portable time routines. |
| [`strftime`](#strftime) | Render calendar fields according to the conversion directives in the format string. |
| [`strptime!`](#strptime) | Parse into the supplied field vector and return the position after the match, or `#f` on failure. |
| [`timegm`](#timegm) | Like in C, fields that are out of range count on, and tm gets the normal ones. |

See also [Time, dates and deadlines](../time.md).

## Reference

### Procedures

#### gmtime!

```scheme def
(def (gmtime! seconds tm))
```

Fill the supplied calendar fields with the UTC date and time for the given epoch
seconds.

#### make-tm-fields

```scheme def
(def (make-tm-fields))
```

Allocate the calendar field vector used by the portable time routines.

#### strftime

```scheme def
(def (strftime fmt tm))
```

Render calendar fields according to the conversion directives in the format
string.

#### strptime!

```scheme def
(def (strptime! str fmt tm))
```

Parse into the supplied field vector and return the position after the match, or
`#f` on failure.

#### timegm

```scheme def
(def (timegm tm))
```

Interpret the calendar fields as UTC and return seconds since the Unix epoch.
