# Lists

The runtime combines Scheme list operations with parametric procedures
for traversal and lookup. A `:^` formal lets the compiler use a known
element type without scanning the list on entry. See
[contracts](../core/contracts.md) for the distinction between an
unconditional and a conditional result.

This matters for searches. A match at the head of a long association list can
return immediately. Validating every entry before searching would make even
that first match take time proportional to the list length.

## Construction and selection

| Operation | Result |
| --- | --- |
| `(make-list n fill)` | A list of `n` occurrences of `fill`. Supply it explicitly when the initial value matters. |
| `(cons* x ... tail)` | A chain of pairs ending in `tail`, which can be any value. |
| `(iota count (start 0) (step 1))` | A list of `count` numbers beginning at `start`, separated by `step`. |
| `(last-pair xs)` | The final pair of a nonempty finite chain. |
| `(last xs)` | The last element of a nonempty list. |

For the underlying primitives, see [Pairs and lists](../../gambit-doc/pairs-and-lists.md).

## Folds

```scheme def
(def* {R I T1 T2 T3 T ...} foldl
  (((f : (Fn (T1 (U I R)) R))
    (iv : I)
    (lst :^ (List T1)))
   => (U I R))
  (((f : (Fn (T1 T2 (U I R)) R))
    (iv : I)
    (lst1 :^ (List T1))
    (lst2 :^ (List T2)))
   => (U I R))
  (((f : (Fn (T1 T2 T3 T ... (U I R)) R))
    (iv : I)
    (lst1 :^ (List T1))
    (lst2 :^ (List T2))
    (lst3 :^ (List T3))
    (rest :^ (List T)) ...)
   => (:- (U I R))))
(def* {R I T1 T2 T3 T ...} foldr
  (((f : (Fn (T1 (U I R)) R))
    (iv : I)
    (lst :^ (List T1)))
   => (U I R))
  (((f : (Fn (T1 T2 (U I R)) R))
    (iv : I)
    (lst1 :^ (List T1))
    (lst2 :^ (List T2)))
   => (U I R))
  (((f : (Fn (T1 T2 T3 T ... (U I R)) R))
    (iv : I)
    (lst1 :^ (List T1))
    (lst2 :^ (List T2))
    (lst3 :^ (List T3))
    (rest :^ (List T)) ...)
   => (:- (U I R))))
```

Both procedures pass an element first
and the accumulator last. `foldl` starts at the left. `foldr` combines
from the right. The initial value `iv` is the result on empty input,
so it can have a different type from the result of `f`.

With several lists, `f` receives an element from each list in argument
order, followed by the accumulator. Traversal stops at the shortest list.

```scheme
(foldl cons [] [1 2 3])              ; (3 2 1)
(foldr cons [] [1 2 3])              ; (1 2 3)
(foldl (lambda (x y sum) (+ sum (* x y))) 0 [2 3 4] [10 20]) ; 80
```

## Searching and filtering

```scheme def
(def* {T1 T2 T3 T ...} andmap
  (((f : (Fn (T1) :t))
    (lst :^ (List T1)))
   => :boolean)
  (((f : (Fn (T1 T2) :t))
    (lst1 :^ (List T1))
    (lst2 :^ (List T2)))
   => :boolean)
  (((f : (Fn (T1 T2 T3 T ...) :t))
    (lst1 :^ (List T1))
    (lst2 :^ (List T2))
    (lst3 :^ (List T3))
    (rest :^ (List T)) ...)
   => :boolean))
(def* {R T1 T2 T3 T ...} filter-map
  (((f : (Fn (T1) (Maybe R)))
    (lst :^ (List T1)))
   => (:- (List R)))
  (((f : (Fn (T1 T2) (Maybe R)))
    (lst1 :^ (List T1))
    (lst2 :^ (List T2)))
   => (:- (List R)))
  (((f : (Fn (T1 T2 T3 T ...) (Maybe R)))
    (lst1 :^ (List T1))
    (lst2 :^ (List T2))
    (lst3 :^ (List T3))
    (rest :^ (List T)) ...)
   => (:- (List R))))
(def {T} (find (pred : (Fn (T) :t))
               (lst :^ (List T))))
(def {T} (memf (proc : (Fn (T) :t))
               (lst :^ (List T))))
(def* {R T1 T2 T3 T ...} ormap
  (((f : (Fn (T1) R))
    (lst :^ (List T1)))
   => (Maybe R))
  (((f : (Fn (T1 T2) R))
    (lst1 :^ (List T1))
    (lst2 :^ (List T2)))
   => (Maybe R))
  (((f : (Fn (T1 T2 T3 T ...) R))
    (lst1 :^ (List T1))
    (lst2 :^ (List T2))
    (lst3 :^ (List T3))
    (rest :^ (List T)) ...)
   => (:- (Maybe R))))
```

