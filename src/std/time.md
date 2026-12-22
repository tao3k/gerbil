# Time, dates and deadlines

A duration measures elapsed time. A timestamp identifies an instant.
A timeout can specify how long to wait or when to stop waiting. When a
single operation retries or performs several reads, passing one absolute
deadline keeps each step from restarting the original allowance.

## Modules

| Import | Use it to |
| --- | --- |
| [`:std/time/time`](time/time.md) | Represent time and compare wall-clock timestamps. |
| [`:std/time/precise`](time/precise.md) | Read native system clocks with microsecond or nanosecond fields. |
| [`:std/time/date`](time/date.md) | Convert between calendar dates, seconds and formatted strings. |
| [`:std/time/duration`](time/duration.md) | Parse a duration or expiry time. |
| [`:std/time/timeout`](time/timeout.md) | Specify time limits for I/O and synchronization. |
| [`:std/time/serde`](time/serde.md) | Register deserialization contracts for times and timeouts. |
| [`:std/time/calendar`](time/calendar.md) | Implement calendar conversions in UTC on targets without libc. |
