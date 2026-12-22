# Syntax utilities

These procedures work with a mixture of syntax objects and ordinary
data. For example, a transformer often needs to validate the outer shape
of an argument list while preserving each argument's lexical context.

A syntax list can have a wrapper around the list itself or around individual
elements. The `stx-` operations let a transformer walk either representation
while retaining the original elements for its result.

## Predicates

The unary predicates `stx-boolean?`, `stx-keyword?`, `stx-char?`,
`stx-number?`, `stx-fixnum?`, `stx-string?`, `stx-box?` and
`stx-vector?` inspect the exposed value. `stx-false?` tests for `#f`.
`stx-datum?` recognizes a self-quoting datum such as a number, keyword,
string or vector. A symbol in expression position is usually a reference.

`stx-eq?`, `stx-eqv?` and `stx-equal?` compare the two exposed
representations with the corresponding Scheme predicate. For names in
a program use [identifier equality](identifiers.md).

## List operations

| Operation | Result |
| --- | --- |
| `stx-null?`, `stx-pair?`, `stx-pair/null?` | Test the outer shape without walking the list |
| `stx-list?` | Test for a proper syntax list |
| `stx-car`, `stx-cdr` | Take a pair apart while preserving syntax on its components |
| `stx-length` | Count pairs in the spine. A dotted tail adds no pair |
| `stx-last`, `stx-last-pair` | Retrieve the last element or tail, or the last pair |
| `(stx-list-ref xs i)`, `(stx-list-tail xs i)` | Read position `i` or skip `i` pairs from the front |
| `(stx-reverse xs)` | Reverse the list of syntax elements |
| `(stx-map f xs)`, `(stx-for-each f xs)` | Collect results or run for effect. Both accept a second input list |
| `(stx-andmap f xs)`, `(stx-ormap f xs)` | Short-circuit conjunction or disjunction |
| `(stx-foldl f initial xs)`, `(stx-foldr f initial xs)` | Combine an element and accumulated result in left or right traversal order |

Some traversal procedures also process a dotted tail. Check `stx-list?`
first if an improper input should produce a syntax error.

## Property lists

`(stx-plist? xs)` checks alternating keyword and value positions. An
optional predicate selects other permissible keys. `(stx-getq key xs)`
returns a matching value or `#f`. `(stx-plist-assq key xs)` returns
a pair of the matching key and value, preserving evidence of a match
even when the value is false. Both lookups take an optional comparison
procedure, defaulting to `stx-eq?`.

## Pattern support

`macro-expand-syntax-case` and `macro-expand-syntax` implement pattern
matching and template substitution for the [prelude](../core/transformers.md).
`make-syntax-pattern` records a variable identifier and its ellipsis
depth. `syntax-pattern?` checks the record and `syntax-local-pattern?`
tests the binding. `syntax-pattern-id` and `syntax-pattern-depth` read
the two fields.

`(syntax-split-splice input n)` returns the repeated prefix and a tail
reserved for the final `n` positions as two values. When a template
splices several lists in parallel, `syntax-check-splice-targets` checks
that they have the same length and raises a syntax error on a mismatch.
