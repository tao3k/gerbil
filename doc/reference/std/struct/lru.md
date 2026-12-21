# LRU caches

In v0.19 this moved from `:std/misc/lru`; `make-lru-cache`, `lru-cache?` and
the `lru-cache` struct are replaced by the `LRUCache` type,
`lru-cache-size` and `lru-cache-capacity` by `LRUCache-size` and
`LRUCache-cap`, and `in-lru-cache` by iterating over the cache directly.

::: tip To use the bindings from this module:
``` scheme
(import :std/struct/lru)
```
:::

## LRUCache
``` scheme
(LRUCache cap) -> LRUCache | error
(make-LRUCache cap) -> LRUCache | error
(LRUCache? obj) -> boolean
(LRUCacheOf K V)  ; type template; LRUCache is (LRUCacheOf :t :t)

  cap := max capacity of cache, fixnum greater than 1
```

Creates a new empty Least Recently Used (LRU) cache, a cache replacement data
structure, which tracks element usage and drops seldom used ones when full to
make room for new elements. *cap* is the capacity, i.e., the number of elements
the cache can hold before purging older entries. *cap* needs to be at least 2,
otherwise an error is signaled.

`LRUCache?` returns `#t` if *obj* is an LRU cache, `#f` otherwise. `LRUCacheOf`
is the type template for annotations of caches with keys of type `K` and values
of type `V`.

An LRU cache is `Iterable`: iterating over it yields `(key . value)` pairs in
Most Recently Used (MRU) order.

::: tip Examples:
``` scheme
> (def lru (make-LRUCache 3))
> (lru-cache-put! lru 'a "heavy-load-01")
> (lru-cache-put! lru 'b "heavy-load-02")
> (lru-cache-put! lru 'c "heavy-load-03")
> (lru-cache-put! lru 'd "heavy-load-04")
> (lru-cache-put! lru 'e "heavy-load-05")
> (LRUCache-size lru)
3                  ; cache full, older entries are evicted first:
> (lru-cache->list lru)
((e . "heavy-load-05") (d . "heavy-load-04") (c . "heavy-load-03"))
> (lru-cache-get lru 'c)
"heavy-load-03"    ; cache hit, bring to front:
> (lru-cache->list lru)
((c . "heavy-load-03") (e . "heavy-load-05") (d . "heavy-load-04"))

> (import :std/iter)
> (for ([key . load] lru)
    (displayln "key: " key ", load: " load))
key: c, load: heavy-load-03
key: e, load: heavy-load-05
key: d, load: heavy-load-04

> (LRUCache? (LRUCache 25))
#t
```
:::

## LRUCache-size
``` scheme
(LRUCache-size lru) -> fixnum

  lru := LRU cache to check
```

Returns the current size (i.e., the number of elements the LRU cache holds, not
the capacity) of *lru*.

::: tip Examples:
``` scheme
> (let (lru (make-LRUCache 3))
    (lru-cache-put! lru 1 #x01)
    (lru-cache-put! lru 2 #x02)
    (LRUCache-size lru))
2

> (LRUCache-size (make-LRUCache 1000))
0
```
:::

## LRUCache-cap
``` scheme
(LRUCache-cap lru) -> fixnum

  lru := LRU cache to check
```

Returns the maximum number of elements *lru* can hold.

::: tip Examples:
``` scheme
> (let (lru (make-LRUCache 3))
    (lru-cache-put! lru 1 #x01)
    (lru-cache-put! lru 2 #x02)
    (LRUCache-cap lru))
3

> (LRUCache-cap (make-LRUCache 1000))
1000
```
:::

## lru-cache-put!
``` scheme
(lru-cache-put! lru key val) -> void

  lru      := LRU cache
  key, val := key-value association to insert into lru
```

Puts an association of *key* to *val* into *lru*, in the queue head position to
be precise. If the cache is full, then the tail of the LRU queue (i.e., the
value least recently used) is dropped from the cache.

