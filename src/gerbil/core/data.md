# Data constructors

The reader recognizes several pieces of notation and passes their
contents to the prelude. Knowing the intermediate form is particularly
useful when inspecting a macro expansion.

### @list

`[a b c]` reads as `(@list a b c)`. Each element is an expression.
`[]` denotes the empty list. A dotted tail supplies the final cdr and
an ellipsis after a list expression splices its elements.

```scheme
(let (middle [2 3])
  [1 middle ... 4])                 ; (1 2 3 4)
(let (tail 'end)
  [1 2 . tail])                     ; (1 2 . end)
```

A final splice can share the input list. An earlier splice copies its
spine to append the rest. The same bracket notation in a [match
pattern](patterns.md) decomposes a value.

### quasiquote

A backquote constructs data with evaluated holes. Comma evaluates one
expression and comma-at splices a sequence into the surrounding list.
Another backquote introduces another level of quoting. A comma cancels
one level.

```scheme
(let (xs [2 3])
  `(start ,(+ 0 1) ,@xs end))       ; (start 1 2 3 end)
```

### hash, hash-eq and hash-eqv

`(hash (key value) ...)` constructs a table with `equal?` comparison.
`hash-eq` and `hash-eqv` choose `eq?` and `eqv?`. Keys are quasiquoted,
values are expressions. Repeated keys replace the previous value.

```scheme
(let* ((key 'level)
       (settings (hash-eq (name "build") (,key (+ 1 2)))))
  (hash-get settings 'level))       ; 3
```

Use the [table procedures](../runtime/hash-tables.md) to choose a
specific storage implementation or a concrete table type.

### @bytes

`(@bytes "abc")` converts a string literal with `string->bytes` at
expansion time and quotes the resulting byte vector. Treat it as a
literal. Copy it before using it as a mutable buffer.

### @template

`#"Hello, ${name}!"` reads as a template with two literal segments
and one expression. The untagged expansion interleaves them for
`string-template`. A template with no holes can reduce to a literal.

```scheme
(let (name "Gerbil") #"Hello, ${name}!") ; "Hello, Gerbil!"
```

In `#$tag"text"`, `tag` receives the quoted list of literal segments
followed by the hole expressions as separate arguments. The reader
emits `(@template tag (text ...) expr ...)`. A procedure receives the
evaluated arguments. A macro can choose how to interpret the holes.
Use `#f` in the tag position for ordinary interpolation.

### cut

`(cut proc arg ...)` builds a procedure with one argument per `<>`
placeholder, in order. A final `<...>` collects the remaining arguments
and applies the procedure to them. The operator position can itself be
a placeholder. Ordinary expressions in the template are evaluated when
the resulting procedure is called.

```scheme
(map (cut + 10 <>) [1 2 3])         ; (11 12 13)
((cut list 'a <...>) 'b 'c)         ; (a b c)
```

### delay and delay-atomic

`(delay expr)` delays evaluation until `force` requests the value.
`delay-atomic` uses the atomic promise constructor for a shared
computation. Both forms can leave literals and quoted data as ordinary
values since `force` accepts them directly. Consequently testing the
result of `delay` with `promise?` cannot tell you whether the programmer
used the syntax.
