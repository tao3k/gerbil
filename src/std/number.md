# Numbers

Gerbil's arithmetic procedures are available in the prelude. Choose an
extra module for a representation such as arbitrary-precision decimal, a numeric
algorithm or a particular output format. For general text formatting see
[`:std/format`](format.md).

A representation choice can simplify the entire calculation. Decimal
arithmetic suits amounts expressed in decimal units. A tight loop over
floating-point samples can use the [flonum forms](number/flonum.md).

## Modules

| Import | Use it to |
| --- | --- |
| [`:std/number/misc`](number/misc.md) | Test numeric properties and count digits. |
| [`:std/number/decimal`](number/decimal.md) | Work with decimal values. |
| [`:std/number/prime`](number/prime.md) | Test primality and find primes. |
| [`:std/number/writer`](number/writer.md) | Format integers directly into a buffered writer and predict their length. |
| [`:std/number/flonum`](number/flonum.md) | Express bounded floating-point recurrences and updates to f64vectors. |