::: tip Examples:
``` scheme
> (defstruct resource (raw-data))
> (def lru (make-LRUCache 3))
> (lru-cache-put! lru 1 (make-resource 'HUGE))
> (lru-cache-put! lru 2 (make-resource 'SMALL))
> (lru-cache-put! lru 3 (make-resource 'LARGE))
> (lru-cache->list lru)
((3 . #<resource #6 raw-data: LARGE>)
 (2 . #<resource #7 raw-data: SMALL>)
 (1 . #<resource #8 raw-data: HUGE>))
> (lru-cache-put! lru 4 'non-resource)    ; cache is full, evict old element
> (lru-cache->list lru)
((4 . non-resource)
 (3 . #<resource #6 raw-data: LARGE>)
 (2 . #<resource #7 raw-data: SMALL>))
```
:::

## lru-cache-remove!
``` scheme
(lru-cache-remove! lru key) -> void

  lru := LRU cache to remove from
  key := key to look up
```

Removes the association of *key* from *lru*, making room for a new element in
the lru cache.

::: tip Examples:
``` scheme
> (def lru (make-LRUCache 3))
> (lru-cache-put! lru 1 "this")
> (lru-cache-put! lru 1 "that")    ; same key, simply updated
> (lru-cache->list lru)
((1 . "that"))
> (lru-cache-remove! lru 1)
> (lru-cache->list lru)
()
```
:::

## lru-cache-ref
``` scheme
(lru-cache-ref lru key [default]) -> any | default | error

  lru     := LRU cache to access
  key     := key to look up
  default := optional element returned when key can't be found
```

Returns the association of *key* in *lru*, and promotes the node to the head of
the LRU queue. If there is no association, then *default* is returned. If the
default is omitted, then an error is raised.

::: tip Examples:
``` scheme
> (let (lru (make-LRUCache 3))
    (lru-cache-put! lru 'a "file-a")
    (lru-cache-put! lru 'b "file-b")
    (lru-cache-put! lru 'c "file-c")
    (displayln (lru-cache->list lru))
    (displayln (lru-cache-ref lru 'b 'NONE))
    (displayln (lru-cache->list lru))
    (lru-cache-ref lru 'd 'NONE))
((c . file-c) (b . file-b) (a . file-a))
file-b
((b . file-b) (c . file-c) (a . file-a))
NONE
```
:::

## lru-cache-get
``` scheme
(lru-cache-get lru key) -> any | #f

  lru := LRU cache to access
  key := key to look up
```

Same as `(lru-cache-ref lru key #f)`.

::: tip Examples:
``` scheme
> (lru-cache-get (make-LRUCache 3) 'not-in-here)
#f
```
:::

## lru-cache-flush!
``` scheme
(lru-cache-flush! lru) -> void

  lru := LRU cache to clear
```

Removes all elements from *lru*. The capacity remains unchanged.

::: tip Examples:
``` scheme
> (let (lru (make-LRUCache 100))
    (lru-cache-put! lru "first"  '1st)
    (lru-cache-put! lru "second" '2nd)
    (lru-cache-put! lru "third"  '3rd)
    (displayln (LRUCache-size lru) " " (LRUCache-cap lru))
    (lru-cache-flush! lru)
    (displayln (LRUCache-size lru) " " (LRUCache-cap lru)))
3 100
0 100
```
:::

## lru-cache-for-each
``` scheme
(lru-cache-for-each proc lru) -> void

  proc := procedure to be called for each key-value pair in lru
  lru  := LRU cache
```

Applies `(proc key val)` for every key-value association in *lru*, in Most
Recently Used (MRU) order. Isn't returning anything, executed for its side
effects.

::: tip Examples:
``` scheme
> (def lru (make-LRUCache 3))
> (for-each (lambda (x) (lru-cache-put! lru x (* x x))) [1 2 3 4 5])
> (lru-cache-for-each (lambda (k v) (displayln k " " v)) lru)
5 25
4 16
3 9
```
:::

