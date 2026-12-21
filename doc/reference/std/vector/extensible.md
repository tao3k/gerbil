# Extensible Vectors

In v0.19 this moved from `:std/misc/evector`, and the names changed:
`evector` is now `ExtensibleVector`, `ebytes` is `ExtensibleU8Vector` and `ebits`
is `ExtensibleBitVector` (for instance `evector-push!` is `ExtensibleVector-push!`
and `extend-evector!` is `ExtensibleVector-extend!`). The `&` unsafe variants,
the `check-argument-` functions and the keyword arguments are gone: optional
arguments are positional.

The `:std/vector/extensible` library implements extensible vectors,
that grow as you add elements to them, in the style of Common Lisp extensible vectors.

An extensible vector is a supporting vector and a *fill pointer*, the number of
elements in use. When it needs to grow, the supporting vector at least doubles in
size, guaranteeing constant factor size and time overhead over having known the
correct size initially. Extensible vectors do not shrink, but you can extract
the elements as a plain vector when you are done.

`ExtensibleU8Vector` and `ExtensibleBitVector` are variants specialized for
holding respectively 8-bit bytes and 1-bit bits.

::: tip To use the bindings from this module:
```scheme
(import :std/vector/extensible)
```
:::

## ExtensibleVector
### ExtensibleVector, make-ExtensibleVector, ExtensibleVector?
```scheme
(ExtensibleVector vector fill-pointer)      -> ExtensibleVector
(make-ExtensibleVector vector fill-pointer) -> ExtensibleVector
(ExtensibleVector? x)                       -> boolean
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

### ExtensibleVectorOf
```scheme
(definstance Name (ExtensibleVectorOf T))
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

### vector->ExtensibleVector, list->ExtensibleVector
```scheme
(vector->ExtensibleVector v) -> ExtensibleVector
(list->ExtensibleVector l)   -> ExtensibleVector
```

Create an extensible vector holding the elements of `v` or `l`, with the fill
pointer at the end. `vector->ExtensibleVector` uses `v` itself as the supporting
vector, without copying it.

### ExtensibleVector->vector, ExtensibleVector->list
```scheme
(ExtensibleVector->vector e) -> vector
(ExtensibleVector->list e)   -> list
```

Return a fresh vector or list of the elements of `e` before its fill pointer.

### ExtensibleVector-ref, ExtensibleVector-set!, ExtensibleVector-ref-set!
```scheme
(ExtensibleVector-ref e i)       -> value
(ExtensibleVector-set! e i x)    -> void
(ExtensibleVector-ref-set! e i x) -> void
```

Get or set the element at index `i` of `e`. The index must be below the length
of the supporting vector, which may be past the fill pointer.
`ExtensibleVector-ref-set!` is an alias that enables `(set! (ExtensibleVector-ref e i) x)`.

### ExtensibleVector-fill-pointer
```scheme
(ExtensibleVector-fill-pointer e) -> fixnum
```

Return the current fill pointer of `e`.

### ExtensibleVector-fill-pointer-set!
```scheme
(ExtensibleVector-fill-pointer-set! e fp [iv #f] [extend #t]) -> fixnum | #f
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

### ExtensibleVector-extend!
```scheme
(ExtensibleVector-extend! e ll [iv #f]) -> void
```

Make the supporting vector of `e` at least `ll` long, filling new slots with
`iv`. The fill pointer does not change.

### ExtensibleVector-push!
```scheme
(ExtensibleVector-push! e x [iv] [extend #t]) -> fixnum | #f
```

Push `x` at the end of `e`: increment the fill pointer as with
`ExtensibleVector-fill-pointer-set!` (with `iv` and `extend`), and if that
succeeds, store `x` at the old fill pointer and return that index; otherwise
return `#f`. `iv` defaults to `#f` for an `ExtensibleVector` and to `x` for
other instances of `ExtensibleVectorOf`.

### memoize-recursive-sequence
```scheme
(memoize-recursive-sequence fun init: (init []) cache: (cache (list->ExtensibleVector init))) -> procedure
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

## ExtensibleU8Vector
```scheme
(make-ExtensibleU8Vector u8vector fill-pointer) -> ExtensibleU8Vector
(ExtensibleU8Vector? x)                         -> boolean
(u8vector->ExtensibleU8Vector u8vector)         -> ExtensibleU8Vector
(string->ExtensibleU8Vector string)             -> ExtensibleU8Vector
(ExtensibleU8Vector->u8vector e)                -> u8vector
(ExtensibleU8Vector-ref e i)                    -> byte
(ExtensibleU8Vector-set! e i byte)              -> void
(ExtensibleU8Vector-ref-set! e i byte)          -> void
(ExtensibleU8Vector-fill-pointer e)             -> fixnum
(ExtensibleU8Vector-fill-pointer-set! e fp [iv 0] [extend #t]) -> fixnum | #f
(ExtensibleU8Vector-extend! e ll [iv 0])        -> void
(ExtensibleU8Vector-push! e x [iv 0] [extend #t]) -> fixnum | #f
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

## ExtensibleBitVector
```scheme
(make-ExtensibleBitVector u8vector fill-pointer) -> ExtensibleBitVector
(ExtensibleBitVector? x)                         -> boolean
(bits->ExtensibleBitVector n length)             -> ExtensibleBitVector
(ExtensibleBitVector->bits e)                    -> integer
(ExtensibleBitVector-set? e i)                   -> boolean
(ExtensibleBitVector-ref e i)                    -> 0 | 1
(ExtensibleBitVector-set! e i bit)               -> void
(ExtensibleBitVector-ref-set! e i bit)           -> void
(ExtensibleBitVector-fill-pointer e)             -> fixnum
(ExtensibleBitVector-fill-pointer-set! e fp [iv 0] [extend #t]) -> fixnum | #f
(ExtensibleBitVector-extend! e ll [iv 0])        -> void
(ExtensibleBitVector-push! e bit [iv 0] [extend #t]) -> fixnum | #f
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
