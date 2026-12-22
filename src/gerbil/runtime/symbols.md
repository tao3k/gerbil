# Symbols and keywords

Build symbols and keywords from parts, convert between the two kinds of
names and test whether a name is interned. Interning lets independently
constructed names with the same spelling and kind share an identity.

The name of a field often appears as a symbol in a record description and as a
keyword in a constructor call. Convert between those representations at the
point where the same name changes roles.

## Constructing names

```scheme def
(def* make-symbol
  ((x)
   => :symbol)
  (args
   => :symbol))
(def* make-keyword
  ((x)
   => :keyword)
  (args
   => :keyword))
(def (interned-symbol? x)
  => :boolean)
(def (interned-keyword? x)
  => :boolean)
```

`make-symbol` and `make-keyword` concatenate their arguments using
[as-string](strings.md#building-strings) and intern the resulting name.
Interning gives repeated constructions of the same symbol or keyword
the same identity. A fresh name produced by `gensym` is uninterned.

```scheme
(eq? (make-symbol 'slot "-" 2) 'slot-2)    ; #t
(eq? (make-keyword 'slot "-" 2) slot-2:)  ; #t
(interned-symbol? (gensym))               ; #f
```

## Converting names

```scheme def
(def (symbol->keyword (sym : :symbol))
  => :keyword)
(def (keyword->symbol (sym : :keyword))
  => :symbol)
```

Both conversions preserve the name and its interned or uninterned
status. Converting an uninterned name twice need not restore its identity.

```scheme
(symbol->keyword 'timeout)           ; timeout:
(keyword->symbol timeout:)           ; timeout
```