## lru-cache-walk
``` scheme
(lru-cache-walk proc lru) -> void

  proc := procedure to be called for each key-value pair in lru
  lru  := LRU cache
```

Same as `(lru-cache-for-each proc lru)`.

## lru-cache-fold
``` scheme
(lru-cache-fold proc init lru) -> any

  proc := procedure to be called for each key-value pair in lru
  init := initial value
  lru  := LRU cache
```

Folds *lru* in Most Recently Used (MRU) order.

*proc*'s signature is expected to look like this: `(proc key val
prev-intermediate) -> next-intermediate)`. `lru-cache-fold` returns the last
*next-intermediate* value produced by *proc*. Furthermore, *prev-intermediate*
will be set to *init* at the beginning.

::: tip Examples:
``` scheme
> (let (lru (make-LRUCache 3))
    (lru-cache-put! lru 'a "creatures")
    (lru-cache-put! lru 'b "fluffy")
    (lru-cache-put! lru 'c "are")
    (lru-cache-fold (lambda (k v i) (string-append i " " v))
                    "gerbils" lru))
"gerbils are fluffy creatures"
```
:::

## lru-cache-foldr
``` scheme
(lru-cache-foldr proc init lru) -> any

  proc := procedure to be called for each key-value pair in lru
  init := initial value
  lru  := LRU cache
```

Where `lru-cache-fold` folds in Most Recently Used (MRU) order,
`lru-cache-foldr` folds *lru* in Least Recently Used (LRU) order.

::: tip Examples:
``` scheme
> (let (lru (make-LRUCache 5))
    (lru-cache-put! lru 'a (iota 5))
    (lru-cache-put! lru 'b (iota 4))
    (lru-cache-put! lru 'c (iota 3))
    (lru-cache-foldr (lambda (k v i) (cons v i)) [] lru))
((0 1 2) (0 1 2 3) (0 1 2 3 4))
```
:::

## lru-cache->list
``` scheme
(lru-cache->list lru) -> alist

  lru := LRU cache
```

Returns an alist of key-value associations in *lru*, in Most Recently Used (MRU)
order.

::: tip Examples:
``` scheme
> (def lru (make-LRUCache 10))
> (for-each (cut lru-cache-put! lru <> <>) (iota 10) (string->list "ABCDEFGHIJ"))
> (lru-cache->list lru)
((9 . #\J)
 (8 . #\I)
 (7 . #\H)
 (6 . #\G)
 (5 . #\F)
 (4 . #\E)
 (3 . #\D)
 (2 . #\C)
 (1 . #\B)
 (0 . #\A))
```
:::

## in-lru-cache-keys
``` scheme
(in-lru-cache-keys lru) -> iterator

  lru := LRU cache to iterate over
```

Creates an iterator over *lru*, yielding keys in Most Recently Used (MRU) order.

::: tip Examples:
``` scheme
> (import :std/iter)
> (let (lru (make-LRUCache 3))
    (lru-cache-put! lru 1 #\a)
    (lru-cache-put! lru 2 #\b)
    (lru-cache-put! lru 3 #\c)
    (for (x (in-lru-cache-keys lru))
      (displayln x)))
3
2
1
```
:::

## in-lru-cache-values
``` scheme
(in-lru-cache-values lru) -> iterator

  lru := LRU cache to iterate over
```

Creates an iterator over *lru*, yielding values in Most Recently Used (MRU) order.

::: tip Examples:
``` scheme
> (import :std/iter)
> (let (lru (make-LRUCache 3))
    (lru-cache-put! lru 1 #\a)
    (lru-cache-put! lru 2 #\b)
    (lru-cache-put! lru 3 #\c)
    (for (x (in-lru-cache-values lru))
      (displayln x)))
c
b
a
```
:::
