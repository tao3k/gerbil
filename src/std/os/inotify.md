# File notifications on Linux

Use a single inotify device to watch multiple filesystem paths. Each watch has a numeric descriptor that appears on subsequent events.

Keep a mapping from watch descriptors to directories. When an event arrives
for a name inside a watched directory, that mapping lets the consumer
reconstruct the path.

```scheme
(import :std/os/inotify)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`InotifyDevice`](#inotifydevice) | Own a notification descriptor. |
| [`InotifyEvent`](#inotifyevent) | Inspect a notification. |
| [`IN_ACCESS`](#in_access), [`IN_ATTRIB`](#in_access), [`IN_CLOSE_WRITE`](#in_access), [`IN_CLOSE_NOWRITE`](#in_access), [`IN_CREATE`](#in_access), [`IN_DELETE`](#in_access), [`IN_DELETE_SELF`](#in_access), [`IN_MODIFY`](#in_access), [`IN_MOVE_SELF`](#in_access), [`IN_MOVED_FROM`](#in_access), [`IN_MOVED_TO`](#in_access), [`IN_OPEN`](#in_access), [`IN_ALL_EVENTS`](#in_access), [`IN_MOVE`](#in_access), [`IN_CLOSE`](#in_access), [`IN_DONT_FOLLOW`](#in_access), [`IN_EXCL_UNLINK`](#in_access), [`IN_MASK_ADD`](#in_access), [`IN_ONESHOT`](#in_access), [`IN_ONLYDIR`](#in_access), [`IN_IGNORED`](#in_access), [`IN_ISDIR`](#in_access), [`IN_Q_OVERFLOW`](#in_access), [`IN_UNMOUNT`](#in_access) | Select events and inspect results. |
| [`inotify`](#inotify) | Read available events. |
| [`inotify-add-watch`](#inotify-add-watch) | Watch a path. |
| [`inotify-init`](#inotify-init) | Create a notification device. |
| [`inotify-rm-watch`](#inotify-rm-watch) | Remove a watch. |

## Reference

### Types and templates

#### InotifyDevice

```scheme def
(defstruct (InotifyDevice OSDevice) ()
  final: #t)
```

`inotify-init` opens this device. Close it once the watches are no longer needed.

#### InotifyEvent

```scheme def
(defstruct InotifyEvent
  ((wd     :- :fixnum)
   (mask   :- :fixnum)
   (cookie :- :fixnum)
   (name   :- :t))
  transparent: #t
  final: #t)
```

`wd` identifies the watch, `mask` contains the event bits, `cookie` pairs related moves, and `name` identifies an entry when present.

### Constants

#### IN_ACCESS

```scheme def
IN_ACCESS
IN_ATTRIB
IN_CLOSE_WRITE
IN_CLOSE_NOWRITE
IN_CREATE
IN_DELETE
IN_DELETE_SELF
IN_MODIFY
IN_MOVE_SELF
IN_MOVED_FROM
IN_MOVED_TO
IN_OPEN
IN_ALL_EVENTS
IN_MOVE
IN_CLOSE
IN_DONT_FOLLOW
IN_EXCL_UNLINK
IN_MASK_ADD
IN_ONESHOT
IN_ONLYDIR
IN_IGNORED
IN_ISDIR
IN_Q_OVERFLOW
IN_UNMOUNT
```

Combine mask bits with `bitwise-ior`. Test returned events for `IN_Q_OVERFLOW` before relying on a complete event history.

### Procedures

#### inotify

```scheme def
(def (inotify (in : InotifyDevice) (timeo : :t := #f))
  => (Maybe List))
```

Return a list of events, or `#f` on timeout. The default waits without a deadline. An empty list is distinct from a timeout. Device errors raise exceptions.

#### inotify-add-watch

```scheme def
(def (inotify-add-watch (in   : InotifyDevice)
                        (path : :string)
                        (mask : :fixnum))
  => :fixnum)
```

Supply a device, path and event mask. Keep the returned watch descriptor to identify events or remove the watch.

#### inotify-init

```scheme def
(def (inotify-init)
  => InotifyDevice)
```

Open an inotify descriptor for use with Gerbil I/O.

#### inotify-rm-watch

```scheme def
(def (inotify-rm-watch (in : InotifyDevice) (wd : :fixnum))
  => :fixnum)
```

Remove the watch identified by `wd` from the device.
