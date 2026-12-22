<!-- manual -->

## Showing exceptions and environments

### display-exception display-exception-in-context

```scheme def
(display-exception exc [port])
(display-exception-in-context exc cont [port])
```

These show the message for an exception, as the REPL does. *port* defaults to the current error port. `display-exception-in-context` also shows where it happened, from
the continuation *cont*.

### display-procedure-environment display-continuation-environment display-continuation-dynamic-environment

```scheme def
(display-procedure-environment proc [port])
(display-continuation-environment cont [port])
(display-continuation-dynamic-environment cont [port])
```

These show the variables that a procedure or a continuation has access to, with their values, or the parameters of the dynamic
environment of a continuation. They need the environments in the code, which interpreted code has.

## Interrupts

### current-user-interrupt-handler default-user-interrupt-handler defer-user-interrupts

```scheme def
(current-user-interrupt-handler [handler])
(default-user-interrupt-handler)
(defer-user-interrupts)
```

`current-user-interrupt-handler` is a parameter: the procedure without parameters that is called for a user interrupt, such as
when `Ctrl-C` is pressed. `default-user-interrupt-handler` is the one that starts a nested REPL. `defer-user-interrupts` only
remembers the interrupt; when another handler is set, that one is called for it.

### poll-point

```scheme def
(poll-point)
```

Handles the interrupts that are pending, such as those that switch threads. The compiler puts these points into the code by
itself, unless it is told not to.

### dead-end

```scheme def
(dead-end)
```

Never returns: it loops without end.

### main

```scheme def
(main arg ...)
```

The procedure that a script of the host calls with its arguments, which does nothing and returns 0 unless the script defines
it. A program in Gerbil defines and exports its own `main`.
