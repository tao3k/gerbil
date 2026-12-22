# Process signals

## Overview

Send native signals and manage POSIX signal masks. Use [signal handlers](signal-handler.md) to arrange for a Gerbil procedure to run on delivery.

A mask controls which signals a thread can receive. When using a [signal
descriptor](signalfd.md), plan the mask before starting workers so the
intended thread can collect the events.

```scheme
(import :std/os/signal)
```

### Construct a signal set

```scheme
(def signals (make_sigset))
(sigemptyset signals)
(sigaddset signals SIGTERM)
(sigismember signals SIGTERM)   ; => 1
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`SIG_BLOCK`](#sig_block), [`SIG_UNBLOCK`](#sig_block), [`SIG_SETMASK`](#sig_block), [`SIGMAX`](#sig_block) | Masks and signal numbers. |
| [`kill`](#kill) | Send a signal. |
| [`make_sigset`](#make_sigset) | Allocate native storage. |
| [`sigaddset`](#sigaddset) | Add a signal. |
| [`sigdelset`](#sigdelset) | Remove a signal. |
| [`sigemptyset`](#sigemptyset) | Remove all members. |
| [`sigfillset`](#sigfillset) | Include all signals. |
| [`sigismember`](#sigismember) | Test membership. |
| [`sigprocmask`](#sigprocmask) | Inspect or change the signal mask. |

## Reference

### Constants

#### SIG_BLOCK

```scheme def
SIG_BLOCK
SIG_UNBLOCK
SIG_SETMASK
SIGMAX
```

Use `SIG_BLOCK` to add signals to the mask, `SIG_UNBLOCK` to remove them
and `SIG_SETMASK` to replace the mask. Signal numbers vary by platform.
Use the named constants such as `SIGINT` and `SIGTERM` when calling `kill`.

### Procedures

#### kill

```scheme def
(def (kill (pid : :fixnum) (signo : :fixnum))
  => :void)
```

Pass a process ID and a signal number. POSIX process group and special PID semantics apply. Errors raise [OSError](error.md).

#### make_sigset

```scheme def
(def (make_sigset)
  => :foreign)
```

Initialize the result with `sigemptyset` or `sigfillset` before using it as a set.

#### sigaddset

```scheme def
(def (sigaddset (sigset :~ sigset_t? :- :foreign) (signo : :fixnum))
  => :void)
```

Mutates the supplied set.

#### sigdelset

```scheme def
(def (sigdelset (sigset :~ sigset_t? :- :foreign) (signo : :fixnum))
  => :void)
```

Mutates the supplied set.

#### sigemptyset

```scheme def
(def (sigemptyset (sigset :~ sigset_t? :- :foreign))
  => :void)
```

Mutates the supplied set.

#### sigfillset

```scheme def
(def (sigfillset (sigset :~ sigset_t? :- :foreign))
  => :void)
```

Mutates the supplied set.

#### sigismember

```scheme def
(def (sigismember (sigset :~ sigset_t? :- :foreign) (signo : :fixnum))
  => :fixnum)
```

Returns the integer `1` for membership and `0` for absence. Test the integer explicitly because zero is true in Scheme.

#### sigprocmask

```scheme def
(def (sigprocmask (how        :  :fixnum)
                  (sigset     :? :foreign)
                  (old-sigset :? :foreign))
  => :void)
```

Choose `SIG_BLOCK`, `SIG_UNBLOCK` or `SIG_SETMASK`. Pass `#f` for `sigset` to query only, or `#f` for `old-sigset` to discard the previous mask.
