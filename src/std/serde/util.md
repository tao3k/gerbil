# Class and name resolution

## Overview

These utilities resolve serialized class names and look up interned names
used during reconstruction.

A class name in a saved object may refer to a module the current process has
yet to load. Follow `load-class` when investigating how decoding brings that
module into the process.

```scheme
(import :std/serde/util)
```

### Looking up existing names

```scheme
(def name 'ready)
(eq? (weak-string->symbol "ready") name)   ; => #t
```

Both weak lookups raise a contract violation if the name is absent.
They leave the intern tables unchanged. [The binary reader](unmarshal.md)
uses these procedures by default.

`load-class` resolves a global class descriptor. For a qualified name it
loads the module identified by the namespace before `#`. A read policy
can reject a class name before this lookup takes place.

## Exports

| Binding | Description |
| --- | --- |
| [`load-class`](#load-class) | Load the defining module if needed and resolve the class. |
| [`weak-string->keyword`](#weak-string-keyword) | Look up an existing interned keyword. |
| [`weak-string->symbol`](#weak-string-symbol) | Look up an existing interned symbol. |

See also [Serialization](../serde.md).

## Reference

### Procedures

#### load-class

```scheme def
(def (load-class (name : :string))
  => :class)
```

Resolve a class by name, loading its defining module when needed.

#### weak-string->keyword

```scheme def
(def (weak-string->keyword (str : :string))
  => :keyword)
```

Return the existing interned keyword with this name. Raise a contract violation if
the name is absent.

#### weak-string->symbol

```scheme def
(def (weak-string->symbol (str : :string))
  => :symbol)
```

Return the existing interned symbol with this name. Raise a contract violation if
the name is absent.
