# Numeric helpers

For general arithmetic, exactness and conversions, see
[Gambit numbers](../../gambit-doc/numbers.md).

Use `1+` and `1-` to express a step in a numeric sequence. The fixnum variants
are useful when the range of the counter is part of the algorithm. The sign
predicates below cover common tests on those counters.

## Increment and decrement

```scheme def
(def (1+ (x : :number))
  => :number)
(def (1- (x : :number))
  => :number)
(def (fx1+ (x : :fixnum))
  => :fixnum)
(def (fx1- (x : :fixnum))
  => :fixnum)
```

`1+` adds one and `1-` subtracts one using ordinary arithmetic. Use the
`fx` variants when both the argument and result must be fixnums.

| Name | Operation on fixnums |
| --- | --- |
| `fxshift` | `fxarithmetic-shift`, with a negative shift count for a right shift |
| `fx/` | `fxquotient`, integer quotient truncated toward zero |
| `fx%` | `fxremainder`, the remainder for that quotient |

## Sign predicates

`fx<0?`, `fx<=0?`, `fx=0?`, `fx>=0?` and `fx>0?` test a fixnum against zero.
`nonnegative-fixnum?` is an alias for `fx>=0?`. Use these predicates
in a [procedural contract](../core/contracts.md) when a nominal type alone
would admit values outside the domain.

## Integer ranges

Each predicate accepts one value and returns a `:boolean`. The ranges
are inclusive and correspond to the element types of the homogeneous
integer vectors. The 32- and 64-bit tests accept exact integers that
require a bignum on the current target.

| Bits | Unsigned | Signed |
| --- | --- | --- |
| 8 | `u8?`, 0 to 255 | `s8?`, −128 to 127 |
| 16 | `u16?`, 0 to 65535 | `s16?`, −32768 to 32767 |
| 32 | `u32?`, 0 to 2³² − 1 | `s32?`, −2³¹ to 2³¹ − 1 |
| 64 | `u64?`, 0 to 2⁶⁴ − 1 | `s64?`, −2⁶³ to 2⁶³ − 1 |

```scheme
(def (octet (n :~ u8?)) (u8vector n))
(octet 255)                          ; #u8(255)
(u8? 256)                            ; #f
(s8? -128)                           ; #t
```
