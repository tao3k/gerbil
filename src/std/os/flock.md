# Advisory file locking

Use an advisory lock to coordinate processes that share an open file. Every participant must follow the same locking protocol.

A build cache can take an exclusive lock before populating a missing entry.
Once the lock is held, check for the entry again. Another process may have
finished the work while this one waited.

```scheme
(import :std/os/flock)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`LOCK_EX`](#lock_ex), [`LOCK_SH`](#lock_ex), [`LOCK_UN`](#lock_ex) | Select a lock operation. |
| [`flock`](#flock) | Try to acquire or release a lock. |
| [`flock/block`](#flockblock) | Wait for a lock. |
| [`open-file/lock`](#open-filelock) | Open with explicit flags and locking. |
| [`open-input-file/lock`](#open-input-filelock) | Open for reading. |
| [`open-output-file/lock`](#open-output-filelock) | Open for writing. |

## Reference

### Constants

#### LOCK_EX

```scheme def
LOCK_EX
LOCK_SH
LOCK_UN
```

Use `LOCK_EX` for exclusive ownership, `LOCK_SH` for shared access and `LOCK_UN` to unlock.

### Procedures

#### flock

```scheme def
(def (flock (dev : OSDevice) (op : :fixnum))
  => (Maybe :fixnum))
```

Return zero on success or `#f` if the lock would block. Other failures raise an I/O error. Zero is true in a conditional.

#### flock/block

```scheme def
(def (flock/block (dev   : OSDevice)
                  (op    : :fixnum)
                  (timeo : :t := !NoTimeout))
  => :void)
```

Retry cooperatively until the operation succeeds or the timeout expires. A successful call returns no useful value.

#### open-file/lock

```scheme def
(def (open-file/lock (path  : :string)
                     (op    : :fixnum)
                     (timeo : :t := !NoTimeout)
                     direction: (direction : :fixnum)
                     flags:     (flags     : :fixnum)
                     mode:      (mode      : :fixnum))
  => FileDevice)
```

Supply the direction, flags and lock operation. Close the returned file device when finished.

#### open-input-file/lock

```scheme def
(def (open-input-file/lock (path  : :string)
                           (timeo : :t := !NoTimeout)
                           op:    (op    : :fixnum := LOCK_SH)
                           flags: (flags : :fixnum := O_RDONLY))
  => FileDevice)
```

Acquire a shared lock by default. Override `op:` or `flags:` to change this behavior.

#### open-output-file/lock

```scheme def
(def (open-output-file/lock (path  : :string)
                            (timeo : :t := !NoTimeout)
                            op:    (op    : :fixnum := LOCK_EX)
                            flags: (flags : :fixnum := (fxior O_WRONLY O_CREAT))
                            mode:  (mode  : :fixnum := S_IRWXU))
  => FileDevice)
```

Acquire an exclusive lock by default. The default flags create a missing file and do not request truncation.
