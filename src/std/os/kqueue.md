# Kernel event queues on BSD

Create a kernel event queue and register filters for the descriptors of interest. Event arrays are native objects. Keep their lengths alongside them.

A single descriptor can have separate read and write filters. Inspect both the
identifier and the filter on a returned event to decide which pending
operation can make progress.

```scheme
(import :std/os/kqueue)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`EV_ADD`](#ev_add), [`EV_ENABLE`](#ev_add), [`EV_DISABLE`](#ev_add), [`EV_DELETE`](#ev_add), [`EV_ONESHOT`](#ev_add), [`EV_CLEAR`](#ev_add), [`EV_EOF`](#ev_add), [`EV_ERROR`](#ev_add), [`EVFILT_READ`](#ev_add), [`EVFILT_WRITE`](#ev_add), [`EVFILT_VNODE`](#ev_add), [`EVFILT_PROC`](#ev_add), [`EVFILT_SIGNAL`](#ev_add), [`EVFILT_TIMER`](#ev_add), [`NOTE_WRITE`](#ev_add), [`NOTE_DELETE`](#ev_add), [`NOTE_EXTEND`](#ev_add), [`NOTE_ATTRIB`](#ev_add), [`NOTE_LINK`](#ev_add), [`NOTE_RENAME`](#ev_add), [`NOTE_REVOKE`](#ev_add), [`NOTE_LOWAT`](#ev_add), [`NOTE_EXIT`](#ev_add), [`NOTE_FORK`](#ev_add), [`NOTE_EXEC`](#ev_add) | Select filters and flags. |
| [`kevent`](#kevent) | Submit changes and retrieve events. |
| [`kevent-ident`](#kevent-ident), [`kevent-filter`](#kevent-ident), [`kevent-flags`](#kevent-ident), [`kevent-fflags`](#kevent-ident), [`kevent-data`](#kevent-ident), [`kevent-udata`](#kevent-ident) | Inspect an event. |
| [`kevent-set!`](#kevent-set) | Initialize an event. |
| [`kqueue`](#kqueue) | Create a queue. |
| [`kqueue-close`](#kqueue-close) | Close a queue. |
| [`kqueue-kevent-add`](#kqueue-kevent-add), [`kqueue-kevent-del`](#kqueue-kevent-add), [`kqueue-kevent-disable`](#kqueue-kevent-add) | Change a registration. |
| [`kqueue-poll`](#kqueue-poll) | Poll without waiting. |
| [`make-kevents`](#make-kevents) | Allocate an event array. |
| [`set-kevent-ident!`](#set-kevent-ident), [`set-kevent-filter!`](#set-kevent-ident), [`set-kevent-flags!`](#set-kevent-ident), [`set-kevent-fflags!`](#set-kevent-ident), [`set-kevent-data!`](#set-kevent-ident), [`set-kevent-udata!`](#set-kevent-ident) | Change one event field. |

## Reference

### Constants

#### EV_ADD

```scheme def
EV_ADD
EV_ENABLE
EV_DISABLE
EV_DELETE
EV_ONESHOT
EV_CLEAR
EV_EOF
EV_ERROR
EVFILT_READ
EVFILT_WRITE
EVFILT_VNODE
EVFILT_PROC
EVFILT_SIGNAL
EVFILT_TIMER
NOTE_WRITE
NOTE_DELETE
NOTE_EXTEND
NOTE_ATTRIB
NOTE_LINK
NOTE_RENAME
NOTE_REVOKE
NOTE_LOWAT
NOTE_EXIT
NOTE_FORK
NOTE_EXEC
```

Use `EVFILT_` constants as filters and `EV_` constants as flags. Filter-specific notes belong in the filter flags.

### Procedures

#### kevent

```scheme def
(def (kevent (kq          :~ KQueueDevice? :- OSDevice)
             (changes     :? :foreign)
             (nchanges    :  :fixnum)
             (events      :? :foreign)
             (nevents     :  :fixnum))
  => :fixnum)
