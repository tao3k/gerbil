# Random list access

::: tip To use the bindings from this module:
``` scheme
(import :std/list/random)
```
:::

## list-random-ref
``` scheme
(list-random-ref lst) -> any

  lst := non-empty proper list
```

Returns an element of *lst* chosen uniformly at random, with `random-integer`.
An empty list is a contract violation.

::: tip Examples:
``` scheme
> (list-random-ref '(a b c))
a     ; or b, or c
> (list-random-ref '())
error    ; contract violation
```
:::