`andmap` returns `#f` on the first failure and `#t` if all tests pass.
`ormap` returns the first true result or `#f`. `filter-map` collects
the true results in order. All three also accept several lists, with
one argument to `f` for each list.

`filter` keeps the original elements that satisfy a predicate. `find`
returns the first such element. `memf` returns the list tail starting
there. Both searches return `#f` on failure.

```scheme
(find even? [1 2 3 4])                      ; 2
(memf even? [1 2 3 4])                      ; (2 3 4)
(filter-map string->number ["3" "x" "5"])   ; (3 5)
```

## Association and property lists

An association list stores key-value pairs. A property list alternates
keys and values. The first matching entry wins.

| Equality | Association list | Property list |
| --- | --- | --- |
| `eq?` | `agetq`, `agetq/else` | `pgetq`, `pgetq/else` |
| `eqv?` | `agetv`, `agetv/else` | `pgetv`, `pgetv/else` |
| `equal?` | `aget`, `aget/else` | `pget`, `pget/else` |

```scheme def
(def* {K V D} aget
  ((key (lst :^ (AList K V)))
   => (:^ (Maybe V)))
  ((key (lst :^ (AList K V)) (default : D))
   => (:^ (U V D))))
(def* {K V D} pget
  ((key (lst :^ (PList K V)))
   => (:^ (Maybe V)))
  ((key (lst :^ (PList K V)) (default : D))
   => (:^ (U V D))))
```

The `q` and `v` variants have the same signatures with the equality tests
shown in the table.

Omitting the default gives `#f`. An explicit default is an ordinary
argument evaluated even on a hit. `assget`, `assgetv` and `assgetq`
are the older names for `aget`, `agetv` and `agetq`.

### Lookup with a fallback thunk

```scheme def
(def {K V D} (aget/else key (lst :^ (AList K V)) (on-miss : (Fn () D)))
  => (:^ (U V D)))
(def {K V D} (pget/else key (lst :^ (PList K V)) (on-miss : (Fn () D)))
  => (:^ (U V D)))
```

The `/else` variants call `on-miss` only when the key is absent.
A stored `#f` is a hit.

```scheme
(def options '((retry . #f) (limit . 10)))
(agetq/else 'retry options (lambda () #t))  ; #f
(agetq 'delay options 5)                    ; 5
(pgetq 'limit '(retry #f limit 10))         ; 10
```

## Removing one element

```scheme def
(def {T} (remove1 el (lst :^ (List T)))
  => (:^ (List T)))
(def {T} (remv1 el (lst :^ (List T)))
  => (:^ (List T)))
(def {T} (remq1 el (lst :^ (List T)))
  => (:^ (List T)))
(def {T} (remf (proc : (Fn (T) :t))
               (lst :^ (List T)))
  => (:^ (List T)))
```

`remove1`, `remv1` and `remq1` compare with `equal?`, `eqv?` and
`eq?` respectively. `remf` uses a predicate. Each removes only the
first match, sharing the remaining tail. A miss returns the original list.

## Structural predicates

```scheme def
(def* box-of?
  (((pred : :procedure)))
  (((pred : :procedure) value)
   => :boolean))
(def* list-of?
  (((pred : :procedure)))
  (((pred : :procedure) xs)
   => :boolean))
(def* pair-of?
  (((head? : :procedure) (tail? : :procedure)))
  (((head? : :procedure) (tail? : :procedure) val)
   => :boolean))
(def (pair-or-null? obj)
  => :boolean)
(def* plist-of?
  (((key? : :procedure) (value? : :procedure)))
  (((key? : :procedure) (value? : :procedure) xs)
   => :boolean))
(def* vector-of?
  (((pred : :procedure)))
  (((pred : :procedure) v)
   => :boolean))
```

Each operation below accepts an optional final value. With the value
it returns a boolean. Without it, it returns a predicate.

| Predicate | Test |
| --- | --- |
| `(list-of? pred)` | A finite proper list with each element satisfying `pred` |
| `(plist-of? key? value?)` | A finite proper list of alternating keys and values |
| `(pair-of? head? tail?)` | A pair whose car and cdr satisfy the respective predicates |
| `(box-of? pred)` | A box whose contents satisfy `pred` |
| `(vector-of? pred)` | A vector whose elements satisfy `pred` |

The list predicates may inspect a prefix before detecting an improper
tail or a cycle. Leave the spine intact while the predicate runs.
`pair-or-null?` tests only the outer shape.

```scheme
(def names? (list-of? symbol?))
(names? '(one two))                   ; #t
(names? '(one . two))                 ; #f
(plist-of? symbol? number? '(x 1 y 2)) ; #t
```
