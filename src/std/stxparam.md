# Syntax parameters

## Overview

A syntax parameter lets an enclosing macro provide a binding for the
expansion of its body. A nested macro can refer to that binding without
having to receive it as an explicit argument.

A loop macro can give its body a local meaning for `break`. An inner loop
supplies a fresh binding, so a use of `break` refers to the innermost
enclosing loop.

```scheme
(import :std/stxparam)
```

### A contextual identifier

```scheme
(defsyntax-parameter* @item @@item "Expected a with-item form")
(defrule (with-item value body ...)
  (let (v value)
    (syntax-parameterize ((@@item (quote-syntax v)))
      body ...)))
(with-item 21 (+ @item @item))   ; => 42
```

The expression supplying the item runs once. Each use of `@item` expands
to the same lexical identifier. A use outside `with-item` raises a syntax
error. The [actor reaction macros](actor/interaction.md) use this pattern
for the current message and its sender.

## Exports

| Binding | Purpose |
| --- | --- |
| [`syntax-parameter`](#syntax-parameter), [`syntax-parameter-value`](#syntax-parameter-value), [`syntax-parameter-e`](#syntax-parameter-e) | Work with parameters at expansion time. |
| [`defsyntax-parameter`](#defsyntax-parameter) | Define a parameter with a default expander. |
| [`defsyntax-parameter*`](#defsyntax-parameter-1) | Provide an identifier that requires an enclosing context. |
| [`syntax-parameterize`](#syntax-parameterize) | Supply values while expanding a body. |

## Reference

### Types and templates

#### syntax-parameter

```scheme def
(defclass syntax-parameter (key default))
```

The expansion-time class stores a fresh key and a default expander.

### Macros

#### defsyntax-parameter

```scheme def
(defsyntax-parameter id default)
```

`(defsyntax-parameter id default)` binds a syntax parameter with a
fresh key. In the absence of a local binding, expansion uses `default`.

#### defsyntax-parameter*

```scheme def
(defsyntax-parameter* macro param)
(defsyntax-parameter* macro param errmsg)
```

`(defsyntax-parameter* macro param [message])` defines a parameter
with a false default and an identifier macro that reads it. If no value
is in scope, expansion raises a syntax error with the optional message.

#### syntax-parameterize

```scheme def
(syntax-parameterize ((param expr) ...) body rest ...)
```

`(syntax-parameterize ((param expr) ...) body ...)` installs local
syntax bindings for the named parameters while expanding the body.
An identifier that does not name a syntax parameter is an expansion error.

### Procedures

#### syntax-parameter-e

```scheme def
(def (syntax-parameter-e (param : syntax-parameter)))
```

`(syntax-parameter-e param)` takes the parameter object and retrieves
the current expander or its default.

#### syntax-parameter-value

```scheme def
(def (syntax-parameter-value id-stx))
```

`(syntax-parameter-value id-stx)` looks up the parameter named by a
syntax identifier. It returns the local value or the default.
