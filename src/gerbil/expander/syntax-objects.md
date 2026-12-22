# Syntax objects

A syntax object can carry a source location, lexical context and marks
introduced during expansion. Use the least destructive operation that
exposes what a transformer needs.

To rearrange the arguments of a macro call, keep the arguments as syntax while
changing their order. A round trip through plain data would discard the
individual contexts that determine where names resolve.

```scheme
(import :gerbil/expander)
(def input (quote-syntax (add x 1)))
(map syntax->datum (syntax->list input)) ; (add x 1)
(identifier? (stx-car input))           ; #t
```

For `read-syntax`, the fields of an `AST` and the distinction between
an immediate source and a file location, see [The reader and ASTs](ast.md).

## syntax-e

`(syntax-e stx)` opens one layer of a syntax object. It propagates
applicable marks to the elements of a compound form. To take a list
apart while preserving context use this operation, `stx-car` and
`stx-cdr`. `stx-e` extracts the underlying representation for a test
such as comparing keyword data. It skips this propagation step.

## syntax->list

`(syntax->list stx)` opens the list spine while leaving its elements as
syntax. Use `stx-list?` before this conversion when a proper list is
required. Mapping over a dotted input can yield a dotted result.

## syntax->datum

`(syntax->datum stx)` recursively removes syntax wrappers. It is
appropriate for displaying an expansion or extracting literal data.
Converting a generated program to data and back can lose distinctions
between identically printed identifiers.

## datum->syntax

`(datum->syntax context datum source quote?)` constructs syntax using a
template identifier for lexical information. The last two arguments
default to `#f` and `#t`. A false context wraps data without borrowing
an identifier's lexical context. An existing AST is preserved. With a
quoted identifier as template, the default retains its context and marks.
The last flag lets a transformer request a marked identifier without
sealing it to the quoted context.

```scheme
(import :gerbil/expander)
(def id (quote-syntax sample))
(syntax->datum (datum->syntax id 'sample-count)) ; sample-count
```

For names assembled from several pieces use
[stx-identifier](identifiers.md). For generated bindings with no public
name use `genident`.
