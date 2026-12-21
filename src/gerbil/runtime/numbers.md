# Numbers

<!-- Made by doc/gambit-doc.ss. Don't edit it: edit the text in doc/gambit, and run that again. -->

Numeric procedures, for all numbers and for fixnums and flonums alone, and random numbers.

These are primitives of the host, [Gambit](https://gambitscheme.org), which every Gerbil module has without an import.

## Types of numbers

### number? complex? real? rational? integer?

```scheme def
(number? obj)
(complex? obj)
(real? obj)
(rational? obj)
(integer? obj)
```

The numeric tower: each type contains the next one. `number?` and `complex?` are the same.
An inexact number without a fraction is an integer too. The infinities and `+nan.0` are real but not rational.

```scheme
> (map integer? '(3 3.0 3.5 1/2))
(#t #t #f #f)
> (rational? 1/2)
#t
> (real? 1+2i)
#f
```

### exact? inexact? exact-integer?

```scheme def
(exact? z)
(inexact? z)
(exact-integer? obj)
```

`exact?` and `inexact?` tell whether a number is exact, and raise an exception for anything but a number.
`exact-integer?` takes any object.

```scheme
> (exact? 1/3)
#t
> (inexact? 1.)
#t
> (exact-integer? 1.)
#f
```

### exact inexact exact->inexact inexact->exact

```scheme def
(exact z)
(inexact z)
(exact->inexact z)
(inexact->exact z)
```

`exact` returns the exact number equal to *z*, and `inexact` the inexact number closest to it.
`inexact->exact` and `exact->inexact` are their older names.

```scheme
> (exact .5)
1/2
> (inexact 1/4)
.25
```

### finite? infinite? nan?

```scheme def
(finite? x)
(infinite? x)
(nan? x)
```

These tell whether *x* is a finite number, one of the infinities, or `+nan.0`.

```scheme
> (finite? 1e10)
#t
> (infinite? -inf.0)
#t
> (nan? (/ 0. 0.))
#t
```

### zero? positive? negative? odd? even?

```scheme def
(zero? z)
(positive? x)
(negative? x)
(odd? n)
(even? n)
```

Tests of the sign of a number, and of the parity of an integer.

```scheme
> (map even? '(0 1 2))
(#t #f #t)
> (zero? -0.)
#t
```

## Arithmetic

### + * - /

```scheme def
(+ z ...)
(* z ...)
(- z1 z2 ...)
(/ z1 z2 ...)
```

`+` and `*` return the sum and the product of their arguments; without arguments, 0 and 1.
`-` and `/` subtract the other arguments from the first or divide it by them. With one argument they
return the opposite and the inverse. The result is exact if all of the arguments are, so dividing
integers can give a fraction. Dividing by an exact 0 raises an exception.

```scheme
> (+ 1 2 3)
6
> (- 5)
-5
> (/ 6 4)
3/2
> (/ 6 4.)
1.5
```

### abs magnitude

```scheme def
(abs x)
(magnitude z)
```

`abs` returns the absolute value of a real number. `magnitude` does the same, and takes complex numbers too.

```scheme
> (abs -7)
7
> (magnitude 3+4i)
5
```

### max min

```scheme def
(max x1 x2 ...)
(min x1 x2 ...)
```

The greatest and the least of the arguments. If any of them is inexact, so is the result.

```scheme
> (max 1 5 3)
5
> (max 1 2.)
2.
```

### quotient remainder modulo

```scheme def
(quotient n1 n2)
(remainder n1 n2)
(modulo n1 n2)
```

Integer division. `quotient` rounds toward zero. `remainder` has the sign of *n1*, and `modulo` the sign of *n2*.

```scheme
> (quotient -7 2)
-3
> (remainder -7 2)
-1
> (modulo -7 2)
1
```

### floor/ floor-quotient floor-remainder

```scheme def
(floor/ n1 n2)
(floor-quotient n1 n2)
(floor-remainder n1 n2)
```

Integer division that rounds the quotient down. `floor/` returns two values, the quotient and the remainder.
`floor-remainder` is the same as `modulo`.

```scheme
> (call-with-values (lambda () (floor/ -7 2)) list)
(-4 1)
```

### truncate/ truncate-quotient truncate-remainder

```scheme def
(truncate/ n1 n2)
(truncate-quotient n1 n2)
(truncate-remainder n1 n2)
```

Integer division that rounds the quotient toward zero. `truncate/` returns two values, the quotient and the remainder.
The other two are the same as `quotient` and `remainder`.

```scheme
> (call-with-values (lambda () (truncate/ -7 2)) list)
(-3 -1)
```

### gcd lcm

```scheme def
(gcd n ...)
(lcm n ...)
```

The greatest common divisor and the least common multiple. Without arguments, 0 and 1.

```scheme
> (gcd 12 18)
6
> (lcm 4 6)
12
```

### numerator denominator

```scheme def
(numerator q)
(denominator q)
```

The two parts of a fraction in lowest terms.

```scheme
> (numerator 6/4)
3
> (denominator 6/4)
2
```

### floor ceiling truncate round

```scheme def
(floor x)
(ceiling x)
(truncate x)
(round x)
```

These round to an integer: down, up, toward zero, and to the nearest one. `round` takes the even
integer when *x* is halfway between two. The result is exact if *x* is; use `exact` to have an exact integer from an inexact number.

```scheme
> (map round '(1.5 2.5 7/2))
(2. 2. 4)
> (floor -1.5)
-2.
> (exact (truncate -1.5))
-1
```

### rationalize

```scheme def
(rationalize x y)
```

Returns the simplest rational number that differs from *x* by no more than *y*.

```scheme
> (rationalize 3/10 1/10)
1/3
```

## Powers, exponentials and trigonometry

### square expt sqrt exact-integer-sqrt

```scheme def
(square z)
(expt z1 z2)
(sqrt z)
(exact-integer-sqrt n)
```

`square` returns *z* times itself, and `expt` returns *z1* raised to the power *z2*. `sqrt` returns the principal
square root, which is exact when *z* is an exact square, and complex when *z* is negative.
`exact-integer-sqrt` returns two values: the integer part *s* of the square root of the nonnegative exact integer
*n*, and the rest *n* - *s*².

```scheme
> (expt 2 100)
1267650600228229401496703205376
> (sqrt 16)
4
> (sqrt -4)
+2i
> (call-with-values (lambda () (exact-integer-sqrt 17)) list)
(4 1)
```

### exp log

```scheme def
(exp z)
(log z1 [z2])
```

`exp` returns *e* raised to the power *z*. `log` returns the natural logarithm of *z1*, or its logarithm in base *z2*.

```scheme
> (exp 0)
1
> (log 1)
0
```

### sin cos tan asin acos atan

```scheme def
(sin z)
(cos z)
(tan z)
(asin z)
(acos z)
(atan z)
(atan y x)
```

The trigonometric functions and their inverses, in radians. With two arguments, `atan` returns the angle of the point
(*x*, *y*), in the right quadrant.

```scheme
> (cos 0)
1
> (atan 1 -1)
2.356194490192345
```

### sinh cosh tanh asinh acosh atanh

```scheme def
(sinh z)
(cosh z)
(tanh z)
(asinh z)
(acosh z)
(atanh z)
```

The hyperbolic functions and their inverses.

```scheme
> (cosh 0.)
1.
```

## Complex numbers

### make-rectangular make-polar real-part imag-part angle conjugate

```scheme def
(make-rectangular x1 x2)
(make-polar x1 x2)
(real-part z)
(imag-part z)
(angle z)
(conjugate z)
```

`make-rectangular` makes a complex number of its real and imaginary parts, and `make-polar` of its magnitude and
angle. The next three return these parts, except for the magnitude, which `magnitude` returns. `conjugate`
returns the number with the opposite imaginary part.

```scheme
> (make-rectangular 1 2)
1+2i
> (imag-part 1+2i)
2
> (conjugate 1+2i)
1-2i
```

## Numbers and strings

### number->string string->number

```scheme def
(number->string z [radix])
(string->number string [radix])
```

`number->string` returns the external representation of *z* in the base *radix*, which defaults to 10.
`string->number` reads one, and returns `#f` if *string* isn't a number. A prefix such as `#x` in the string wins
over *radix*.

```scheme
> (number->string 255 16)
"ff"
> (string->number "ff" 16)
255
> (string->number "12a")
#f
```

## Extensions to numeric procedures

### = \< > …

```scheme def
(= z1 ...)
(< x1 ...)
(> x1 ...)
(<= x1 ...)
(>= x1 ...)
```

These procedures take any number of arguments including no argument.
This is useful to test if the elements of a list are sorted in a
particular order.  For example, testing that the list of numbers
`lst` is sorted in nondecreasing order can be done with the call
`(apply < lst)`.

## IEEE floating point arithmetic

To better conform to IEEE floating point arithmetic the standard
numeric tower is extended with these special inexact reals:

- `+inf.0`: positive infinity
- `-inf.0`: negative infinity
- `+nan.0`: “not a number”
- `-0.`: negative zero (`0.` is the positive zero)

The infinities and “not a number” are reals (i.e. `(real? +inf.0)` is `#t`) but are not rational (i.e. `(rational? +inf.0)` is `#f`).

Both zeros are numerically equal (i.e. `(= -0. 0.)` is `#t`)
but are not equivalent (i.e. `(eqv? -0. 0.)` and `(equal? -0. 0.)` are `#f`).  All numerical comparisons with “not a
number”, including `(= +nan.0 +nan.0)`, are `#f`.

## Integer square root and nth root

### integer-sqrt

```scheme def
(integer-sqrt n)
```

This procedure returns the integer part of the square root of the
nonnegative exact integer *n*.

For example:

```scheme
> (integer-sqrt 123)
11
```

### integer-nth-root

```scheme def
(integer-nth-root n1 n2)
```

This procedure returns the integer part of *n1* raised to the
power 1/*n2*, where *n1* is a nonnegative exact integer and
*n2* is a positive exact integer.

For example:

```scheme
> (integer-nth-root 100 3)
4
```

## Bitwise-operations on exact integers

The procedures defined in this section are compatible with the
withdrawn “Integer Bitwise-operation Library SRFI” (SRFI 33).  Note
that some of the procedures specified in SRFI 33 are not provided.

Most procedures in this section are specified in terms of the binary
representation of exact integers.  The two's complement representation
is assumed where an integer is composed of an infinite number of bits.
The upper section of an integer (the most significant bits) are either
an infinite sequence of ones when the integer is negative, or they are
an infinite sequence of zeros when the integer is nonnegative.

### arithmetic-shift

```scheme def
(arithmetic-shift n1 n2)
```

This procedure returns *n1* shifted to the left by *n2* bits,
that is `(floor (* n1 (expt 2 n2)))`.  Both *n1*
and *n2* must be exact integers.

For example:

```scheme
> (arithmetic-shift 1000 7)  ; n1=...0000001111101000
128000
> (arithmetic-shift 1000 -6) ; n1=...0000001111101000
15
> (arithmetic-shift -23 -3)  ; n1=...1111111111101001
-3
```

### bitwise-merge

```scheme def
(bitwise-merge n1 n2 n3)
```

This procedure returns an exact integer whose bits combine the bits
from *n2* and *n3* depending on *n1*.  The bit at index
*i* of the result depends only on the bits at index *i* in
*n1*, *n2* and *n3*: it is equal to the bit in *n2*
when the bit in *n1* is 0 and it is equal to the bit in *n3*
when the bit in *n1* is 1.  All arguments must be exact integers.

For example:

```scheme
> (bitwise-merge -4 -11 10) ; ...11111100 ...11110101 ...00001010
9
> (bitwise-merge 12 -11 10) ; ...00001100 ...11110101 ...00001010
-7
```

### bitwise-and

```scheme def
(bitwise-and n ...)
```

This procedure returns the bitwise “and” of the exact integers
*n*….  The value -1 is returned when there are no arguments.

For example:

```scheme
> (bitwise-and 6 12)  ; ...00000110 ...00001100
4
> (bitwise-and 6 -4)  ; ...00000110 ...11111100
4
> (bitwise-and -6 -4) ; ...11111010 ...11111100
-8
> (bitwise-and)
-1
```

### bitwise-andc1

```scheme def
(bitwise-andc1 n1 n2)
```

This procedure returns the bitwise “and” of the bitwise complement
of the exact integer *n1* and the exact integer *n2*.

For example:

```scheme
> (bitwise-andc1 11 26)  ; ...00001011 ...00011010
16
> (bitwise-andc1 -12 26) ; ...11110100 ...00011010
10
```

### bitwise-andc2

```scheme def
(bitwise-andc2 n1 n2)
```

This procedure returns the bitwise “and” of the exact integer
*n1* and the bitwise complement of the exact integer *n2*.

For example:

```scheme
> (bitwise-andc2 11 26)  ; ...00001011 ...00011010
1
> (bitwise-andc2 11 -27) ; ...00001011 ...11100101
10
```

### bitwise-eqv

```scheme def
(bitwise-eqv n ...)
```

This procedure returns the bitwise complement of the bitwise
“exclusive-or” of the exact integers *n*….  The value -1
is returned when there are no arguments.

For example:

```scheme
> (bitwise-eqv 6 12)  ; ...00000110 ...00001100
-11
> (bitwise-eqv 6 -4)  ; ...00000110 ...11111100
5
> (bitwise-eqv -6 -4) ; ...11111010 ...11111100
-7
> (bitwise-eqv)
-1
```

### bitwise-ior

```scheme def
(bitwise-ior n ...)
```

This procedure returns the bitwise “inclusive-or” of the exact
integers *n*….  The value 0 is returned when there are no
arguments.

For example:

```scheme
> (bitwise-ior 6 12)  ; ...00000110 ...00001100
14
> (bitwise-ior 6 -4)  ; ...00000110 ...11111100
-2
> (bitwise-ior -6 -4) ; ...11111010 ...11111100
-2
> (bitwise-ior)
0
```

### bitwise-nand

```scheme def
(bitwise-nand n1 n2)
```

This procedure returns the bitwise complement of the bitwise “and”
of the exact integer *n1* and the exact integer *n2*.

For example:

```scheme
> (bitwise-nand 11 26)  ; ...00001011 ...00011010
-11
> (bitwise-nand 11 -27) ; ...00001011 ...11100101
-2
```

### bitwise-nor

```scheme def
(bitwise-nor n1 n2)
```

This procedure returns the bitwise complement of the bitwise
“inclusive-or” of the exact integer *n1* and the exact integer
*n2*.

For example:

```scheme
> (bitwise-nor 11 26)  ; ...00001011 ...00011010
-28
> (bitwise-nor 11 -27) ; ...00001011 ...11100101
16
```

### bitwise-not

```scheme def
(bitwise-not n)
```

This procedure returns the bitwise complement of the exact integer
*n*.

For example:

```scheme
> (bitwise-not 3)  ; ...00000011
-4
> (bitwise-not -1) ; ...11111111
0
```

### bitwise-orc1

```scheme def
(bitwise-orc1 n1 n2)
```

This procedure returns the bitwise “inclusive-or” of the bitwise
complement of the exact integer *n1* and the exact integer
*n2*.

For example:

```scheme
> (bitwise-orc1 11 26)  ; ...00001011 ...00011010
-2
> (bitwise-orc1 -12 26) ; ...11110100 ...00011010
27
```

### bitwise-orc2

```scheme def
(bitwise-orc2 n1 n2)
```

This procedure returns the bitwise “inclusive-or” of the exact
integer *n1* and the bitwise complement of the exact integer
*n2*.

For example:

```scheme
> (bitwise-orc2 11 26)  ; ...00001011 ...00011010
-17
> (bitwise-orc2 11 -27) ; ...00001011 ...11100101
27
```

### bitwise-xor

```scheme def
(bitwise-xor n ...)
```

This procedure returns the bitwise “exclusive-or” of the exact
integers *n*….  The value 0 is returned when there are no
arguments.

For example:

```scheme
> (bitwise-xor 6 12)  ; ...00000110 ...00001100
10
> (bitwise-xor 6 -4)  ; ...00000110 ...11111100
-6
> (bitwise-xor -6 -4) ; ...11111010 ...11111100
6
> (bitwise-xor)
0
```

### bit-count

```scheme def
(bit-count n)
```

This procedure returns the bit count of the exact integer *n*.  If
*n* is nonnegative, the bit count is the number of 1 bits in the
two's complement representation of *n*.  If *n* is negative,
the bit count is the number of 0 bits in the two's complement
representation of *n*.

For example:

```scheme
> (bit-count 0)   ; ...00000000
0
> (bit-count 1)   ; ...00000001
1
> (bit-count 2)   ; ...00000010
1
> (bit-count 3)   ; ...00000011
2
> (bit-count 4)   ; ...00000100
1
> (bit-count -23) ; ...11101001
3
```

### integer-length

```scheme def
(integer-length n)
```

This procedure returns the bit length of the exact integer *n*.
If *n* is a positive integer the bit length is one more than the
index of the highest 1 bit (the least significant bit is at index 0).
If *n* is a negative integer the bit length is one more than the
index of the highest 0 bit.  If *n* is zero, the bit length is 0.

For example:

```scheme
> (integer-length 0)   ; ...00000000
0
> (integer-length 1)   ; ...00000001
1
> (integer-length 2)   ; ...00000010
2
> (integer-length 3)   ; ...00000011
2
> (integer-length 4)   ; ...00000100
3
> (integer-length -23) ; ...11101001
5
```

### bit-set?

```scheme def
(bit-set? n1 n2)
```

This procedure returns a boolean indicating if the bit at index
*n1* of *n2* is set (i.e. equal to 1) or not.  Both *n1*
and *n2* must be exact integers, and *n1* must be
nonnegative.

For example:

```scheme
> (map (lambda (i) (bit-set? i -23)) ; ...11101001
       '(7 6 5 4 3 2 1 0))
(#t #t #t #f #t #f #f #t)
```

### any-bits-set?

```scheme def
(any-bits-set? n1 n2)
```

This procedure returns a boolean indicating if the bitwise and
of *n1* and *n2* is different from zero or not.  This procedure
is implemented more efficiently than the naive definition:

```scheme
(define (any-bits-set? n1 n2) (not (zero? (bitwise-and n1 n2))))
```

For example:

```scheme
> (any-bits-set? 5 10)   ; ...00000101 ...00001010
#f
> (any-bits-set? -23 32) ; ...11101001 ...00100000
#t
```

### all-bits-set?

```scheme def
(all-bits-set? n1 n2)
```

This procedure returns a boolean indicating if the bitwise and
of *n1* and *n2* is equal to *n1* or not.  This procedure
is implemented more efficiently than the naive definition:

```scheme
(define (all-bits-set? n1 n2) (= n1 (bitwise-and n1 n2)))
```

For example:

```scheme
> (all-bits-set? 1 3) ; ...00000001 ...00000011
#t
> (all-bits-set? 7 3) ; ...00000111 ...00000011
#f
```

### first-set-bit

```scheme def
(first-set-bit n)
```

This procedure returns the bit index of the least significant bit of
*n* equal to 1 (which is also the number of 0 bits that are below
the least significant 1 bit).  This procedure returns `-1` when
*n* is zero.

For example:

```scheme
> (first-set-bit 24) ; ...00011000
3
> (first-set-bit 0)  ; ...00000000
-1
```

### extract-bit-field test-bit-field? clear-bit-field …

```scheme def
(extract-bit-field n1 n2 n3)
(test-bit-field? n1 n2 n3)
(clear-bit-field n1 n2 n3)
(replace-bit-field n1 n2 n3 n4)
(copy-bit-field n1 n2 n3 n4)
```

These procedures operate on a bit-field which is *n1* bits wide
starting at bit index *n2*.  All arguments must be exact integers
and *n1* and *n2* must be nonnegative.

The procedure `extract-bit-field` returns the bit-field of
*n3* shifted to the right so that the least significant bit of the
bit-field is the least significant bit of the result.

The procedure `test-bit-field?` returns `#t` if any bit in
the bit-field of *n3* is equal to 1, otherwise `#f` is
returned.

The procedure `clear-bit-field` returns *n3* with all bits
in the bit-field replaced with 0.

The procedure `replace-bit-field` returns *n4* with the
bit-field replaced with the least-significant *n1* bits of
*n3*.

The procedure `copy-bit-field` returns *n4* with the
bit-field replaced with the (same index and size) bit-field in
*n3*.

For example:

```scheme
> (extract-bit-field 5 2 -37)    ; ...11011011
22
> (test-bit-field? 5 2 -37)      ; ...11011011
#t
> (test-bit-field? 1 2 -37)      ; ...11011011
#f
> (clear-bit-field 5 2 -37)      ; ...11011011
-125
> (replace-bit-field 5 2 -6 -37) ; ...11111010 ...11011011
-21
> (copy-bit-field 5 2 -6 -37)    ; ...11111010 ...11011011
-5
```

## Fixnum specific operations

### fixnum?

```scheme def
(fixnum? obj)
```

### fx\*

```scheme def
(fx* n1 ...)
```

### fx+

```scheme def
(fx+ n1 ...)
```

### fx-

```scheme def
(fx- n1 n2 ...)
```

### fx\<

```scheme def
(fx< n1 ...)
```

### fx\<=

```scheme def
(fx<= n1 ...)
```

### fx=

```scheme def
(fx= n1 ...)
```

### fx>

```scheme def
(fx> n1 ...)
```

### fx>=

```scheme def
(fx>= n1 ...)
```

### fxabs

```scheme def
(fxabs n)
```

### fxand

```scheme def
(fxand n1 ...)
```

### fxandc1

```scheme def
(fxandc1 n1 n2)
```

### fxandc2

```scheme def
(fxandc2 n1 n2)
```

### fxarithmetic-shift

```scheme def
(fxarithmetic-shift n1 n2)
```

### fxarithmetic-shift-left

```scheme def
(fxarithmetic-shift-left n1 n2)
```

### fxarithmetic-shift-right

```scheme def
(fxarithmetic-shift-right n1 n2)
```

### fxbit-count

```scheme def
(fxbit-count n)
```

### fxbit-set?

```scheme def
(fxbit-set? n1 n2)
```

### fxeqv

```scheme def
(fxeqv n1 ...)
```

### fxeven?

```scheme def
(fxeven? n)
```

### fxfirst-set-bit

```scheme def
(fxfirst-set-bit n)
```

### fxif

```scheme def
(fxif n1 n2 n3)
```

### fxior

```scheme def
(fxior n1 ...)
```

### fxlength

```scheme def
(fxlength n)
```

### fxmax

```scheme def
(fxmax n1 n2 ...)
```

### fxmin

```scheme def
(fxmin n1 n2 ...)
```

### fxmodulo

```scheme def
(fxmodulo n1 n2)
```

### fxnegative?

```scheme def
(fxnegative? n)
```

### fxnand

```scheme def
(fxnand n1 n2)
```

### fxnor

```scheme def
(fxnor n1 n2)
```

### fxnot

```scheme def
(fxnot n)
```

### fxodd?

```scheme def
(fxodd? n)
```

### fxorc1

```scheme def
(fxorc1 n1 n2)
```

### fxorc2

```scheme def
(fxorc2 n1 n2)
```

### fxpositive?

```scheme def
(fxpositive? n)
```

### fxquotient

```scheme def
(fxquotient n1 n2)
```

### fxremainder

```scheme def
(fxremainder n1 n2)
```

### fxwrap\*

```scheme def
(fxwrap* n1 ...)
```

### fxwrap+

```scheme def
(fxwrap+ n1 ...)
```

### fxwrap-

```scheme def
(fxwrap- n1 n2 ...)
```

### fxwrapabs

```scheme def
(fxwrapabs n)
```

### fxwraparithmetic-shift

```scheme def
(fxwraparithmetic-shift n1 n2)
```

### fxwraparithmetic-shift-left

```scheme def
(fxwraparithmetic-shift-left n1 n2)
```

### fxwraplogical-shift-right

```scheme def
(fxwraplogical-shift-right n1 n2)
```

### fxwrapquotient

```scheme def
(fxwrapquotient n1 n2)
```

### fxxor

```scheme def
(fxxor n1 ...)
```

### fxzero?

```scheme def
(fxzero? n)
```

### fxsquare

```scheme def
(fxsquare n)
```

### fxwrapsquare

```scheme def
(fxwrapsquare n)
```

### fixnum-overflow-exception? fixnum-overflow-exception-procedure fixnum-overflow-exception-arguments

```scheme def
(fixnum-overflow-exception? obj)
(fixnum-overflow-exception-procedure exc)
(fixnum-overflow-exception-arguments exc)
```

Fixnum-overflow-exception objects are raised by some of the fixnum
specific procedures when the result is larger than can fit in a
fixnum.  The parameter *exc* must be a fixnum-overflow-exception
object.

The procedure `fixnum-overflow-exception?` returns
`#t` when *obj* is a fixnum-overflow-exception
object and `#f` otherwise.

The procedure `fixnum-overflow-exception-procedure`
returns the procedure that raised *exc*.

The procedure `fixnum-overflow-exception-arguments`
returns the list of arguments of the procedure that raised *exc*.

For example:

```scheme
> (define (handler exc)
    (if (fixnum-overflow-exception? exc)
        (list (fixnum-overflow-exception-procedure exc)
              (fixnum-overflow-exception-arguments exc))
        'not-fixnum-overflow-exception))
> (with-exception-catcher
    handler
    (lambda () (fx* 10000000000 10000000000)))
(#<procedure #2 fx*> (10000000000 10000000000))
```

## Flonum specific operations

### flonum?

```scheme def
(flonum? obj)
```

### fixnum->flonum

```scheme def
(fixnum->flonum n)
```

### fl\*

```scheme def
(fl* x1 ...)
```

### fl+

```scheme def
(fl+ x1 ...)
```

### fl-

```scheme def
(fl- x1 x2 ...)
```

### fl/

```scheme def
(fl/ x1 x2)
```

### fl\<

```scheme def
(fl< x1 ...)
```

### fl\<=

```scheme def
(fl<= x1 ...)
```

### fl=

```scheme def
(fl= x1 ...)
```

### fl>

```scheme def
(fl> x1 ...)
```

### fl>=

```scheme def
(fl>= x1 ...)
```

### flabs

```scheme def
(flabs x)
```

### flacos

```scheme def
(flacos x)
```

### flasin

```scheme def
(flasin x)
```

### flatan flatan

```scheme def
(flatan x)
(flatan y x)
```

### flceiling

```scheme def
(flceiling x)
```

### flcos

```scheme def
(flcos x)
```

### fldenominator

```scheme def
(fldenominator x)
```

### fleven?

```scheme def
(fleven? x)
```

### flexp

```scheme def
(flexp x)
```

### flexpt

```scheme def
(flexpt x y)
```

### flhypot

```scheme def
(flhypot x y)
```

### flfinite?

```scheme def
(flfinite? x)
```

### flfloor

```scheme def
(flfloor x)
```

### flinfinite?

```scheme def
(flinfinite? x)
```

### flinteger?

```scheme def
(flinteger? x)
```

### fllog

```scheme def
(fllog x)
```

### flmax

```scheme def
(flmax x1 x2 ...)
```

### flmin

```scheme def
(flmin x1 x2 ...)
```

### flnan?

```scheme def
(flnan? x)
```

### flnegative?

```scheme def
(flnegative? x)
```

### flnumerator

```scheme def
(flnumerator x)
```

### flodd?

```scheme def
(flodd? x)
```

### flpositive?

```scheme def
(flpositive? x)
```

### flround

```scheme def
(flround x)
```

### flsin

```scheme def
(flsin x)
```

### flsqrt

```scheme def
(flsqrt x)
```

### fltan

```scheme def
(fltan x)
```

### fltruncate

```scheme def
(fltruncate x)
```

### flzero?

```scheme def
(flzero? x)
```

### fl+\*

```scheme def
(fl+* x1 x2 x3)
```

### flacosh

```scheme def
(flacosh x)
```

### flasinh

```scheme def
(flasinh x)
```

### flatanh

```scheme def
(flatanh x)
```

### flcosh

```scheme def
(flcosh x)
```

### flexpm1

```scheme def
(flexpm1 x)
```

### flilogb

```scheme def
(flilogb x)
```

### fllog1p

```scheme def
(fllog1p x)
```

### flscalbn

```scheme def
(flscalbn x)
```

### flsinh

```scheme def
(flsinh x)
```

### flsquare

```scheme def
(flsquare x)
```

### fltanh

```scheme def
(fltanh x)
```

## Pseudo random numbers

The procedures and variables defined in this section are compatible
with the “Sources of Random Bits SRFI” (SRFI 27).  The
implementation is based on Pierre L'Ecuyer's MRG32k3a pseudo random
number generator.  At the heart of SRFI 27's interface is the random
source type which encapsulates the state of a pseudo random number
generator.  The state of a random source object changes every time a
pseudo random number is generated from this random source object.

### default-random-source

```scheme def
(default-random-source)
```

The global variable `default-random-source` is bound to the
random source object which is used by the `random-integer`,
`random-real`, `random-u8vector` and `random-f64vector`
procedures.

### random-integer

```scheme def
(random-integer n)
```

This procedure returns a pseudo random exact integer in the range 0 to
*n*-1.  The random source object in the global variable
`default-random-source` is used to generate this number.  The
parameter *n* must be a positive exact integer.

For example:

```scheme
> (random-integer 100)
24
> (random-integer 100)
2
> (random-integer 10000000000000000000000000000000000000000)
6143360270902284438072426748425263488507
```

### random-real

```scheme def
(random-real)
```

This procedure returns a pseudo random inexact real between, but not
including, 0 and 1.  The random source object in the global variable
`default-random-source` is used to generate this number.

For example:

```scheme
> (random-real)
.24230672079133753
> (random-real)
.02317001922506932
```

### random-u8vector

```scheme def
(random-u8vector n)
```

This procedure returns a u8vector of length *n* containing pseudo
random exact integers in the range 0 to 255.  The random source object
in the global variable `default-random-source` is used to
generate these numbers.  The parameter *n* must be a nonnegative
exact integer.

For example:

```scheme
> (random-u8vector 10)
#u8(200 53 29 202 3 85 208 187 73 219)
```

### random-f64vector

```scheme def
(random-f64vector n)
```

This procedure returns a f64vector of length *n* containing pseudo
random inexact reals between, but not including, 0 and 1.  The random
source object in the global variable `default-random-source` is
used to generate these numbers.  The parameter *n* must be a nonnegative
exact integer.

For example:

```scheme
> (random-f64vector 3)
#f64(.7145854494613069 .47089632669147946 .5400124875182746)
```

### make-random-source

```scheme def
(make-random-source)
```

This procedure returns a new random source object initialized to a
predetermined state (to initialize to a pseudo random state the
procedure `random-source-randomize!` should be called).

For example:

```scheme
> (define rs (make-random-source))
> ((random-source-make-integers rs) 10000000)
8583952
```

### random-source?

```scheme def
(random-source? obj)
```

This procedure returns `#t` when *obj* is a random source
object and `#f` otherwise.

For example:

```scheme
> (random-source? default-random-source)
#t
> (random-source? 123)
#f
```

### random-source-state-ref random-source-state-set!

```scheme def
(random-source-state-ref random-source)
(random-source-state-set! random-source state)
```

The procedure `random-source-state-ref` extracts the state of
the random source object *random-source* and returns a vector
containing the state.

The procedure `random-source-state-set!` restores the state of
the random source object *random-source* to *state* which must
be a vector returned from a call to the procedure
`random-source-state-ref`.

For example:

```scheme
> (define s (random-source-state-ref default-random-source))
> (random-integer 10000000000000000000000000000000000000000)
7583880188903074396261960585615270693321
> (random-source-state-set! default-random-source s)
> (random-integer 10000000000000000000000000000000000000000)
7583880188903074396261960585615270693321
```

### random-source-randomize! random-source-pseudo-randomize!

```scheme def
(random-source-randomize! random-source)
(random-source-pseudo-randomize! random-source i j)
```

These procedures change the state of the random source object
*random-source*.  The procedure `random-source-randomize!`
sets the random source object to a state that depends on the current
time (which for typical uses can be considered to randomly initialize
the state).  The procedure `random-source-pseudo-randomize!`
sets the random source object to a state that is determined only by
the current state and the nonnegative exact integers *i* and
*j*.  For both procedures the value returned is unspecified.

For example:

```scheme
> (define s (random-source-state-ref default-random-source))
> (random-source-pseudo-randomize! default-random-source 5 99)
> (random-integer 10000000000000000000000000000000000000000)
9816755163910623041601722050112674079767
> (random-source-state-set! default-random-source s)
> (random-source-pseudo-randomize! default-random-source 5 99)
> (random-integer 10000000000000000000000000000000000000000)
9816755163910623041601722050112674079767
> (random-source-pseudo-randomize! default-random-source 5 99)
> (random-integer 10000000000000000000000000000000000000000)
9816755163910623041601722050112674079767
> (random-source-state-set! default-random-source s)
> (random-source-randomize! default-random-source)
> (random-integer 10000000000000000000000000000000000000000)
2271441220851914333384493143687768110622
> (random-source-state-set! default-random-source s)
> (random-source-randomize! default-random-source)
> (random-integer 10000000000000000000000000000000000000000)
6247966138948323029033944059178072366895
```

### random-source-make-integers

```scheme def
(random-source-make-integers random-source)
```

This procedure returns a procedure for generating pseudo random exact
integers using the random source object *random-source*.  The
returned procedure accepts a single parameter *n*, a positive
exact integer, and returns a pseudo random exact integer in the range
0 to *n*-1.

For example:

```scheme
> (define rs (make-random-source))
> (define ri (random-source-make-integers rs))
> (ri 10000000)
8583952
> (ri 10000000)
2879793
```

### random-source-make-reals

```scheme def
(random-source-make-reals random-source [precision])
```

This procedure returns a procedure for generating pseudo random
inexact reals using the random source object *random-source*.  The
returned procedure accepts no parameters and returns a pseudo random
inexact real between, but not including, 0 and 1.  The optional parameter
*precision* specifies an upper bound on the minimum amount by which two
generated pseudo-random numbers can be separated.

For example:

```scheme
> (define rs (make-random-source))
> (define rr (random-source-make-reals rs))
> (rr)
.857402537562821
> (rr)
.2876463473845367
```

### random-source-make-u8vectors

```scheme def
(random-source-make-u8vectors random-source)
```

This procedure returns a procedure for generating pseudo random
u8vectors using the random source object *random-source*.  The
returned procedure accepts a single parameter *n*, a nonnegative
exact integer, and returns a u8vector of length *n* containing
pseudo random exact integers in the range 0 to 255.

For example:

```scheme
> (define rs (make-random-source))
> (define rv (random-source-make-u8vectors rs))
> (rv 10)
#u8(200 53 29 202 3 85 208 187 73 219)
> (rv 10)
#u8(113 8 182 120 138 103 53 192 40 176)
```

### random-source-make-f64vectors

```scheme def
(random-source-make-f64vectors random-source [precision])
```

This procedure returns a procedure for generating pseudo random
f64vectors using the random source object *random-source*.  The
returned procedure accepts a single parameter *n*, a nonnegative
exact integer, and returns an f64vector of length *n* containing
pseudo random inexact reals between, but not including, 0 and 1.
The optional parameter *precision* specifies an upper bound on the
minimum amount by which two generated pseudo-random numbers can be separated.

For example:

```scheme
> (define rs (make-random-source))
> (define rv (random-source-make-f64vectors rs))
> (rv 3)
#f64(.7342236104231586 .2876463473845367 .8574025375628211)
> (rv 3)
#f64(.013863292728449427 .33449296573515447 .8162050798467028)
```

## Division

Division procedures in SRFI 141 that are not in R7RS.

### balanced-quotient

```scheme def
(balanced-quotient n1 n2)
```

### balanced-remainder

```scheme def
(balanced-remainder n1 n2)
```

### balanced/

```scheme def
(balanced/ n1 n2)
```

### ceiling-quotient

```scheme def
(ceiling-quotient n1 n2)
```

### ceiling-remainder

```scheme def
(ceiling-remainder n1 n2)
```

### ceiling/

```scheme def
(ceiling/ n1 n2)
```

### euclidean-quotient

```scheme def
(euclidean-quotient n1 n2)
```

### euclidean-remainder

```scheme def
(euclidean-remainder n1 n2)
```

### euclidean/

```scheme def
(euclidean/ n1 n2)
```

### round-quotient

```scheme def
(round-quotient n1 n2)
```

### round-remainder

```scheme def
(round-remainder n1 n2)
```

### round/

```scheme def
(round/ n1 n2)
```

## More operations on bits

These work on exact integers in two's complement, as the bitwise operations above do. Bit 0 is the least
significant one. A field is the bits from *start*, inclusive, to *end*, exclusive. They follow SRFI 151.

### bits bits->list list->bits bits->vector vector->bits

```scheme def
(bits bool ...)
(bits->list i [len])
(list->bits list)
(bits->vector i [len])
(vector->bits vector)
```

Conversions between an integer and its bits as booleans, the least significant first. *len* is the number of bits to
take, which defaults to the length of *i*.

```scheme
> (bits #t #f #t)
5
> (bits->list 5)
(#t #f #t)
> (bits->list 5 5)
(#t #f #t #f #f)
> (vector->bits #(#t #t))
3
```

### any-bit-set? every-bit-set?

```scheme def
(any-bit-set? test-bits i)
(every-bit-set? test-bits i)
```

Whether any or all of the bits that are set in *test-bits* are set in *i*.

```scheme
> (any-bit-set? 6 4)
#t
> (every-bit-set? 6 4)
#f
```

### copy-bit bit-swap

```scheme def
(copy-bit ind i bool)
(bit-swap ind1 ind2 i)
```

`copy-bit` returns *i* with the bit at *ind* set if *bool* is true, and cleared otherwise. `bit-swap` returns *i* with
two of its bits exchanged.

```scheme
> (copy-bit 1 0 #t)
2
> (bit-swap 0 2 4)
1
```

### bitwise-if

```scheme def
(bitwise-if x y z)
```

Merges two integers: the bits of *y* where *x* has a 1, and those of *z* where it has a 0.

```scheme
> (bitwise-if 12 10 5)
9
```

### bit-field bit-field-any? bit-field-every?

```scheme def
(bit-field i start end)
(bit-field-any? i start end)
(bit-field-every? i start end)
```

`bit-field` returns the field of *i*, shifted down to bit 0. The others tell whether any or all of its bits are set.

```scheme
> (bit-field 214 2 6)
5
> (bit-field-any? 8 0 3)
#f
> (bit-field-every? 7 0 3)
#t
```

### bit-field-clear bit-field-set

```scheme def
(bit-field-clear i start end)
(bit-field-set i start end)
```

These return *i* with all of the bits of the field cleared or set.

```scheme
> (bit-field-clear 15 1 3)
9
> (bit-field-set 0 1 3)
6
```

### bit-field-replace bit-field-replace-same

```scheme def
(bit-field-replace dest source start end)
(bit-field-replace-same dest source start end)
```

These return *dest* with another field. `bit-field-replace` takes it from the least significant bits of *source*, and
`bit-field-replace-same` from the same place in *source*.

```scheme
> (bit-field-replace 0 3 1 3)
6
> (bit-field-replace-same 0 3 1 3)
2
```

### bit-field-rotate bit-field-reverse

```scheme def
(bit-field-rotate n count start end)
(bit-field-reverse i start end)
```

`bit-field-rotate` rotates the bits of the field by *count* places, toward the most significant bit if *count* is
positive. `bit-field-reverse` reverses their order.

```scheme
> (bit-field-rotate 6 1 0 4)
12
> (bit-field-reverse 1 0 4)
8
```

### bitwise-fold bitwise-for-each bitwise-unfold

```scheme def
(bitwise-fold proc seed i)
(bitwise-for-each proc i)
(bitwise-unfold stop? mapper successor seed)
```

`bitwise-fold` calls *proc* with each bit of *i*, as a boolean, and the result of the call before, which is *seed* at
first. `bitwise-for-each` calls *proc* with each bit. Both start at the least significant bit. `bitwise-unfold` makes
an integer: until (*stop?* *state*) is true, it adds the bit (*mapper* *state*) and goes on with (*successor* *state*).

```scheme
> (bitwise-fold cons '() 5)
(#t #f #t)
> (bitwise-unfold (lambda (i) (= i 4)) even? (lambda (i) (+ i 1)) 0)
5
```

### make-bitwise-generator

```scheme def
(make-bitwise-generator i)
```

Returns a procedure without parameters that returns the next bit of *i* at each call, from the least significant one.
It never ends: after the bits of *i* come those of its sign.

```scheme
> (let (next (make-bitwise-generator 2)) (let* ((a (next)) (b (next)) (c (next))) (list a b c)))
(#f #t #f)
```

---

This page is made from the manual of [Gambit](https://gambitscheme.org), changed to have only what Gerbil exports, with additions by the
Gerbil contributors.
Copyright © 1994-2026 Marc Feeley.

Permission is granted to make and distribute verbatim copies of this manual provided the copyright notice and this
permission notice are preserved on all copies.

Permission is granted to copy and distribute modified versions of this manual under the conditions for verbatim
copying, provided that the entire resulting derived work is distributed under the terms of a permission notice
identical to this one.

Permission is granted to copy and distribute translations of this manual into another language, under the above
conditions for modified versions, except that this permission notice may be stated in a translation approved by the
copyright holder.
