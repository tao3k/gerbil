# Native memory measurement

The platform helper obtains the amount of available memory used by the
operating system interface. Use the portable memory module when choosing a
resource budget.

Native systems expose different categories of reclaimable memory. Start here
when investigating a platform estimate, and use [the public API](memory.md)
when sizing an application cache.

```scheme
(import :std/os/memory-native)
```

## Exports

| Binding | Description |
| --- | --- |
| [`native-available-memory`](#native-available-memory) | Return the available memory in bytes. |

See also [Operating system interfaces](../os.md).

## Reference

### Procedures

#### native-available-memory

```scheme def
(def (native-available-memory)
  => :integer)
```

The C boundary returns bytes or negative errno, never a truncated fixnum.
do-syscall64 retries EINTR and preserves OS failures as OSError.
