# List builder

The `:std/list/list-builder` library provides
common bindings for building lists.

In v0.19 this moved from `:std/misc/list-builder`.

::: tip To use the bindings from this module:
```scheme
(import :std/list/list-builder)
```
:::

## with-list-builder

```scheme
(with-list-builder (put! [peek]) body ...) -> list

  put! := identifier bound to a macro that appends an element to the list
  peek := optional identifier bound to a macro that returns the list so far
```

A more efficient syntactic form of the `call-with-list-builder` procedure:
*put!* and *peek* are bound as macros, so they can be used without a lambda,
and also as first-class procedures when referenced as plain identifiers.
`with-list-builder` returns the built list at the end.

::: tip Examples:
```scheme
> (import :std/iter)
> (with-list-builder (put!)
    (for (n (in-range 1 16))
      (let ((mod3 (zero? (modulo n 3)))
            (mod5 (zero? (modulo n 5))))
        (put! (cond ((and mod3 mod5) 'fizzbuzz)
                    (mod3 'fizz)
                    (mod5 'buzz)
                    (else n))))))
(1 2 fizz 4 buzz fizz 7 8 fizz buzz 11 fizz 13 14 fizzbuzz)

> (with-list-builder (put! peek) (put! 1) (put! 2) (displayln (peek)) (put! 3))
(1 2)
(1 2 3)
```
:::

## call-with-list-builder

```scheme
(call-with-list-builder proc) -> list

  proc := procedure that takes two procedures as input
```

Takes a procedure or lambda *proc* which itself takes two procedures
that can have any name but are called *put!* and *peek* here:

- *put!* will append its input element onto the list being built.
- *peek* retrieves the elements collected so far (initially `[]`).

Note that the list is built by mutation, so that the result of `peek`
may be mutated by subsequent calls to `put!`, and you must copy it
with `list-copy` if you want not to be affected by these mutations.

Finally, `call-with-list-builder` returns the constructed list.

::: tip Examples:
```scheme
> (import :std/iter)
> (call-with-list-builder
    (lambda (put! peek)
      (for (x (in-range 5 10))
        (displayln (peek))
        (put! (* x x)))))
()           ; first call to peek, no prior put!
(25)
(25 36)
(25 36 49)
(25 36 49 64)      ; fifth explicit peek call
(25 36 49 64 81)   ; final result printed by the REPL after the call returns
```
:::
