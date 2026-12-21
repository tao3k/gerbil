<!-- manual -->

## The state of a thread

### thread-state

```scheme def
(thread-state thread)
```

Returns an object that describes what *thread* is doing now. The procedures below tell which of the six states it is, and
return the details.

```scheme
> (thread-state-initialized? (thread-state (make-thread void)))
#t
```

### thread-state-uninitialized? thread-state-initialized?

```scheme def
(thread-state-uninitialized? thread-state)
(thread-state-initialized? thread-state)
```

The thread has been allocated but not initialized, or it has been initialized but not started.

### thread-state-running? thread-state-running-processor

```scheme def
(thread-state-running? thread-state)
(thread-state-running-processor thread-state)
```

The thread is running, on that processor.

### thread-state-waiting? thread-state-waiting-for thread-state-waiting-timeout

```scheme def
(thread-state-waiting? thread-state)
(thread-state-waiting-for thread-state)
(thread-state-waiting-timeout thread-state)
```

The thread is started but not running. `thread-state-waiting-for` returns what it waits for, such as a mutex, a condition
variable or a port, and `#f` if it waits for nothing of the kind. `thread-state-waiting-timeout` returns the time when it
stops waiting, or `#f`.

### thread-state-normally-terminated? thread-state-normally-terminated-result

```scheme def
(thread-state-normally-terminated? thread-state)
(thread-state-normally-terminated-result thread-state)
```

The thread has ended, with that result.

```scheme
> (let (thread (thread-start! (make-thread (lambda () 42))))
    (thread-join! thread)
    (thread-state-normally-terminated-result (thread-state thread)))
42
```

### thread-state-abnormally-terminated? thread-state-abnormally-terminated-reason

```scheme def
(thread-state-abnormally-terminated? thread-state)
(thread-state-abnormally-terminated-reason thread-state)
```

The thread has ended with an exception that nothing caught, or it was terminated. The reason is the exception.

## Controlling threads

### thread-init!

```scheme def
(thread-init! thread thunk [name [thread-group]])
```

Initializes a thread that was allocated without its fields, as an instance of a type that
`define-type-of-thread` defines is, and returns it. `make-thread` does this by itself.

### thread-interrupt!

```scheme def
(thread-interrupt! thread [thunk])
```

Makes *thread* call *thunk* as soon as it can, and then go on with what it was doing. Without *thunk*, the thread handles a
user interrupt, as when `Ctrl-C` is pressed.

### thread-suspend! thread-resume!

```scheme def
(thread-suspend! thread)
(thread-resume! thread)
```

Stop a thread until it is resumed. The source of Gambit says that they are deprecated: use a mutex and a condition variable.

### thread-thread-group

```scheme def
(thread-thread-group thread)
```

Returns the thread group that the thread belongs to.

### top

```scheme def
(top [timeout [thread-group [port]]])
```

Shows the threads of a group and their state on *port*, again each second until *timeout*, which is in seconds from now and
defaults to 10. *thread-group* defaults to the group of the current thread, and *port* to the port of the REPL.

## Thread groups

A thread belongs to a group, and a group can belong to another one. A new thread or group is put into the group of the
current thread, unless another is given.

### make-thread-group thread-group?

```scheme def
(make-thread-group [name [thread-group]])
(thread-group? obj)
```

`make-thread-group` returns a new group in the group *thread-group*. `thread-group?` tells whether *obj* is one.

### thread-group-name thread-group-parent thread-group-specific thread-group-specific-set!

```scheme def
(thread-group-name thread-group)
(thread-group-parent thread-group)
(thread-group-specific thread-group)
(thread-group-specific-set! thread-group obj)
```

The name of the group, the group that it is in or `#f`, and a field for any use.

```scheme
> (thread-group-name (make-thread-group 'workers))
workers
```

### thread-group->thread-list thread-group->thread-vector

```scheme def
(thread-group->thread-list thread-group)
(thread-group->thread-vector thread-group)
```

The threads of the group, without those of the groups in it. A thread is there from when it starts until it ends.

### thread-group->thread-group-list thread-group->thread-group-vector

```scheme def
(thread-group->thread-group-list thread-group)
(thread-group->thread-group-vector thread-group)
```

The groups that are in the group.

### thread-group-suspend! thread-group-resume! thread-group-terminate!

```scheme def
(thread-group-suspend! thread-group)
(thread-group-resume! thread-group)
(thread-group-terminate! thread-group)
```

These do what `thread-suspend!`, `thread-resume!` and `thread-terminate!` do, for all of the threads of the group and of
the groups in it.

## Processors

### current-processor processor? processor-id

```scheme def
(current-processor)
(processor? obj)
(processor-id processor)
```

`current-processor` returns the processor that runs the current thread. `processor?` tells whether *obj* is a processor, and
`processor-id` returns its number, from 0. There is one processor unless Gambit is built for SMP.

```scheme
> (processor? (current-processor))
#t
```

## Exceptions about the state of a thread

### initialized-thread-exception?

```scheme def
(initialized-thread-exception? obj)
(initialized-thread-exception-procedure exc)
(initialized-thread-exception-arguments exc)
```

Raised by `thread-init!` when the thread is initialized already. The procedure and the arguments are those of the call that
raised it.

### uninitialized-thread-exception?

```scheme def
(uninitialized-thread-exception? obj)
(uninitialized-thread-exception-procedure exc)
(uninitialized-thread-exception-arguments exc)
```

Raised when a thread that isn't initialized yet is used.

### inactive-thread-exception?

```scheme def
(inactive-thread-exception? obj)
(inactive-thread-exception-procedure exc)
(inactive-thread-exception-arguments exc)
```

Raised when an operation needs a thread that has started and hasn't ended, and it isn't one.
