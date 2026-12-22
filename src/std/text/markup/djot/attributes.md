# Djot attributes

The attribute parser recognizes keys, values and shorthand forms attached to
blocks and inline elements.

A heading can carry an explicit identifier and several classes. Parsing the
attributes separately lets the block or inline parser attach them to the node
they describe.

```scheme
(import :std/text/markup/djot/attributes)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`attribute-parser`](#attribute-parser) | Retains the current grammar state and accumulated key and value fragments between input slices. |
| [`ascii-space?`](#ascii-space) | Recognize space, tab, carriage return and line feed. |
| [`attribute-key-char?`](#attribute-key-char) | Accept ASCII letters and digits, underscore, colon and hyphen in an attribute key. |
| [`attribute-parser-attributes`](#attribute-parser-attributes) | Collect the parsed attributes in the order their names first appeared. |
| [`feed-attributes!`](#feed-attributes) | Consume the specified slice and return the first unconsumed offset. |
| [`merge-attribute-groups`](#merge-attribute-groups) | Combine groups in first-key order, joining classes and keeping the last value for each other key. |
| [`merge-attributes`](#merge-attributes) | Merge two attribute lists. |
| [`new-attribute-parser`](#new-attribute-parser) | Create an incremental parser with no pending attribute fragments. |

See also [Djot](../djot.md).

## Reference

### Types and templates

#### attribute-parser

```scheme def
(defstruct attribute-parser
  ((state      : :symbol)
   (key        : :string)
   (fragments  : List)
   (entries    : List)
   (index      :? AttributeIndex)))
```

Retains the current grammar state and accumulated key and value fragments between
input slices.

### Procedures

#### ascii-space?

```scheme def
(def (ascii-space? (c : :char))
  => :boolean)
```

Recognize the four whitespace characters used by the attribute grammar, space,
tab, carriage return and line feed.

#### attribute-key-char?

```scheme def
(def (attribute-key-char? (c : :char))
  => :boolean)
```

Accept ASCII letters and digits, underscore, colon and hyphen in an attribute key.

#### attribute-parser-attributes

```scheme def
(def (attribute-parser-attributes (parser : attribute-parser))
  => List)
```

Collect the parsed attributes in the order their names first appeared.

#### feed-attributes!

```scheme def
(def (feed-attributes! (parser : attribute-parser)
                       (input  : :string)
                       (start  : :fixnum)
                       (end    : :fixnum))
  => :fixnum)
```

Consume the specified slice and return the first unconsumed offset. An unfinished
group can continue in the next slice.

#### merge-attribute-groups

```scheme def
(def (merge-attribute-groups (groups : List))
  => List)
```

Combine groups in first-key order, joining classes and keeping the last value for
each other key.

#### merge-attributes

```scheme def
(def (merge-attributes (left  : List)
                       (right : List))
  => List)
```

Merge two attribute lists. Classes accumulate and the right side wins for other
repeated names.

#### new-attribute-parser

```scheme def
(def (new-attribute-parser)
  => attribute-parser)
```

Create an incremental parser with no pending attribute fragments.
