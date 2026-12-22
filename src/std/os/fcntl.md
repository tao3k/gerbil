# File descriptor flags

## Overview

Inspect or add flags to a native file descriptor. Both setters read the current flags and combine them with the supplied mask using bitwise OR. They cannot clear a flag.

Two sets of flags matter when launching a child. Close-on-exec belongs to the
descriptor. Nonblocking I/O belongs to the open file description and is
visible through duplicated descriptors.

```scheme
(import :std/os/fcntl)
```

### Inspect standard output

```scheme
(fixnum? (fcntl-getfd 1))   ; => #t
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`FD_CLOEXEC`](#fd_cloexec), [`O_NONBLOCK`](#fd_cloexec) | Identify flags. |
| [`fcntl-getfd`](#fcntl-getfd) | Read descriptor flags. |
| [`fcntl-getfl`](#fcntl-getfl) | Read file status flags. |
| [`fcntl-setfd!`](#fcntl-setfd) | Add descriptor flags. |
| [`fcntl-setfl!`](#fcntl-setfl) | Add file status flags. |

## Reference

### Constants

#### FD_CLOEXEC

```scheme def
FD_CLOEXEC
O_NONBLOCK
```

Pass `FD_CLOEXEC` to `fcntl-setfd!` to close the descriptor on exec.
Pass `O_NONBLOCK` to `fcntl-setfl!` to enable nonblocking I/O.
On the JavaScript target the accessors return zero and setters have no effect.

### Procedures

#### fcntl-getfd

```scheme def
(def (fcntl-getfd (fd : :fixnum))
  => :fixnum)
```

Returns the `F_GETFD` mask for this descriptor.

#### fcntl-getfl

```scheme def
(def (fcntl-getfl (fd : :fixnum))
  => :fixnum)
```

Returns the `F_GETFL` bit mask of the open file description.

#### fcntl-setfd!

```scheme def
(def (fcntl-setfd! (fd : :fixnum) (flags : :fixnum))
  => :void)
```

Set `FD_CLOEXEC` to close the descriptor when the process executes another program.

#### fcntl-setfl!

```scheme def
(def (fcntl-setfl! (fd : :fixnum) (flags : :fixnum))
  => :void)
```

For example, `O_NONBLOCK` enables nonblocking I/O. Descriptors referring to the same open file description share status flags.
