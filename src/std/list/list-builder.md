# List builder

Build a list in insertion order while traversing another structure.
The builder keeps track of the tail, so adding an element takes constant
time. Its optional `peek` operation exposes the list built so far.

A tree walk may emit no values at one node and several at the next. With
`with-list-builder`, the walker can emit each value where it finds it. The
caller gets the completed list without threading an accumulator through every
recursive call.

```scheme
(import :std/list/list-builder)
```

## Migration notes

Replace the old `:std/misc/list-builder` import with `:std/list/list-builder`.

## Exports

| Binding | Purpose |
| --- | --- |
| [`with-list-builder`](#with-list-builder) | Collect elements in a body. |
| [`call-with-list-builder`](#call-with-list-builder) | Call a procedure with an element collector. |

## Reference

### Macros

#### with-list-builder

```scheme def
(with-list-builder (put!) body rest ...)
(with-list-builder (put! peek) body rest ...)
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

### Procedures

#### call-with-list-builder

```scheme def
(def (call-with-list-builder fun))
```

- `fun` — procedure that takes two procedures as input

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
