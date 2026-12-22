# Signals as input on Linux

Use a signal descriptor to receive signals through Gerbil I/O. Prepare a signal set and block its signals with [the signal mask operations](signal.md) before reading.

A service already waiting on descriptors can treat a shutdown signal as
another input event. The mask and the descriptor should describe the same set
of signals.

```scheme
(import :std/os/signalfd)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`make-signalfd-siginfo`](#make-signalfd-siginfo) | Allocate a reusable record. |
| [`signalfd`](#signalfd) | Open a signal descriptor. |
| [`signalfd-read`](#signalfd-read) | Read one notification. |
| [`signalfd-reset!`](#signalfd-reset) | Replace the signal set. |
| [`signalfd-siginfo-signo`](#signalfd-siginfo-signo), [`signalfd-siginfo-errno`](#signalfd-siginfo-signo), [`signalfd-siginfo-code`](#signalfd-siginfo-signo), [`signalfd-siginfo-pid`](#signalfd-siginfo-signo), [`signalfd-siginfo-uid`](#signalfd-siginfo-signo), [`signalfd-siginfo-fd`](#signalfd-siginfo-signo), [`signalfd-siginfo-tid`](#signalfd-siginfo-signo), [`signalfd-siginfo-band`](#signalfd-siginfo-signo), [`signalfd-siginfo-overrun`](#signalfd-siginfo-signo), [`signalfd-siginfo-trapno`](#signalfd-siginfo-signo), [`signalfd-siginfo-status`](#signalfd-siginfo-signo), [`signalfd-siginfo-int`](#signalfd-siginfo-signo), [`signalfd-siginfo-ptr`](#signalfd-siginfo-signo), [`signalfd-siginfo-utime`](#signalfd-siginfo-signo), [`signalfd-siginfo-stime`](#signalfd-siginfo-signo), [`signalfd-siginfo-addr`](#signalfd-siginfo-signo) | Read notification fields. |
| [`signalfd?`](#signalfd-1) | Recognize a signal device. |

## Reference

### Procedures

#### make-signalfd-siginfo

```scheme def
(def (make-signalfd-siginfo)
  => signalfd_siginfo)
```

Use this record as the second argument to `signalfd-read`.

#### signalfd

```scheme def
(def (signalfd (sigset :~ sigset_t? :- :foreign))
  => SignalFD)
```

Watch the supplied signal set with a nonblocking, close-on-exec descriptor. Close the device when finished.

#### signalfd-read

```scheme def
(def (signalfd-read (sfd :~ SignalFD? :- OSDevice)
                    (info : signalfd_siginfo := (make-signalfd-siginfo)))
  => signalfd_siginfo)
```

Wait cooperatively for a notification. Passing an existing record reuses its storage and overwrites the previous contents.

#### signalfd-reset!

```scheme def
(def (signalfd-reset! (sfd :~ SignalFD? :- OSDevice)
                      (sigset :~ sigset_t? :- :foreign))
  => :void)
```

Update the set on an open device without allocating another descriptor.

#### signalfd-siginfo-signo

```scheme def
(def-C (signalfd-siginfo-signo (info : signalfd_siginfo))
  => :fixnum)
(def-C (signalfd-siginfo-errno (info : signalfd_siginfo))
  => :fixnum)
(def-C (signalfd-siginfo-code (info : signalfd_siginfo))
  => :fixnum)
(def-C (signalfd-siginfo-pid (info : signalfd_siginfo))
  => :fixnum)
(def-C (signalfd-siginfo-uid (info : signalfd_siginfo))
  => :fixnum)
(def-C (signalfd-siginfo-fd (info : signalfd_siginfo))
  => :fixnum)
(def-C (signalfd-siginfo-tid (info : signalfd_siginfo))
  => :fixnum)
(def-C (signalfd-siginfo-band (info : signalfd_siginfo))
  => :fixnum)
(def-C (signalfd-siginfo-overrun (info : signalfd_siginfo))
  => :fixnum)
(def-C (signalfd-siginfo-trapno (info : signalfd_siginfo))
  => :fixnum)
(def-C (signalfd-siginfo-status (info : signalfd_siginfo))
  => :fixnum)
(def-C (signalfd-siginfo-int (info : signalfd_siginfo))
  => :fixnum)
(def (signalfd-siginfo-signo (info : signalfd_siginfo)) => :fixnum)
(def (signalfd-siginfo-errno (info : signalfd_siginfo)) => :fixnum)
(def (signalfd-siginfo-code (info : signalfd_siginfo)) => :fixnum)
(def (signalfd-siginfo-pid (info : signalfd_siginfo)) => :fixnum)
(def (signalfd-siginfo-uid (info : signalfd_siginfo)) => :fixnum)
(def (signalfd-siginfo-fd (info : signalfd_siginfo)) => :fixnum)
(def (signalfd-siginfo-tid (info : signalfd_siginfo)) => :fixnum)
(def (signalfd-siginfo-band (info : signalfd_siginfo)) => :fixnum)
(def (signalfd-siginfo-overrun (info : signalfd_siginfo)) => :fixnum)
(def (signalfd-siginfo-trapno (info : signalfd_siginfo)) => :fixnum)
(def (signalfd-siginfo-status (info : signalfd_siginfo)) => :fixnum)
(def (signalfd-siginfo-int (info : signalfd_siginfo)) => :fixnum)
(def (signalfd-siginfo-ptr (info : signalfd_siginfo)) => :integer)
(def (signalfd-siginfo-utime (info : signalfd_siginfo)) => :integer)
(def (signalfd-siginfo-stime (info : signalfd_siginfo)) => :integer)
(def (signalfd-siginfo-addr (info : signalfd_siginfo)) => :integer)
```

Each accessor reads one field of the `struct signalfd_siginfo` that
`signalfd-read` filled in. The accessor named `signalfd-siginfo-X` reads the
field `ssi_X`. `signo` is the signal number. `pid` and `uid` identify the
sender, `code` says how the signal was sent, and `status` is the exit status or
signal of a child for `SIGCHLD`. The other fields carry values only for some
signals; see `signalfd(2)`. The first twelve read the field directly as a
fixnum. `ptr`, `utime`, `stime` and `addr` are unsigned 64-bit fields and
return an integer, which can be a bignum. A record that was never read holds
zeros.

#### signalfd?

```scheme def
(def (signalfd? (obj : :t))
  => :boolean)
```

Test whether the value is a signal descriptor created by this module.
