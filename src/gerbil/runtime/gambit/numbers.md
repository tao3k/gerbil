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

<!-- manual -->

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
