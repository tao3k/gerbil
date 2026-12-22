# Dates and timestamps

Convert between seconds and calendar fields, parse a date string or format a
date for output. Use the date accessors to retrieve individual fields.

A timestamp identifies an instant. Its calendar date depends on the time zone,
especially near midnight. Decide which zone owns the date before grouping
events by day.

```scheme
(import :std/time/date)
```

## Exports

| Binding | Description |
| --- | --- |
| [`Date`](#date) | Calendar fields as returned by `seconds->date`. Use `Date?` to recognize a date. |
| [`current-date`](#current-date) | Return the current UTC date and time. |
| [`date->seconds`](#date-seconds) | Interpret the calendar fields as UTC and return seconds since the Unix epoch. |
| [`date->string`](#date-string) | Format the calendar fields using `strftime` directives. |
| [`Date-hour`](#date-hour) | Return the hour of the day on a 24-hour clock. |
| [`Date-isdst`](#date-isdst) | Return the daylight saving flag. |
| [`Date-mday`](#date-mday) | Return the day of the month, starting at one. |
| [`Date-min`](#date-min) | Return the minute within the hour. |
| [`Date-mon`](#date-mon) | Return the zero-based month, with January equal to 0. |
| [`Date-sec`](#date-sec) | Read the seconds field of a calendar date. |
| [`Date-wday`](#date-wday) | Return the day of the week, with Sunday equal to 0. |
| [`Date-yday`](#date-yday) | Return the zero-based day of the year, with January 1 equal to 0. |
| [`Date-year`](#date-year) | Return years since 1900. |
| [`seconds->date`](#seconds-date) | Break epoch seconds into UTC calendar fields. |
| [`string->date`](#string-date) | Parse a date using the supplied format. |

See also [Time, dates and deadlines](../time.md).

## Reference

### Types and templates

#### Date

```scheme def
(deftype Date tm)
```

Calendar fields as returned by `seconds->date`. Use `Date?` to recognize a
date.

### Procedures

#### current-date

```scheme def
(def (current-date)
  => Date)
```

Return the current UTC date and time.

#### date->seconds

```scheme def
(def (date->seconds (d : Date))
  => :integer)
```

Interpret the calendar fields as UTC and return seconds since the Unix epoch.

#### date->string

```scheme def
(def (date->string (d : Date) (fmt : :string := "%Y-%m-%d %H:%M:%S"))
  => :string)
```

Format the calendar fields using `strftime` directives. The default yields a date
and a 24-hour time down to seconds.

#### Date-hour

```scheme def
(def (Date-hour (d : Date))
  => :integer)
```

Return the hour of the day on a 24-hour clock.

#### Date-isdst

```scheme def
(def (Date-isdst (d : Date))
  => :integer)
```

Return the daylight saving flag. A negative value means unknown, zero means
inactive and a positive value means active.

#### Date-mday

```scheme def
(def (Date-mday (d : Date))
  => :integer)
```

Return the day of the month, starting at one.

#### Date-min

```scheme def
(def (Date-min (d : Date))
  => :integer)
```

Return the minute within the hour.

#### Date-mon

```scheme def
(def (Date-mon (d : Date))
  => :integer)
```

Return the zero-based month, with January equal to 0.

#### Date-sec

```scheme def
(def (Date-sec (d : Date))
  => :integer)
```

Return the seconds field within the minute.

#### Date-wday

```scheme def
(def (Date-wday (d : Date))
  => :integer)
```

Return the day of the week, with Sunday equal to 0.

#### Date-yday

```scheme def
(def (Date-yday (d : Date))
  => :integer)
```

Return the zero-based day of the year, with January 1 equal to 0.

#### Date-year

```scheme def
(def (Date-year (d : Date))
  => :integer)
```

Return years since 1900. Add 1900 to obtain the calendar year.

#### seconds->date

```scheme def
(def (seconds->date (s : :integer))
  => Date)
```

Break epoch seconds into UTC calendar fields.

#### string->date

```scheme def
(def (string->date (str : :string) (fmt : :string := "%Y-%m-%d %H:%M:%S"))
  => Date)
```

Parse a date using the supplied format. A mismatch or any trailing input raises an
argument error.
