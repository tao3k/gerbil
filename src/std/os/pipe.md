# Pipes

A pipe carries bytes from a write end to a read end. By default both
ends are Gerbil [devices](device.md). You can request a native file
descriptor for either end when passing it to a child process or C code.

Close unused copies of the write end after launching a child. A reader waiting
for end of input will keep waiting as long as any process holds a write end
open.

```scheme
(import :std/os/pipe)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`pipe`](#pipe) | Open a pipe and return the read and write ends. |

## Reference

### Procedures

#### pipe

```scheme def
(def (pipe (direction : :symbol := 'inout)
           (closeonexec : :boolean := #t))
  => (:- (Values (U FileDevice :fixnum) (U FileDevice :fixnum))))
```

Returns the read end first and the write end second. `direction` selects
which ends Gerbil wraps as nonblocking devices.

| `direction` | Read end | Write end |
| --- | --- | --- |
| `'inout` (default) | `FileDevice` | `FileDevice` |
| `'in` | `FileDevice` | File descriptor |
| `'out` | File descriptor | `FileDevice` |
| `'none` | File descriptor | File descriptor |

Bare descriptors remain blocking. With `closeonexec` true (the default),
both descriptors close on a successful `exec`, including those wrapped
in a device.
