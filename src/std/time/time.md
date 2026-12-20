# Time Values And Wall-Clock Utilities

`:std/time/time` defines the common time-value hierarchy and Unix wall-clock helpers.

## Exports

| Export | Reference |
| --- | --- |
| `Time` | [Time base](#time) |
| `ExactTime` | [Exact time base](#exacttime) |
| `InexactTime` | [Inexact time value](#inexacttime) |
| `current-time-seconds` | [Whole seconds](#current-time-seconds) |
| `current-time-inexact` | [Current time value](#current-time-inexact) |
| `time-seconds-before?` | [Deadline comparison](#time-seconds-before) |

Generated constructors, predicates and slot accessors are grouped with their types.
These helpers use the system wall clock, which can move when the system clock is adjusted.

## Reference

### Time

Transparent base structure for time values.

### ExactTime

Transparent subtype of Time for exact time representations. Concrete representations
are supplied by other time modules.

### InexactTime

Transparent final subtype of Time containing a `time` flonum slot, expressed as Unix
seconds. `InexactTime` constructs a value from that timestamp.

### current-time-seconds

`(current-time-seconds) => :integer`

Returns the current Unix timestamp rounded down to an exact whole number of seconds.

### current-time-inexact

`(current-time-inexact) => InexactTime`

Returns the current wall-clock timestamp wrapped in an InexactTime value.

### time-seconds-before?

`(time-seconds-before? (seconds : :real)) => :boolean`

Inline predicate that samples the current wall clock and returns true when it is strictly
before `seconds`, an absolute Unix timestamp. The argument may be exact or inexact;
it is not a relative duration. Equality returns false, so
`(not (time-seconds-before? deadline))` treats the deadline as expired at equality.
The comparison preserves subsecond precision and does not allocate a Time value.
