# Extensible Vectors

The `:std/vector/extensible` library implements extensible vectors,
that grow as you add elements to them, in the style of Common Lisp extensible vectors.

An extensible vector is a supporting vector and a *fill pointer*, the number of
elements in use. When it needs to grow, the supporting vector at least doubles in
size, guaranteeing constant factor size and time overhead over having known the
correct size initially. Extensible vectors do not shrink, but you can extract
the elements as a plain vector when you are done.

`ExtensibleU8Vector` and `ExtensibleBitVector` are variants specialized for
holding respectively 8-bit bytes and 1-bit bits.

```scheme
(import :std/vector/extensible)
```

## Migration notes

In v0.19 this moved from `:std/misc/evector`, and the names changed:
`evector` is now `ExtensibleVector`, `ebytes` is `ExtensibleU8Vector` and `ebits`
is `ExtensibleBitVector` (for instance `evector-push!` is `ExtensibleVector-push!`
and `extend-evector!` is `ExtensibleVector-extend!`). The `&` unsafe variants,
the `check-argument-` functions and the keyword arguments are gone: optional
arguments are positional.

## Exports

| Binding | Purpose |
| --- | --- |
| [`ExtensibleVectorOf`](#extensiblevectorof) | Specify an element type. |
| [`ExtensibleVector`](#extensiblevector-make-extensiblevector-extensiblevector), [`make-ExtensibleVector`](#extensiblevector-make-extensiblevector-extensiblevector), [`ExtensibleVector?`](#extensiblevector-make-extensiblevector-extensiblevector) | Construct or recognize a growable vector. |
| [`make-ExtensibleBitVector`](#extensiblebitvector), [`ExtensibleBitVector?`](#extensiblebitvector) | Store bits. |
| [`make-ExtensibleU8Vector`](#extensibleu8vector), [`ExtensibleU8Vector?`](#extensibleu8vector) | Store bytes. |
| [`ExtensibleVector->vector`](#extensiblevector-vector-extensiblevector-list), [`ExtensibleVector->list`](#extensiblevector-vector-extensiblevector-list) | Extract elements in use. |
| [`ExtensibleVector-extend!`](#extensiblevector-extend) | Ensure sufficient storage. |
| [`ExtensibleVector-fill-pointer`](#extensiblevector-fill-pointer) | Count elements in use. |
| [`ExtensibleVector-fill-pointer-set!`](#extensiblevector-fill-pointer-set) | Change the logical length. |
| [`ExtensibleVector-push!`](#extensiblevector-push) | Append one element. |
| [`ExtensibleVector-ref`](#extensiblevector-ref-extensiblevector-set-extensiblevector-ref-set), [`ExtensibleVector-set!`](#extensiblevector-ref-extensiblevector-set-extensiblevector-ref-set), [`ExtensibleVector-ref-set!`](#extensiblevector-ref-extensiblevector-set-extensiblevector-ref-set) | Read or update an element. |
| [`memoize-recursive-sequence`](#memoize-recursive-sequence) | Cache terms of a recursive sequence. |
| [`vector->ExtensibleVector`](#vector-extensiblevector-list-extensiblevector), [`list->ExtensibleVector`](#vector-extensiblevector-list-extensiblevector) | Convert a vector or list. |

## Reference

### Types and templates

#### ExtensibleVectorOf

```scheme def
(deftemplate {T} ExtensibleVectorOf
  (struct ()
    ((vector : (Vector T))
     (length : :fixnum))
    transparent: #t
    constructor: :init!
    final: #t))
```

A template for extensible vectors whose elements are checked to be of type `T`.
`ExtensibleVector` is `(ExtensibleVectorOf :t)`. The `ExtensibleVector-`
functions work on any instance.

::: tip Examples:
```scheme
> (definstance FixnumVector (ExtensibleVectorOf :fixnum))
> (def v (FixnumVector (make-vector 4 0) 0))
> (ExtensibleVector-push! v 1)
0
> (ExtensibleVector-push! v 'a)
*** ERROR IN top [ContractViolation]: contract violation
--- irritants: contract: (fixnum? val) value: a
```
:::

#### ExtensibleVector, make-ExtensibleVector, ExtensibleVector?

```scheme def
(definstance ExtensibleVector (ExtensibleVectorOf :t))
```

```scheme def
(ExtensibleVector vector fill-pointer)
(make-ExtensibleVector vector fill-pointer)
(ExtensibleVector? x)
```

Create an extensible vector from a supporting `vector` and a `fill-pointer`, a
non-negative fixnum no greater than the length of `vector`, or recognize one.

Beware that the `vector` and the extensible vector share side-effects until the
extensible vector grows; the expected use is that ownership of the `vector` is
transferred to the new extensible vector.

::: tip Examples:
```scheme
> (def e (ExtensibleVector (make-vector 4 #f) 0))
> (ExtensibleVector-push! e 'a)
0
> (ExtensibleVector-push! e 'b)
1
> (ExtensibleVector->list e)
(a b)
```
:::

#### ExtensibleBitVector

```scheme def
(defstruct ExtensibleBitVector ((bits : :u8vector)
                                (fill-pointer : :fixnum))
  transparent: #t
  constructor: :init!)
```

```scheme def
(def (bits->ExtensibleBitVector (b : :integer) (l :~ nonnegative-fixnum? :- :fixnum)))
(def (ExtensibleBitVector->bits (e : ExtensibleBitVector))
  => :integer)
(def (ExtensibleBitVector-extend! (e : ExtensibleBitVector)
                                  (ll :~ nonnegative-fixnum?)
                                  (iv :~ uint1? :- :fixnum := 0)))
(def (ExtensibleBitVector-fill-pointer-set! (e : ExtensibleBitVector)
                                            (fp :~ nonnegative-fixnum?)
                                            (iv :~ uint1? :- :fixnum := 0)
                                            (extend #t))
  => (Maybe :fixnum))
(def (ExtensibleBitVector-push! (e : ExtensibleBitVector)
                                (x :~ uint1? :- :fixnum)
                                (iv :~ uint1? :- :fixnum := 0)
                                (extend #t))
  => (Maybe :fixnum))
(def (ExtensibleBitVector-ref (e : ExtensibleBitVector)
                              (i :~ (in-range? 0 (fxarithmetic-shift (##u8vector-length e.bits) 3)) :- :fixnum))
  => :fixnum)
(def (ExtensibleBitVector-ref-set! (e : ExtensibleBitVector)
                                   (i :~ (in-range? 0 (fxarithmetic-shift (##u8vector-length e.bits) 3)) :- :fixnum)
                                   (x :~ uint1? :- :fixnum)))
(def (ExtensibleBitVector-set! (e : ExtensibleBitVector)
                               (i :~ (in-range? 0 (fxarithmetic-shift (##u8vector-length e.bits) 3)) :- :fixnum)
                               (x :~ uint1? :- :fixnum)))
(def (ExtensibleBitVector-set? (e : ExtensibleBitVector)
                               (i :~ (in-range? 0 (fxarithmetic-shift (##u8vector-length e.bits) 3)) :- :fixnum))
  => :boolean)
```

```scheme def
(def (make-ExtensibleBitVector (bytes : :u8vector) (fp :~ nonnegative-fixnum? :- :fixnum))
  => ExtensibleBitVector)
(def (ExtensibleBitVector? obj) => :boolean)
(def (ExtensibleBitVector-fill-pointer (e : ExtensibleBitVector)) => :fixnum)
```

The same operations for an extensible vector of bits; the fill pointer and
indices count bits. Bits are stored in the supporting u8vector in little-endian
order: bit 0 is the low-order bit of byte 0, bit 8 the low-order bit of byte 1,
and so on.

`bits->ExtensibleBitVector` makes a bit vector of the given `length` holding the
bits of the integer `n`; `ExtensibleBitVector->bits` returns the integer made of
the bits before the fill pointer.

::: tip Examples:
```scheme
> (def bits (bits->ExtensibleBitVector #b1011 4))
> (map (cut ExtensibleBitVector-ref bits <>) [0 1 2 3])
(1 1 0 1)
> (ExtensibleBitVector-push! bits 1)
4
> (ExtensibleBitVector->bits bits)
27
> (ExtensibleBitVector->bits (make-ExtensibleBitVector #u8(1 2 3 0) 20))
197121
```
:::

#### ExtensibleU8Vector

```scheme def
(defstruct ExtensibleU8Vector ((u8vector : :u8vector)
                               (fill-pointer : :fixnum))
  transparent: #t
  constructor: :init!)
```

```scheme def
(def (ExtensibleU8Vector->u8vector (e : ExtensibleU8Vector))
  => :u8vector)
(def (ExtensibleU8Vector-extend! (e : ExtensibleU8Vector)
                                 (ll :~ nonnegative-fixnum? :- :fixnum)
                                 (iv :~ uint8? : :fixnum := 0)))
(def (ExtensibleU8Vector-fill-pointer-set! (e : ExtensibleU8Vector)
                                           (fp :~ nonnegative-fixnum? :- :fixnum)
                                           (iv :~ uint8? :- :fixnum := 0)
                                           (extend #t)))
(def (ExtensibleU8Vector-push! (e : ExtensibleU8Vector)
                               x
                               (iv :~ uint8? :- :fixnum := 0)
                               (extend #t)))
(def (ExtensibleU8Vector-ref (e : ExtensibleU8Vector)
                             (i :~ (in-range? 0 (##u8vector-length e.u8vector)) :- :fixnum)))
(def (ExtensibleU8Vector-ref-set! (e : ExtensibleU8Vector)
                                  (i :~ (in-range? 0 (##u8vector-length e.u8vector)) :- :fixnum)
                                  (x :~ uint8? :- :fixnum)))
(def (ExtensibleU8Vector-set! (e : ExtensibleU8Vector)
                              (i :~ (in-range? 0 (##u8vector-length e.u8vector)) :- :fixnum)
                              (x :~ uint8? :- :fixnum)))
(def (string->ExtensibleU8Vector (s : :string))
  => ExtensibleU8Vector)
(def (u8vector->ExtensibleU8Vector (b : :u8vector))
  => ExtensibleU8Vector)
```

```scheme def
(def (make-ExtensibleU8Vector (bytes : :u8vector) (fp :~ nonnegative-fixnum? :- :fixnum))
  => ExtensibleU8Vector)
(def (ExtensibleU8Vector? obj) => :boolean)
(def (ExtensibleU8Vector-fill-pointer (e : ExtensibleU8Vector)) => :fixnum)
```

The same operations for an extensible vector of bytes.
`string->ExtensibleU8Vector` encodes the string in UTF-8, and
`ExtensibleU8Vector->u8vector` returns a fresh u8vector of the bytes before the
fill pointer.

`ExtensibleU8Vector-push!` appends `x`, which may be a byte, a u8vector, or a
string (encoded in UTF-8), and returns the index where it starts.

::: tip Examples:
```scheme
> (def b (string->ExtensibleU8Vector "hello"))
> (ExtensibleU8Vector-push! b ", world")
5
> (ExtensibleU8Vector-push! b 33)
12
> (utf8->string (ExtensibleU8Vector->u8vector b))
"hello, world!"
```
:::

### Procedures

#### ExtensibleVector->vector, ExtensibleVector->list

```scheme def
(def {T} (ExtensibleVector->vector (e : (ExtensibleVectorOf T)))
  => (:- (Vector T)))
(def {T} (ExtensibleVector->list (e : (ExtensibleVectorOf T)))
  => (:- (List T)))
```

Return a fresh vector or list of the elements of `e` before its fill pointer.

#### ExtensibleVector-extend!

```scheme def
(def {T} (ExtensibleVector-extend! (e  : (ExtensibleVectorOf T))
                                  (ll :~ nonnegative-fixnum? :- :fixnum)
                                  (iv #f))
  => :void)
```

Make the supporting vector of `e` at least `ll` long, filling new slots with
`iv`. The fill pointer does not change.

#### ExtensibleVector-fill-pointer

```scheme def
(def {T} (ExtensibleVector-fill-pointer (e : (ExtensibleVectorOf T)))
  => :fixnum)
```

Return the current fill pointer of `e`.

#### ExtensibleVector-fill-pointer-set!

```scheme def
(def {T} (ExtensibleVector-fill-pointer-set! (e  : (ExtensibleVectorOf T))
                                            (fp :~ nonnegative-fixnum? :- :fixnum)
                                            (iv #f)
                                            (extend #t))
  => (Maybe :fixnum))
```

Try to set the fill pointer of `e` to `fp`, using `iv` as the value of new
elements if the vector has to grow:
- If `fp` is no greater than the length of the supporting vector,
  set the fill pointer and return `fp`.
- Otherwise, if `extend` is `#t`, grow the supporting vector to the next power
  of two (at least 16), set the fill pointer and return `fp`.
- If `extend` is a positive fixnum, grow the supporting vector to `(+ fp extend)`,
  set the fill pointer and return `fp`.
- Otherwise (`extend` is `#f` or not positive), return `#f` and change nothing.

::: tip Examples:
```scheme
> (ExtensibleVector-fill-pointer-set! e 10 #f #f)
#f
> (ExtensibleVector-fill-pointer-set! e 10 'x)
10
> (ExtensibleVector->list e)
(a b #f #f x x x x x x)
```
:::

#### ExtensibleVector-push!

```scheme def
(def {T} (ExtensibleVector-push! (e : (ExtensibleVectorOf T))
                                (x : T)
                                (iv (if (ExtensibleVector? e) #f x))
                                (extend #t))
  => (Maybe :fixnum))
```

Push `x` at the end of `e`: increment the fill pointer as with
`ExtensibleVector-fill-pointer-set!` (with `iv` and `extend`), and if that
succeeds, store `x` at the old fill pointer and return that index; otherwise
return `#f`. `iv` defaults to `#f` for an `ExtensibleVector` and to `x` for
other instances of `ExtensibleVectorOf`.

#### ExtensibleVector-ref, ExtensibleVector-set!, ExtensibleVector-ref-set!

```scheme def
(def {T} (ExtensibleVector-ref (e : (ExtensibleVectorOf T))
                              (i :~ (in-range? 0 (vector-length e.vector)) :- :fixnum))
  => (:- T))
(def {T} (ExtensibleVector-set! (e : (ExtensibleVectorOf T))
                               (i :~ (in-range? 0 (vector-length e.vector)) :- :fixnum)
                               (x : T))
  => :void)
(def {T} (ExtensibleVector-ref-set! (e : (ExtensibleVectorOf T))
                                   (i :~ (in-range? 0 (vector-length e.vector)) :- :fixnum)
                                   (x : T))
  => :void)
```

Get or set the element at index `i` of `e`. The index must be below the length
of the supporting vector, which may be past the fill pointer.
`ExtensibleVector-ref-set!` is an alias that enables `(set! (ExtensibleVector-ref e i) x)`.

#### memoize-recursive-sequence

```scheme def
(def {T} (memoize-recursive-sequence (fun : (Fn (:fixnum) T))
                                    init: (init :^ (List T) := [])
                                    cache: (cache : (ExtensibleVectorOf T) := (list->ExtensibleVector init)))
  => (:- (Fn (:fixnum) T)))
```

Given a function `fun` from natural numbers to values, return a memoized version
of it that computes and caches `(fun 0)`, `(fun 1)`, ... in order, up to the
argument. `fun` may call the memoized function on smaller arguments: this
makes recursively defined sequences cheap. `init` is the list of values for the
first indices; `cache` is the extensible vector that holds the values.

::: tip Examples:
```scheme
> (def fact (memoize-recursive-sequence (lambda (n) (if (zero? n) 1 (* n (fact (1- n)))))))
> (map fact [5 10 20])
(120 3628800 2432902008176640000)
> (def fib (memoize-recursive-sequence (lambda (n) (+ (fib (- n 1)) (fib (- n 2)))) init: [0 1]))
> (fib 50)
12586269025
```
:::

#### vector->ExtensibleVector, list->ExtensibleVector

```scheme def
(def {T :> Result : (ExtensibleVectorOf T) := ExtensibleVector}
  (vector->ExtensibleVector (v : :vector))
  => Result)
(def {T :> Result : (ExtensibleVectorOf T) := ExtensibleVector}
  (list->ExtensibleVector (l :^ (List T)))
  => Result)
```

Create an extensible vector holding the elements of `v` or `l`, with the fill
pointer at the end. `vector->ExtensibleVector` uses `v` itself as the supporting
vector, without copying it.
