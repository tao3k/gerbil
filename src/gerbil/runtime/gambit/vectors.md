## Basic operations

A vector is a sequence of objects, with indices from 0. *start* is inclusive and *end* is exclusive; they default to the
start and the end of the vector. Literal vectors must not be changed.

### vector? make-vector vector

```scheme def
(vector? obj)
(make-vector k [fill])
(vector obj ...)
```

`vector?` tells whether *obj* is a vector. `make-vector` returns a new vector of *k* elements, all of them *fill* if it
is given. `vector` returns a new vector of its arguments.

```scheme
> (make-vector 3 'x)
#(x x x)
> (vector 1 "two")
#(1 "two")
```

### vector-length vector-ref vector-set!

```scheme def
(vector-length vector)
(vector-ref vector k)
(vector-set! vector k obj)
```

`vector-length` returns the number of elements, `vector-ref` the element at the index *k*, and `vector-set!` changes
that element.

```scheme
> (vector-ref #(a b c) 1)
b
> (let (v (vector 1 2 3)) (vector-set! v 0 'x) v)
#(x 2 3)
```

### vector-fill!

```scheme def
(vector-fill! vector fill [start [end]])
```

Sets the elements of the vector to *fill*.

```scheme
> (let (v (vector 1 2 3)) (vector-fill! v 0 1) v)
#(1 0 0)
```

### vector-map vector-for-each

```scheme def
(vector-map proc vector1 vector2 ...)
(vector-for-each proc vector1 vector2 ...)
```

`vector-map` returns a vector of what *proc* returns for the elements. `vector-for-each` calls *proc* for each element in
order, for its effects. With more vectors, *proc* takes an element of each, and they stop at the end of the shortest one.

```scheme
> (vector-map + #(1 2) #(10 20))
#(11 22)
```

### vector->list list->vector

```scheme def
(vector->list vector [start [end]])
(list->vector list)
```

Conversions between a vector and a list.

```scheme
> (vector->list #(a b c) 1)
(b c)
> (list->vector '(1 2))
#(1 2)
```

<!-- manual -->

## Bytevectors

A bytevector is what R7RS calls an u8vector: these procedures are the same as those named `u8vector`, and work on the same
objects.

### bytevector? make-bytevector bytevector

```scheme def
(bytevector? obj)
(make-bytevector k [byte])
(bytevector byte ...)
```

`bytevector?` tells whether *obj* is an u8vector. `make-bytevector` returns a new one of *k* bytes, all equal to *byte* if
it is given. `bytevector` returns one of its arguments, which are integers from 0 to 255.

```scheme
> (bytevector 1 2 255)
#u8(1 2 255)
> (bytevector? (u8vector 1))
#t
```

### bytevector-length bytevector-u8-ref bytevector-u8-set!

```scheme def
(bytevector-length bytevector)
(bytevector-u8-ref bytevector k)
(bytevector-u8-set! bytevector k byte)
```

The number of bytes, and access to the byte at the index *k*.

```scheme
> (bytevector-u8-ref #u8(10 20) 1)
20
```

### bytevector-append bytevector-copy bytevector-copy!

```scheme def
(bytevector-append bytevector ...)
(bytevector-copy bytevector [start [end]])
(bytevector-copy! to at from [start [end]])
```

`bytevector-append` and `bytevector-copy` return new bytevectors: all of the bytes one after the other, or a part of
them. `bytevector-copy!` copies the bytes of *from* into *to*, from the index *at*.

```scheme
> (bytevector-append #u8(1) #u8(2 3))
#u8(1 2 3)
> (bytevector-copy #u8(1 2 3) 1)
#u8(2 3)
```
