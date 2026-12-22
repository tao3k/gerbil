# JavaScript interoperation

## Overview

Use JavaScript expressions, properties and calls from a compiled
JavaScript module. A subset of the object operations also works on the
C target. See [Gerbil in JavaScript](../gerbil/js/README.md) for the
build and runtime environment.

A property can hold either data or a function that expects its object as the
receiver. Choose a property read or a method call accordingly when translating
a JavaScript expression into Gerbil.

```scheme
(import :std/js)
```

### Objects shared by both targets

```scheme
(def opts (js-object title: "before" view: (js-object size: 12)))
(js-put! opts 'title "after")
(js-get opts "title")       ; => "after"
(js-get opts 'view 'size)    ; => 12
```

On C these objects are hash tables. On the JavaScript target they are
ordinary JavaScript objects. Numbers, strings and booleans convert
directly. Lists and vectors become arrays. A JavaScript function obtained
as a property can be passed back to `js-apply`.

## Exports

| Binding | Purpose |
| --- | --- |
| [`js`](#js) | Evaluate a JavaScript expression. |
| [`js!`](#js-destructive) | Execute JavaScript statements. |
| [`js-object`](#js-object) | Construct an object. |
| [`six.infix`](#sixinfix) | Expand reader-level infix syntax. |
| [`js-apply`](#js-apply) | Invoke a function. |
| [`js-call`](#js-call) | Invoke a method. |
| [`js-get`](#js-get) | Follow a property path. |
| [`js-global`](#js-global) | Read a global binding. |
| [`js-key`](#js-key) | Normalize a property name. |
| [`js-new`](#js-new) | Construct an instance. |
| [`js-object*`](#js-object-1) | Construct from pairs. |
| [`js-put!`](#js-put) | Assign a property. |

## Reference

### Macros

#### js

```scheme def
(js "expression" arg ...)
```

Refer to converted Gerbil arguments as `@1@`, `@2@` and so on in a literal string. The JavaScript target awaits promise results.

#### js! (destructive)

```scheme def
(js! "statements" arg ...)
```

Use statement syntax when an expression is insufficient. Supply arguments in placeholder order.

#### js-object

```scheme def
(js-object name: value ...)
```

Use keyword names followed by their values. Each keyword supplies one property name.

#### six.infix

```scheme def
(six.infix ast)
```

Inside an infix expression, a backslash introduces a Gerbil value. For example, `\(document.title = \title)` assigns the value of `title`. Parenthesize the whole expression so that the reader sees its boundaries.

### Procedures

#### js-apply

```scheme def
(def (js-apply function . args))
```

Call a function value with positional arguments. Use `js-call` if the receiver matters.

#### js-call

```scheme def
(def (js-call object method . args))
```

Call the named property with its object as the JavaScript receiver.

#### js-get

```scheme def
(def (js-get object . keys))
```

Look up successive keys in the preceding result. With no keys, return the original object.

#### js-global

```scheme def
(def (js-global name))
```

Resolve a JavaScript global by name. This operation requires the JavaScript target.

#### js-key

```scheme def
(def (js-key key))
```

Keep strings and fixnums and convert symbols and keywords to strings. Other keys raise an error.

#### js-new

```scheme def
(def (js-new constructor . args))
```

Supply a JavaScript constructor or the name of a global constructor, for example `(js-new 'Date 0)`.

#### js-object*

```scheme def
(def (js-object* pairs))
```

Supply a list of `(key . value)` pairs when the property names are determined at run time.

#### js-put!

```scheme def
(def (js-put! object key value))
```

Set one property on the supplied object.
