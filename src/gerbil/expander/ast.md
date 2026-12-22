# The reader and ASTs

The reader turns a stream of characters into forms with source locations.
Import `:gerbil/expander` to read those forms and work with the same syntax
objects that a macro receives. Reading a form does not expand or evaluate it.

A source browser can read a form, record its location and display it without
evaluating it. Keeping the location with the form also lets a later
transformation report an error in the original file.

```scheme
(import :gerbil/expander)
(def in (open-input-string "(+ 1 2)"))
(def form (read-syntax in))
(AST? form)                          ; #t
(syntax->datum form)                 ; (+ 1 2)
(eof-object? (read-syntax in))       ; #t
```

## Reading

```text
(def (read-syntax (in :~ input-port? :- :port := (current-input-port)))
  => (U AST :eof))
(def (read-syntax-from-file (path : :string)) => (List AST))
```

These signatures describe the values exchanged with the reader.
The low-level procedures in `:gerbil/expander/ast` have unannotated
formals. A caller can use the result type to express a requirement
on the input, for example when a configuration file must contain a form.

```scheme
(import :gerbil/expander)
(def (read-required (in :~ input-port? :- :port)) => AST
  (let (form (read-syntax in))
    (if (eof-object? form)
      (error "expected a form")
      (: form AST))))
(syntax->datum (read-required (open-input-string "answer"))) ; answer
```

### read-syntax

Reads one form using the current readtable. End of input produces the
EOF object itself, so a loop can test `eof-object?` before unpacking
the form.

### read-syntax-from-file

Reads the forms in a file in source order. An empty file yields the
empty list. No EOF sentinel is appended.

## AST

```text
(def (make-AST e source) => AST)
(def (AST? obj) => :boolean)
(def (AST-e (form : AST)) => :t)
(def (AST-source (form : AST)) => :t)
(def (AST-locat obj) => (Maybe :vector))
```

`AST::t` is the base structure descriptor for syntax objects. A reader
node has a payload `e` and a `source`. In a compound form the payload can
itself contain syntax objects. `AST-e` reads that field directly. Use
[syntax-e](syntax-objects.md#syntax-e) in a transformer to preserve
lexical information when taking a form apart.

A generated form can name another AST as its source. `AST-source` returns
the immediate source. `AST-locat` follows the chain to the underlying
Gambit location, returning `#f` if the chain ends without one.

```scheme
(import :gerbil/expander)
(def original (read-syntax (open-input-string "old")))
(def generated (make-AST 'new original))
(eq? (AST-source generated) original)               ; #t
(eq? (AST-locat generated) (AST-locat original))    ; #t
(AST-locat (make-AST 'new #f))                     ; #f
```

## Source locations

```text
(def (source-location? obj) => :boolean)
(def (source-location-path? obj) => :boolean)
(def (source-location-path loc) => (Maybe :string))
```

Gambit represents a location as a vector. Its representation test is
permissive, so obtain a location from the source of a form before using
these operations. `source-location-path?` checks for a string container.
`source-location-path` asks the container for a path. Input from a
string or a REPL may have a location without a file name.

When constructing an expansion, `stx-source` retrieves the source of
syntax and `(stx-wrap-source form src)` attaches a source. Preserving it
lets [syntax errors](syntax-errors.md) point to the caller's expression.
