# Random list access

Pick one element uniformly from a nonempty proper list. The procedure
chooses a position, so repeated values have one chance per occurrence.
It traverses the list to compute its length before selecting the element.

For example, a draw from `'(red red blue)` gives red twice the probability of
blue. If every distinct value should have the same chance, remove duplicates
before drawing.

```scheme
(import :std/list/random)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`list-random-ref`](#list-random-ref) | Choose an element uniformly at random from a nonempty proper list. |

## Reference

### Procedures

#### list-random-ref

```scheme def
(def {T} (list-random-ref (lst :~ pair? : (List T)))
  => T)
```

- `lst` — non-empty proper list

Returns an element of *lst* chosen uniformly at random, with `random-integer`.
An empty list is a contract violation.

::: tip Examples:
```scheme
> (list-random-ref '(a b c))
a     ; or b, or c
> (list-random-ref '())
error    ; contract violation
```
:::
