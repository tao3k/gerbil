# Miscellaneous Number Functions

## Overview

`:std/number/misc` provides extrema that preserve exactness, counters,
integer range checks and conversions, binary search, and modular arithmetic.

```scheme
(import :std/number/misc)
```

Gerbil already provides the integer division procedures of [SRFI 141](https://srfi.schemers.org/srfi-141/)
and the bitwise operations of [SRFI 151](https://srfi.schemers.org/srfi-151/)
through Gambit. Its floating-point operations cover only part of
[SRFI 144](https://srfi.schemers.org/srfi-144/).

### Extended Real Number Line

The extended real line includes `-inf.0` and `+inf.0`. The procedures
`xmin` and `xmax` return the selected argument with its exactness intact.
For example, `(xmax -inf.0 (+ 1 (expt 2 54)))` returns the exact integer
`18014398509481985`, whereas `max` rounds it to `1.8014398509481984e16`.
Both procedures accept zero arguments.

### Divisibility and modular arithmetic

These procedures do not run in constant time. Avoid using them with secret
operands in cryptographic code.

## Exports

| Binding | Purpose |
| --- | --- |
| [`increment!`](#increment-pre-increment-post-increment-decrement-pre-decrement-post-decrement), [`pre-increment!`](#increment-pre-increment-post-increment-decrement-pre-decrement-post-decrement), [`post-increment!`](#increment-pre-increment-post-increment-decrement-pre-decrement-post-decrement), [`decrement!`](#increment-pre-increment-post-increment-decrement-pre-decrement-post-decrement), [`pre-decrement!`](#increment-pre-increment-post-increment-decrement-pre-decrement-post-decrement), [`post-decrement!`](#increment-pre-increment-post-increment-decrement-pre-decrement-post-decrement) | Update a counter. |
| [`xmax`](#xmax) | Select the maximum. |
| [`xmin`](#xmin) | Select the minimum. |
| [`bezout`](#bezout) | Compute Bézout coefficients. |
| [`div-mod`](#div-mod) | Divide modulo an integer. |
| [`divides?`](#divides) | Test divisibility. |
| [`factor-out-powers-of-2`](#factor-out-powers-of-2-factor-out-powers), [`factor-out-powers`](#factor-out-powers-of-2-factor-out-powers) | Extract repeated factors. |
| [`floor-align`](#floor-align-ceiling-align), [`ceiling-align`](#floor-align-ceiling-align) | Align to a boundary. |
| [`for-each-integer`](#for-each-integer) | Iterate over integers. |
| [`fractional-part`](#fractional-part) | Extract the fractional part. |
| [`half`](#half) | Divide by two. |
| [`integer-digit-count`](#integer-digit-count) | Count digits in a base. |
| [`integer-log`](#integer-log) | Compute an integer logarithm. |
| [`integer-part`](#integer-part) | Extract the integral part. |
| [`invert-mod`](#invert-mod) | Compute a modular inverse. |
| [`least-integer`](#least-integer) | Find the first satisfying integer. |
| [`make-counter`](#make-counter) | Create a counter. |
| [`mult-expt-mod`](#mult-expt-mod-expt-mod), [`expt-mod`](#mult-expt-mod-expt-mod) | Exponentiate modulo an integer. |
| [`mult-mod`](#mult-mod) | Multiply modulo an integer. |
| [`n-bits->n-u8`](#n-bits-n-u8) | Count bytes for a bit width. |
| [`normalize-uint`](#normalize-uint-normalize-sint), [`normalize-sint`](#normalize-uint-normalize-sint) | Normalize an integer. |
| [`not-zero?`](#not-zero) | Test for a nonzero value. |
| [`positive-integer?`](#positive-integer) | Test for a positive integer. |
| [`power-of-2?`](#power-of-2) | Test for a power of two. |
| [`real->sign`](#real-sign) | Determine the sign. |
| [`sint-of-length?`](#sint-of-length) | Check a signed width. |
| [`sint?`](#sint) | Recognize a signed integer. |
| [`uint-below?`](#uint-below) | Check an upper bound. |
| [`uint-length-in-u8`](#uint-length-in-u8-sint-length-in-u8), [`sint-length-in-u8`](#uint-length-in-u8-sint-length-in-u8) | Measure an integer in bytes. |
| [`uint-of-length?`](#uint-of-length) | Check an unsigned width. |
| [`uint1?`](#uint8), [`uint8?`](#uint8), [`uint16?`](#uint8), [`uint32?`](#uint8), [`uint64?`](#uint8), [`sint8?`](#uint8), [`sint16?`](#uint8), [`sint32?`](#uint8), [`sint64?`](#uint8) | Test a fixed-width range. |
| [`uint?`](#uint) | Recognize an unsigned integer. |
| [`xmax!`](#xmax-1) | Update a maximum. |
| [`xmax/list`](#xmaxlist) | Find a list maximum. |
| [`xmax/map`](#xmaxmap) | Find a maximum after mapping. |
| [`xmin!`](#xmin-1) | Update a minimum. |
| [`xmin/list`](#xminlist) | Find a list minimum. |
| [`xmin/map`](#xminmap) | Find a minimum after mapping. |

## Reference

### Macros

#### increment!, pre-increment!, post-increment!, decrement!, pre-decrement!, post-decrement!

```scheme def
(increment! place)
(increment! place increment ...)
(pre-increment! place)
(pre-increment! place increment ...)
(post-increment! place)
(post-increment! place increment ...)
(decrement! place)
(decrement! place decrement ...)
(pre-decrement! place)
(pre-decrement! place decrement ...)
(post-decrement! place)
(post-decrement! place decrement ...)
```

These macros add or subtract the given amounts, defaulting to 1.
`increment!` and `decrement!` return `#!void`. The `pre-` forms return
the new value and the `post-` forms return the old value.
Use a place without side effects, as the expansion can evaluate it more than once.

#### xmax!

```scheme def
(xmax! place x ...)
```

Update `place` to the maximum of its current value and the supplied arguments.

#### xmin!

```scheme def
(xmin! place x ...)
```

Update `place` to the minimum of its current value and the supplied arguments.

### Procedures

#### bezout

```scheme def
(def (bezout (a : :integer) (b : :integer))
  => (:- (Values :integer :integer :integer)))
```

Return Bézout coefficients `x` and `y` followed by the greatest common
divisor `d`, satisfying `a*x + b*y = d`.

```scheme
> (values->list (bezout 250 100))
(1 -2 50)
```

#### div-mod

```scheme def
(def (div-mod (a : :integer)
              (b : :integer)
              (n :~ not-zero? : :integer))
  => :integer)
```

Return a solution `x` of `b*x ≡ a (mod n)` for nonzero `n`.
A solution exists exactly when `gcd(b,n)` divides `a`. Otherwise the
procedure raises an error. The result is unique modulo `n/gcd(b,n)`.

For example, 6 has no inverse modulo 15, but 6 times 2 is 12.
All solutions differ by multiples of 5.

```scheme
> (modulo (div-mod 12 6 15) 5)
2
```

#### divides?

```scheme def
(def (divides? (f : :integer) (n :~ uint? :- :integer))
  => :boolean)
```

For an integer `f` and a nonnegative integer `n`, test whether `n = f*g`
for some integer `g`. In particular, zero divides only zero.

#### factor-out-powers-of-2, factor-out-powers

```scheme def
(def (factor-out-powers-of-2 (n :~ not-zero? : :integer))
  => (Values :integer :fixnum))
(def (factor-out-powers (a :~ not-zero? : :integer)
                        (b :~ valid-base? :- :integer))
  => (Values :integer :integer))
```

For a nonzero integer `a` and an integer base `b >= 2`, return `q` and
`k` such that `a = q*b^k` and `k` is as large as possible.
The first procedure specializes the operation to base 2, so `q` is odd.

```scheme
> (values->list (factor-out-powers-of-2 -40))
(-5 3)
> (values->list (factor-out-powers 1000 5))
(8 3)
```

#### floor-align, ceiling-align

```scheme def
(def (floor-align (n : :integer) (alignment : :integer))
  => :integer)
(def (ceiling-align (n : :integer) (alignment : :integer))
  => :integer)
```

For a positive integer `alignment`, round the integer `n` down or up,
respectively, to a multiple of `alignment`. A negative alignment reverses
the directions. The alignment must be nonzero.

::: tip Examples:
```scheme
> (floor-align 20 10)
20
> (floor-align 25 10)
20
> (floor-align 25 -10)
30
> (ceiling-align 20 10)
20
> (ceiling-align 25 10)
30
> (ceiling-align 25 -10)
20
```
:::

#### for-each-integer

```scheme def
(def (for-each-integer (fun : :procedure) (from : :integer) (below : :integer))
  => :void)
```

Given `fun` a function of one argument, call `fun` with each successive increasing integer
starting with `from` up to and not including `below`.

#### fractional-part

```scheme def
(def (fractional-part (real : :real))
  => :real)
```

Return `(- x (integer-part x))`. The fractional part of a negative
noninteger is negative.

```scheme
> (integer-part -7/3)
-2
> (fractional-part -7/3)
-1/3
```

#### half

```scheme def
(definline (half (n : :integer))
  => :integer)
```

Given an integer `n`, return half of `n` if it is even, or half of `n-1` if it is odd.

#### integer-digit-count

```scheme def
(def (integer-digit-count (a : :integer) (b :~ valid-base? :- :integer))
  => :integer)
```

Count the digits of `(abs a)` in integer base `b >= 2`, excluding the
sign. Zero has one digit.

```scheme
> (integer-log 999 10)
2
> (integer-digit-count -1000 10)
4
```

#### integer-log

```scheme def
(def (integer-log (a :~ positive-integer? :- :integer)
                  (b :~ valid-base? :- :integer))
  => :integer)
```

For a positive integer `a` and an integer base `b >= 2`, return the
largest integer `k` such that `b^k <= a`.

#### integer-part

```scheme def
(def (integer-part (real : :real))
  => :integer)
```

Truncate the finite real number `x` toward zero and return an exact integer.

#### invert-mod

```scheme def
(def (invert-mod (a : :integer) (n :~ not-zero? : :integer))
  => :integer)
```

Return an integer `x` such that `a*x` is congruent to 1 modulo `n`.
The modulus must be nonzero. An error is raised if `a` and `n` are
not coprime. Use `modulo` to reduce the result to a standard residue.

#### least-integer

```scheme def
(def (least-integer (pred? : :procedure) (start : :integer) (end : :integer))
  => :integer)
```

Do a binary search in interval [`start`, `end`) to find the least integer for which `pred?` holds,
assuming `pred?` is “increasing”, i.e. if true for some integer in the interval,
it is true for all greater integers in the interval.
If no integer in the interval satisfies `pred?`, return `end`. If all do, return `start`.
An empty interval also returns `end`.

#### make-counter

```scheme def
(def (make-counter (n : :number := 0))
  => :procedure)
```

Return a procedure with a private counter starting at `n` (default 0).
Each call returns the old value and advances the counter by the sum of
its arguments, or by 1 when called without arguments. Updates are not atomic.

```scheme
> (def next (make-counter 10))
> (next 3)
10
> (next)
13
```

#### mult-expt-mod, expt-mod

```scheme def
(def (mult-expt-mod (a : :integer)
                    (x : :integer)
                    (e : :integer)
                    (n : :integer))
  => :integer)
(def (expt-mod (x : :integer)
               (e : :integer)
               (n : :integer))
  => :integer)
```

Compute `a*x^e` or `x^e`, respectively, by repeated squaring modulo `n`.
For a nonzero modulus, negative exponents require an invertible base.
Exponent zero returns the original multiplier (`1` for `expt-mod`).
With modulus zero the procedures use ordinary exponentiation without
reduction. Use this mode only when the result is an integer.

```scheme
> (expt-mod 3 -1 7)
5
> (mult-expt-mod 2 3 4 7)
1
```

#### mult-mod

```scheme def
(def (mult-mod (a : :integer) (b : :integer) (n :~ not-zero? : :integer))
  => :integer)
```

Return `(modulo (* a b) n)` for a nonzero modulus `n`.

#### n-bits->n-u8

```scheme def
(def (n-bits->n-u8 (n-bits : :integer))
  => :integer)
```

Round a nonnegative bit count up to a whole number of bytes.

#### normalize-uint, normalize-sint

```scheme def
(def (normalize-uint (x : :integer) (length-in-bits : :fixnum))
  => :integer)
(def (normalize-sint (x : :integer) (length-in-bits : :fixnum))
  => :integer)
```

Keep the low `width` bits of the exact integer `x` and interpret them
as unsigned or signed two's complement, respectively. Use a nonnegative
fixnum width for unsigned values and a positive fixnum width for signed values.

```scheme
> (normalize-uint -1 8)
255
> (normalize-sint 255 8)
-1
```

#### not-zero?

```scheme def
(definline (not-zero? (x : :number))
  => :boolean)
```

Return `(not (zero? x))` for a number `x`.

#### positive-integer?

```scheme def
(definline (positive-integer? (n : :t))
  => :boolean)
```

Given any object `x`, return true if it is a positive exact integer.

#### power-of-2?

```scheme def
(def (power-of-2? (n : :integer))
  => :boolean)
```

Test whether the integer `n` equals 2 raised to a nonnegative integer
power. This includes 1 and excludes 0.

#### real->sign

```scheme def
(def (real->sign (x : :real))
  => :fixnum)
```

Given an extended real number `x`, return an integer, `-1` if the number is negative,
`0` if it is zero, and `1` if it is positive.

::: tip Examples:
```scheme
> (real->sign 2.7)
1
> (real->sign 1e-100)
1
> (real->sign -42)
-1
> (real->sign -inf.0)
-1
> (real->sign 0.0)
0
> (real->sign 0)
0
```
:::

#### sint-of-length?

```scheme def
(def (sint-of-length? (x : :t) (length-in-bits : :fixnum))
  => :boolean)
```

Given any object `x`, return true if it is a (negative, zero or positive)
exact integer that can be stored in `length-in-bits` bits (including sign bit),
as witnessed by its `integer-length` being strictly less
than `length-in-bits` (not included).

#### sint?

```scheme def
(definline (sint? (n : :t))
  => :boolean)
```

Given any object `x`, return true if it is an exact integer.

#### uint-below?

```scheme def
(def (uint-below? (n : :t) (end : :real))
  => :boolean)
```

Given any object `x`, return true if it is a non-negative exact integer less than `end` (not included).

#### uint-length-in-u8, sint-length-in-u8

```scheme def
(def (uint-length-in-u8 (n : :integer))
  => :integer)
(def (sint-length-in-u8 (n : :integer))
  => :integer)
```

Return the minimum number of bytes needed to encode `n`. Use
`uint-length-in-u8` for nonnegative integers and `sint-length-in-u8`
for signed two's-complement integers. Both return 0 for zero.

```scheme
> (uint-length-in-u8 128)
1
> (map sint-length-in-u8 '(-129 -128 0 127 128))
(2 1 0 1 2)
```

#### uint-of-length?

```scheme def
(def (uint-of-length? (x : :t) (length-in-bits : :fixnum))
  => :boolean)
```

Given any object `x`, return true if it is a non-negative exact integer
that can be stored in `length-in-bits` bits, as witnessed by
its `integer-length` being no greater than `length-in-bits` (included).

#### uint8?

```scheme def
(def (uint1? (n : :t)) => :boolean)
(uint8? x)
(uint16? x)
(uint32? x)
(uint64? x)
(sint8? x)
(sint16? x)
(sint32? x)
(sint64? x)
```

Test whether `x` is an exact integer that fits in the indicated number
of bits. For width `w`, the unsigned range is `0 <= x < 2^w` and the
signed range is `-2^(w-1) <= x < 2^(w-1)`. In particular, `uint1?`
accepts only the exact integers 0 and 1.

```scheme
> (map uint8? '(-1 0 255 256 1.0))
(#f #t #t #f #f)
> (map sint8? '(-129 -128 127 128))
(#f #t #t #f)
```

#### uint?

```scheme def
(definline (uint? (n : :t))
  => :boolean)
```

Given any object `x`, return true if it is a non-negative exact integer.

#### xmax

```scheme def
(def* xmax
  (((x : :real) (y : :real))
   => :real)
  (((x : :real))
   => :real)
  (())
  (l
   => :real))
```

Return the maximum of the arguments, or `-inf.0` if there are none.

#### xmax/list

```scheme def
(def (xmax/list (l : List))
  => :real)
```

Return the maximum of the elements of the list `xs`, or `-inf.0` for an empty list.

#### xmax/map

```scheme def
(def (xmax/map (f : :procedure) (l : List) (base : :real := -inf.0))
  => (:- :real))
```

Return the maximum of `base` (default `-inf.0`) and the results of
applying `f` to each element of the list `xs`. Stop as soon as `f`
returns `+inf.0`, skipping any remaining calls and their side effects.

#### xmin

```scheme def
(def* xmin
  (((x : :real) (y : :real))
   => :real)
  (((x : :real))
   => :real)
  (())
  (l
   => :real))
```

Return the minimum of the arguments, or `+inf.0` if there are none.

#### xmin/list

```scheme def
(def (xmin/list (l : List))
  => :real)
```

Return the minimum of the elements of the list `xs`, or `+inf.0` for an empty list.

#### xmin/map

```scheme def
(def (xmin/map (f : :procedure) (l : List) (base : :real := +inf.0))
  => (:- :real))
```

Return the minimum of `base` (default `+inf.0`) and the results of
applying `f` to each element of the list `xs`. Stop as soon as `f`
returns `-inf.0`, skipping any remaining calls and their side effects.