```

Pass the change array and its count, followed by the result array, its capacity and the timeout. The result counts events delivered.

#### kevent-ident

```scheme def
(def (kevent-ident (events :~ kevent? :- :foreign) (index : :fixnum))
  => :integer)
(def (kevent-data (events :~ kevent? :- :foreign) (index : :fixnum))
  => :integer)
(def (kevent-fflags (events :~ kevent? :- :foreign) (index : :fixnum))
  => :fixnum)
(def (kevent-filter (events :~ kevent? :- :foreign) (index : :fixnum))
  => :fixnum)
(def (kevent-flags (events :~ kevent? :- :foreign) (index : :fixnum))
  => :fixnum)
(def (kevent-udata (events :~ kevent? :- :foreign) (index : :fixnum))
  => (Maybe :foreign))
```

Pass the event array and index. The user data accessor returns `#f` for a null pointer and takes no ownership of its target.

#### kevent-set!

```scheme def
(def (kevent-set! (events       :~ kevent? :- :foreign)
                  (index        :  :fixnum)
                  ident:        (ident        : :integer)
                  filter:       (filter       : :fixnum)
                  flags:        (flags        : :fixnum := 0)
                  filter-flags: (filter-flags : :fixnum := 0)
                  data:         (data         : :integer := 0)
                  user-data:    (user-data    :? :foreign := #f))
  => :void)
```

Set the identifier, filter, flags and optional data at the given index. Keep any referenced foreign storage alive.

#### kqueue

```scheme def
(def (kqueue)
  => KQueueDevice)
```

Open a new kernel event queue.

#### kqueue-close

```scheme def
(def (kqueue-close (kq :~ KQueueDevice? :- OSDevice))
  => :void)
```

Release the descriptor when monitoring is complete.

#### kqueue-kevent-add

```scheme def
(def (kqueue-kevent-add (kq     :~ KQueueDevice? :- OSDevice)
                        (dev    :~ device-or-fd? :- :t)
                        (filter : :fixnum)
                        (additional-flags : :fixnum := 0)
                        (filter-flags     : :fixnum := 0)
                        (data             : :integer := 0))
  => :void)
(def (kqueue-kevent-del (kq     :~ KQueueDevice? :- OSDevice)
                        (dev    :~ device-or-fd? :- :t)
                        (filter : :fixnum))
  => :void)
(def (kqueue-kevent-disable (kq     :~ KQueueDevice? :- OSDevice)
                            (dev    :~ device-or-fd? :- :t)
                            (filter : :fixnum))
  => :void)
```

Add, remove or disable a filter for a device or file descriptor.

#### kqueue-poll

```scheme def
(def (kqueue-poll (kq :~ KQueueDevice? :- OSDevice)
                  (events :~ kevent? :- :foreign)
                  (nevents : :fixnum))
  => :fixnum)
```

Read up to `nevents` ready events into the supplied array.

#### make-kevents

```scheme def
(def (make-kevents (size :~ kevent-count? :- :fixnum))
  => :foreign)
```

Supply a positive event count. Use indices within the allocated range.

#### set-kevent-ident!

```scheme def
(def (set-kevent-ident! (events :~ kevent? :- :foreign)
                        (index : :fixnum)
                        (value : :integer))
  => :void)
(def (set-kevent-data! (events :~ kevent? :- :foreign)
                       (index : :fixnum)
                       (value : :integer))
  => :void)
(def (set-kevent-fflags! (events :~ kevent? :- :foreign)
                         (index : :fixnum)
                         (value : :fixnum))
  => :void)
(def (set-kevent-filter! (events :~ kevent? :- :foreign)
                         (index : :fixnum)
                         (value : :fixnum))
  => :void)
(def (set-kevent-flags! (events :~ kevent? :- :foreign)
                        (index : :fixnum)
                        (value : :fixnum))
  => :void)
(def (set-kevent-udata! (events :~ kevent? :- :foreign)
                        (index : :fixnum)
                        (value :? :foreign))
  => :void)
```

Supply an event array, index and replacement value. The user data field accepts a foreign pointer or `#f`.
