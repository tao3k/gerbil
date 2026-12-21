# Timeouts

In v0.19 this moved from `:std/misc/timeout`; `make-timeout` is gone.

::: tip To use the bindings from this module:
``` scheme
(import :std/time/timeout)
```
:::

A *timeout* is anything that answers the `AbsTimeout` interface, or `#f` for
no timeout:

- a real number: seconds from now;
- a time object (`time?`): an absolute point in time;
- an `InexactTime`, `CoarseTime` or `PreciseTime` from `:std/time/time` and
  `:std/time/precise`: an absolute point in time;
- an `IOTimeout`: a wrapper around any of these, or `#f`.

Functions that take a timeout, such as `channel-put` and `channel-get` in
`:std/sync/channel`, convert it with `timeout->abs-timeout`.

## AbsTimeout
``` scheme
(interface AbsTimeout
  (abs-timeout) => :t)

(AbsTimeout-abs-timeout obj) -> #f | flonum | time object
(is-AbsTimeout? obj)         -> boolean
```

The interface of timeouts. The `abs-timeout` method returns the absolute
deadline in seconds since the epoch, a time object, or `#f` for no timeout.
Implement it to make your own type usable as a timeout.

## IOTimeout
``` scheme
(defstruct IOTimeout (t) transparent: #t final: #t)

(IOTimeout t)     -> IOTimeout
(IOTimeout? obj)  -> boolean
(IOTimeout-t obj) -> timeout

!NoTimeout := (IOTimeout #f)
```

A timeout wrapped in a struct, used for typed timeout slots and arguments in
`:std/io`, `:std/net` and `:std/db`. `!NoTimeout` is the `IOTimeout` that
never expires.

::: tip Examples:
``` scheme
> (IOTimeout 5)
#<IOTimeout #6 t: 5>
```
:::

## timeout?
``` scheme
(timeout? obj) -> boolean
```

Returns `#t` if *obj* is `#f` or implements `AbsTimeout`.

::: tip Examples:
``` scheme
> (timeout? 5)
#t
> (timeout? #f)
#t
> (timeout? (IOTimeout 5))
#t
> (timeout? "5")
#f
```
:::

## timeout->abs-timeout
``` scheme
(timeout->abs-timeout timeo [none] value: (value identity)) -> any

  timeo := timeout or #f
  none  := value returned when there is no timeout
  value := procedure applied to the deadline
```

Converts *timeo* to an absolute deadline in seconds (a flonum) and returns
`(value deadline)`. If *timeo* is `#f`, or a timeout whose deadline is `#f`
such as `!NoTimeout`, returns *none* without calling *value*; if *none* is not
given, returns `absent-obj`, so the result can be passed straight on as an
optional argument.

::: tip Examples:
``` scheme
> (- (timeout->abs-timeout 5) (time->seconds (current-time)))
4.999999284744263
> (timeout->abs-timeout (seconds->time 100.))
100.
> (timeout->abs-timeout #f 'none)
none
> (timeout->abs-timeout !NoTimeout 'none)
none
> (time? (timeout->abs-timeout 1 value: seconds->time))
#t
```
:::

## timeout->deadline
``` scheme
(timeout->deadline timeo) -> IOTimeout

  timeo := timeout
```

Fixes the deadline of *timeo* at the moment of the call and returns it as an
`IOTimeout` of an `InexactTime`. A timeout without a deadline gives
`!NoTimeout`.

Note that `#f` itself does not implement `AbsTimeout`, so `(timeout->deadline
#f)` raises an error; pass `!NoTimeout` instead.

::: tip Examples:
``` scheme
> (timeout->deadline 5)
#<IOTimeout #7 t: #<time #8 time: 1797744980.051173>>
> (eq? (timeout->deadline !NoTimeout) !NoTimeout)
#t
```
:::
