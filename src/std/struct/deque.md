# Double-ended queues

Push, pop or inspect either end of a deque in constant time. A deque
can serve as a stack, a FIFO or a work queue where one worker takes the
newest item and another takes the oldest.

A history viewer can show the most recent entries first with `in-deque-back`.
This takes a snapshot. To process and discard entries as you go, use
`in-deque-back!` instead.

```scheme
(import :std/struct/deque)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`DequeOf`](#dequeof) | Define a deque with a fixed element type. |
| [`Deque`](#deque), [`Deque?`](#deque), [`make-Deque`](#deque) | Create a deque that accepts any value. |
| [`DequeBackIterator`](#dequebackiterator), [`DequeBackIterator?`](#dequebackiterator) | Identify the back iterator. |
| [`DequeFrontIterator`](#dequefrontiterator), [`DequeFrontIterator?`](#dequefrontiterator) | Identify the front iterator. |
| [`deque->list`](#deque-list) | Make a list. |
| [`deque-empty?`](#deque-empty) | Test for an empty deque. |
| [`deque-length`](#deque-length) | Count elements. |
| [`in-deque-back`](#in-deque-back) | Snapshot from the back. |
| [`in-deque-back!`](#in-deque-back-destructive) | Drain from the back. |
| [`in-deque-front`](#in-deque-front) | Snapshot from the front. |
| [`in-deque-front!`](#in-deque-front-destructive) | Drain from the front. |
| [`peek-back`](#peek-back) | Read from the back. |
| [`peek-front`](#peek-front) | Read from the front. |
| [`pop-back!`](#pop-back) | Remove from the back. |
| [`pop-front!`](#pop-front) | Remove from the front. |
| [`push-back!`](#push-back) | Insert at the back. |
| [`push-front!`](#push-front) | Insert at the front. |

## Reference

### Types and templates

#### DequeOf

```scheme def
(deftemplate {T} DequeOf
  (struct ()
    ((front  :- (Maybe Node))
     (back   :- (Maybe Node))
     (length : :fixnum))
    constructor: :init!
    final: #t))
```

`Node` is private to the deque implementation. Each instance checks `T` at
the operations that insert elements.

In `(DequeOf T)`, `T` is the element type at both ends. The following deque
accepts strings through both `push-front!` and `push-back!`.

```scheme
(definstance History (DequeOf :string))
(def pages (History))
```

#### Deque

```scheme def
(definstance Deque (DequeOf :t))
```

`(Deque)` and `(make-Deque)` return an empty deque. `Deque?` tests for this concrete instance. Use `(DequeOf T)` for arguments that accept any deque with element type `T`.

#### DequeBackIterator

```scheme def
(defstruct DequeBackIterator ((dq :- DequeOf::template))
  final: #t)
```

The underlying iterator pops from the back of its deque. Both the snapshot and consuming forms use this type.

#### DequeFrontIterator

```scheme def
(defstruct DequeFrontIterator ((dq :- DequeOf::template))
  final: #t)
```

The underlying iterator pops from the front of its deque. Both the snapshot and consuming forms use this type.

### Implemented interfaces

Every instance of [`DequeOf`](#dequeof) implements [`Iterable`](../iter.md#iterable).
Direct iteration consumes the deque from the front. Both
[`DequeFrontIterator`](#dequefrontiterator) and
[`DequeBackIterator`](#dequebackiterator) implement [`Iterator`](../iter.md#iterator).
The non-destructive forms [`in-deque-front`](#in-deque-front) and
[`in-deque-back`](#in-deque-back) give the iterator a copy.

#### Traversal in both directions

```scheme
(import :std/iter)

(push-back! pages "index")
(push-back! pages "reference")
(push-front! pages "home")
(for/collect (page (in-deque-back pages)) page) ; => ("reference" "index" "home")
(pop-back! pages)                              ; => "reference"
(for/collect (page pages) page)                 ; => ("home" "index")
(deque-empty? pages)                           ; => #t
```

Direct iteration consumes the deque front first. Both snapshot iterators
copy the links when created, which takes linear time and space. The elements
themselves are shared. The consuming iterators start in constant time.

For all four pop and peek operations an empty deque yields the supplied
default, or raises a `ContextError` when no default is given.

### Procedures

#### deque->list

```scheme def
(def {T} (deque->list (dq : (DequeOf T)))
  => (:- (List T)))
```

Return a fresh list in front-to-back order. Changes to the deque leave this list intact.

#### deque-empty?

```scheme def
(def {T} (deque-empty? (dq : (DequeOf T)))
  => :boolean)
```

Return `#t` if there is no element to pop from either end.

#### deque-length

```scheme def
(def {T} (deque-length (dq : (DequeOf T)))
  => :fixnum)
```

Return the stored count in constant time.

#### in-deque-back

```scheme def
(def {T} (in-deque-back (dq : (DequeOf T)))
  => Iterator)
```

Iterate over a private copy starting at the back. Subsequent pushes and pops on the original have no effect on this sequence.

#### in-deque-back! (destructive)

```scheme def
(def {T} (in-deque-back! (dq : (DequeOf T)))
  => Iterator)
```

Each step removes one element from the back. Stop early to leave the remaining prefix in place.

#### in-deque-front

```scheme def
(def {T} (in-deque-front (dq : (DequeOf T)))
  => Iterator)
```

Iterate over a private copy starting at the front. Subsequent pushes and pops on the original have no effect on this sequence.

#### in-deque-front! (destructive)

```scheme def
(def {T} (in-deque-front! (dq : (DequeOf T)))
  => Iterator)
```

Each step removes one element from the front. Direct iteration uses this operation.

#### peek-back

```scheme def
(def* {T D} peek-back
  (((dq : (DequeOf T)))
   => (:- T))
  (((dq : (DequeOf T)) (default : D))
   => (:- (U T D))))
```

Return the element at the back and leave the deque intact.

#### peek-front

```scheme def
(def* {T D} peek-front
  (((dq : (DequeOf T)))
   => (:- T))
  (((dq : (DequeOf T)) (default : D))
   => (:- (U T D))))
```

Return the element at the front and leave the deque intact.

#### pop-back!

```scheme def
(def* {T D} pop-back!
  (((dq : (DequeOf T)))
   => (:- T))
  (((dq : (DequeOf T)) (default : D))
   => (:- (U T D))))
```

Take the element at the back and return it, shortening the deque by one.

#### pop-front!

```scheme def
(def* {T D} pop-front!
  (((dq : (DequeOf T)))
   => (:- T))
  (((dq : (DequeOf T)) (default : D))
   => (:- (U T D))))
```

Take the element at the front and return it, shortening the deque by one.

#### push-back!

```scheme def
(def {T} (push-back! (dq : (DequeOf T))
                     (v  : T))
  => :void)
```

Insert a new element at the back. The next pop from that end returns this value.

#### push-front!

```scheme def
(def {T} (push-front! (dq : (DequeOf T))
                      (v  : T))
  => :void)
```

Insert a new element at the front. The next pop from that end returns this value.
