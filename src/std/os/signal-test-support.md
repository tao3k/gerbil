# Signal test fixtures

These fixtures let a test compare the Gerbil signal operations with the
platform's own signal sets and integer limits. For example, a test can
construct a set with `sigemptyset` and `sigaddset` using the constants of the
host running the test.

Application code should import [signals](signal.md) directly.

```scheme
(import :std/os/signal-test-support)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [Signal constants](#signal-constants) | Name the native signals used by the signal fixtures. |
| [`kill`](#kill) | Record the process and signal numbers without sending a signal. |
| [`make_sigset`](#make_sigset) | Allocate native storage for a signal set. |
| [`sigaddset`](#sigaddset) | Include a signal in the supplied set. |
| [`sigdelset`](#sigdelset) | Remove a signal from the supplied set. |
| [`sigemptyset`](#sigemptyset) | Initialize a set to contain no signals. |
| [`sigfillset`](#sigfillset) | Initialize a set with all signals. |
| [`sigismember`](#sigismember) | Test membership of the supplied signal in the set. |
| [`sigprocmask`](#sigprocmask) | Read or change the blocked signal set according to the requested operation. |
| [`stub-calls`](#stub-calls) | Return the number of calls received by the simulated signal sender. |
| [`stub-pid`](#stub-pid) | Return the process identifier from the most recent simulated signal. |
| [`stub-signo`](#stub-signo) | Return the signal number from the most recent simulated signal. |

See also [Operating system interfaces](../os.md).

## Reference

### Constants

#### Signal constants

`INT_MAX`, `INT_MIN`, `SIG_BLOCK`, `SIG_SETMASK`, `SIG_UNBLOCK`, `SIGABRT`,
`SIGALRM`, `SIGBUS`, `SIGCHLD`, `SIGCONT`, `SIGFPE`, `SIGHUP`, `SIGILL`,
`SIGINT`, `SIGIO`, `SIGIOT`, `SIGKILL`, `SIGMAX`, `SIGPIPE`, `SIGPOLL`,
`SIGPROF`, `SIGPWR`, `SIGQUIT`, `SIGRTMAX`, `SIGRTMIN`, `SIGSEGV`,
`SIGSTKFLT`, `SIGSTOP`, `SIGSYS`, `SIGTERM`, `SIGTRAP`, `SIGTSTP`,
`SIGTTIN`, `SIGTTOU`, `SIGURG`, `SIGUSR1`, `SIGUSR2`, `SIGVTALRM`,
`SIGWINCH`, `SIGXCPU`, `SIGXFSZ`.

### Procedures

#### kill

```scheme def
(kill pid signo)
```

Record the process and signal numbers without sending a signal. Process 12345
simulates a missing process.

#### make_sigset

```scheme def
(make_sigset)
```

Allocate native storage for a signal set.

#### sigaddset

```scheme def
(sigaddset sigset signo)
```

Include a signal in the supplied set.

#### sigdelset

```scheme def
(sigdelset sigset signo)
```

Remove a signal from the supplied set.

#### sigemptyset

```scheme def
(sigemptyset sigset)
```

Initialize a set to contain no signals.

#### sigfillset

```scheme def
(sigfillset sigset)
```

Initialize a set with all signals.

#### sigismember

```scheme def
(sigismember sigset signo)
```

Test membership of the supplied signal in the set.

#### sigprocmask

```scheme def
(sigprocmask how sigset old-sigset)
```

Read or change the blocked signal set according to the requested operation.

#### stub-calls

```scheme def
(def (stub-calls)
  => :fixnum)
```

Return the number of calls received by the simulated signal sender.

#### stub-pid

```scheme def
(def (stub-pid)
  => :fixnum)
```

Return the process identifier from the most recent simulated signal.

#### stub-signo

```scheme def
(def (stub-signo)
  => :fixnum)
```

Return the signal number from the most recent simulated signal.
