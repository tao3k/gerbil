# Sorting

The `:std/sort` library provides sorting facilities using Olin's
withdrawn SRFI-32 implementation.

::: tip To use the bindings from this module:
``` scheme
(import :std/sort)
```
:::

## sort
``` scheme
(sort seq less?) -> sequence

  seq   := list or vector
  less? := comparison procedure
```

Sorts a sequence (a list or vector) and returns a new sorted sequence, using
the `less?` procedure to compare elements.
The procedure uses merge sort for lists and heap sort for vectors, which does
not produce a stable sort.

::: tip Examples:
``` scheme
> (sort [2 5 1] <)
(1 2 5)
```
:::

## sort!
``` scheme
(sort! seq less?) -> sequence

  seq   := list or vector
  less? := comparison procedure
```

Like `sort`, but the procedure is allowed to reuse/modify the original sequence to
produce its output.

## stable-sort
``` scheme
(stable-sort seq less?) -> sequence

  seq   := list or vector
  less? := comparison procedure
```

Like `sort`, but it uses merge sort for vectors as well, which produces a stable
sort.

## stable-sort!
``` scheme
(stable-sort! seq less?) -> sequence

  seq   := list or vector
  less? := comparison procedure
```

Like `stable-sort`, but the procedure is allowed to reuse/modify the original sequence to
produce its output.

# Symbolic Comparisons

The `:std/string/symbol` library compares symbols and keywords by name.
Gambit stores each name on the symbol or keyword itself.

```scheme
(import :std/string/symbol)
```

## symbol<?
```scheme
(symbol<? x y) -> bool

  x,y := symbol
```

Compares the names of two symbols using `string<?`.

## symbol<=?

Similar to `symbol<?`, using `string<=?`

## symbol>=?

Similar to `symbol<?`, using `string>=?`

## symbol>?

Similar to `symbol<?`, using `string>?`

## keyword<?
```scheme
(keyword<? x y) -> bool

  x,y := keyword
```

Compares the names of two keywords using `string<?`.

## keyword<=?

Similar to `keyword<?`, using `string<=?`

## keyword>=?

Similar to `keyword<?`, using `string>=?`

## keyword>?

Similar to `keyword<?`, using `string>?`

## compare-symbolic
```scheme
(compare-symbolic string-e cmp-e) -> lambda (x y) -> bool

  string-e := lambda (obj) -> string
  cmp-e    := lambda (string string) -> bool
```

Returns a procedure that applies `string-e` to each operand on every
comparison and passes the two strings to `cmp-e`.

```scheme
(def before? (compare-symbolic symbol->string string<?))
(before? 'apple 'pear)  ; => #t
```
