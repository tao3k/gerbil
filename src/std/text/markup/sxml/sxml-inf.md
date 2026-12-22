# Accessing SXML lists

In an SXML list such as `'(a (@ (href "/")) "Home")`, the tag, attributes and
link text all belong to one element. Use the accessors here to extract the
destination or walk the children without treating the attribute list as a
child element.

```scheme
(import :std/text/markup/sxml/sxml-inf)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`sxml-attribute-e`](#sxml-attribute-e) | Read an attribute value. |
| [`sxml-attribute-getq`](#sxml-attribute-getq) | Look up an attribute. |
| [`sxml-attributes`](#sxml-attributes) | Read the attributes. |
| [`sxml-children`](#sxml-children) | List child nodes. |
| [`sxml-class?`](#sxml-class) | Test class membership. |
| [`sxml-e`](#sxml-e) | Extract node contents. |
| [`sxml-e?`](#sxml-e-p) | Test a node. |
| [`sxml-find`](#sxml-find) | Find a node. |
| [`sxml-find*`](#sxml-find-binding) | Find multiple matches. |
| [`sxml-find/context`](#sxml-findcontext) | Find a node with its context. |
| [`sxml-id?`](#sxml-id) | Match an identifier. |
| [`sxml-select`](#sxml-select) | Select matching nodes. |
| [`sxml-select*`](#sxml-select-binding) | Select multiple matches. |
| [`sxml-select/context`](#sxml-selectcontext) | Visit descendants in document order, passing the node and its ancestors to both procedures. |

See also [SXML: S-expression eXtensible Markup Language](../sxml.md).

## Reference

### Procedures

#### sxml-attribute-e

```scheme def
(def (sxml-attribute-e n key))
```

See [`sxml-attribute-e`](../sxml.md#sxml-attribute-e) in the SXML: S-expression eXtensible Markup Language reference.

#### sxml-attribute-getq

```scheme def
(def (sxml-attribute-getq key attrs))
```

See [`sxml-attribute-getq`](../sxml.md#sxml-attribute-getq) in the SXML: S-expression eXtensible Markup Language reference.

#### sxml-attributes

```scheme def
(def (sxml-attributes n))
```

See [`sxml-attributes`](../sxml.md#sxml-attributes) in the SXML: S-expression eXtensible Markup Language reference.

#### sxml-children

```scheme def
(def (sxml-children n))
```

See [`sxml-children`](../sxml.md#sxml-children) in the SXML: S-expression eXtensible Markup Language reference.

#### sxml-class?

```scheme def
(def (sxml-class? klass))
```

See [`sxml-class?`](../sxml.md#sxml-class) in the SXML: S-expression eXtensible Markup Language reference.

#### sxml-e

```scheme def
(def (sxml-e n))
```

See [`sxml-e`](../sxml.md#sxml-e) in the SXML: S-expression eXtensible Markup Language reference.

#### sxml-e? {#sxml-e-p}

```scheme def
(def (sxml-e? el))
```

See [`sxml-e?`](../sxml.md#sxml-e-1) in the SXML: S-expression eXtensible Markup Language reference.

#### sxml-find

```scheme def
(def (sxml-find n predf (mapf values)))
```

See [`sxml-find`](../sxml.md#sxml-find) in the SXML: S-expression eXtensible Markup Language reference.

#### sxml-find* {#sxml-find-binding}

```scheme def
(def (sxml-find* n pred (mapf values)))
```

See [`sxml-find*`](../sxml.md#sxml-find-1) in the SXML: S-expression eXtensible Markup Language reference.

#### sxml-find/context

```scheme def
(def (sxml-find/context n predf (mapf (lambda (x y) x))))
```

See [`sxml-find/context`](../sxml.md#sxml-findcontext) in the SXML: S-expression eXtensible Markup Language reference.

#### sxml-id?

```scheme def
(def (sxml-id? id))
```

See [`sxml-id?`](../sxml.md#sxml-id) in the SXML: S-expression eXtensible Markup Language reference.

#### sxml-select

```scheme def
(def (sxml-select n predf (mapf values)))
```

Selectors collect all children that satisfy a predicate, with an optional
transform once a node satisfies a predicate, its children are not traversed.

See [`sxml-select`](../sxml.md#sxml-select) in the SXML: S-expression eXtensible Markup Language reference.

#### sxml-select* {#sxml-select-binding}

```scheme def
(def (sxml-select* n predf (mapf values)))
```

See [`sxml-select*`](../sxml.md#sxml-select-1) in the SXML: S-expression eXtensible Markup Language reference.

#### sxml-select/context

```scheme def
(def (sxml-select/context n predf (mapf (lambda (x y) x))))
```

Visit descendants in document order, passing the node and its ancestors to both
procedures. A match contributes the mapped result and stops descent into that
subtree.
