# Reconstructing objects

## Overview

Builders reconstruct values while the read context tracks previously
encountered references. The chosen context determines how the reader handles
sharing.

A reference may point back to an object still under construction. The builder
makes the object available to the context early enough for its children to
refer to it.

```scheme
(import :std/serde/deserialize)
```

### Resolving a graph

A [reader](unmarshal.md) can encounter a reference to an object whose
fields are still being read. An `Anchor` gives the reference an identity
while an `ObjectBuilder` fills in those fields. Resolving the top anchor
replaces references and runs the validation pass on the reconstructed
graph. Calling an individual builder skips that final step.

The general deserializer registers each anchor as soon as it sees its
number. The DAG reader waits for the value. This permits later sharing
while ruling out references back to an unfinished value.

## Exports

| Binding | Purpose |
| --- | --- |
| [`BaseObjectBuilder`](#baseobjectbuilder) | Builds ordinary objects from class metadata and incoming slot values. |
| [`BasicAnchor`](#basicanchor) | Tracks the value under construction and any pending references to its index. |
| [`BasicBuilder`](#basicbuilder) | Pairs the partially built value with the anchor that will expose it to other objects. |
| [`ClassBuilder`](#classbuilder) | Reconstructs a class reference from its serialized identity. |
| [`DAGDeserializer`](#dagdeserializer) | Keeps indexed anchors so repeated references can resolve to the same reconstructed object. |
| [`Deserializer`](#deserializer) | Provides the default operations that turn serialized classes, fields and references into objects. |
| [`HashTableBuilder`](#hashtablebuilder) | Accumulates entries for the selected table backend and interface. |
| [`ImmediateEntries`](#immediateentries) | Table entry storage |
| [`InterfaceInstanceBuilder`](#interfaceinstancebuilder) | Reconstructs an interface wrapper from its class and wrapped object. |
| [`SlotOffsets`](#slotoffsets) | Maps field identifiers to numeric offsets for placing incoming slot values. |
| [`StringEntries`](#stringentries) | Table entry storage |
| [`SymbolicEntries`](#symbolicentries) | Table entry storage |
| [`TableEntries`](#tableentries) | Backend classes select the storage constructor. |
| [`TempAnchor`](#tempanchor) | Holds an intermediate value while the enclosing object is still under construction. |
| [`TopAnchor`](#topanchor) | Holds the root value of a read through reference resolution and validation. |
| [`def-table-builder`](#def-table-builder) | Define the builder and insertion logic for a table backend, optionally constraining the key type. |
| [`defatomic-deserializers`](#defatomic-deserializers) | Generate deserialization methods for atomic values with no child references to traverse. |
| [`defmeta-constructors`](#defmeta-constructors) | Associate classes with builders for reconstructing their instances. |
| [`do-vector-resolve`](#do-vector-resolve) | Resolve outstanding references in the elements of a vector. |
| [`do-vector-validate`](#do-vector-validate) | Traverse the vector elements for validation, tracking objects already visited. |
| [`new-anchor`](#new-anchor) | Allocate an indexed anchor with the supplied reference dictionary. |
| [`object-builder-for-class`](#object-builder-for-class) | Select the class's reconstruction strategy and create a builder for the supplied anchor and hint. |
| [`resolve!`](#resolve) | Resolve pending references in a value through the current read context. |
| [`resolve-hint!`](#resolve-hint) | Resolve a hint that is still an anchor and pass an ordinary hint through unchanged. |
| [`resolve-object-slots!`](#resolve-object-slots) | Replace pending references in an object's slots with their resolved values. |
| [`resolve-table!`](#resolve-table) | A value can be an anchor during parsing. |
| [`temp-anchor`](#temp-anchor) | Create a temporary destination for a nested read using the enclosing anchor's position. |
| [`top-anchor`](#top-anchor) | Create the root destination for a new read. |
| [`untaint!`](#untaint) | Invoke the object's validation method, using the visited table to handle shared data. |
| [`validate-object-slots!`](#validate-object-slots) | Validate the objects reached through the slots of a reconstructed instance. |

See also [Serialization](../serde.md).

## Reference

### Types and templates

#### BaseObjectBuilder

```scheme def
(defstruct (BaseObjectBuilder BasicBuilder) ((slots :- SlotOffsets)))
```

Builds ordinary objects from class metadata and incoming slot values.

#### BasicAnchor

```scheme def
(defstruct BasicAnchor
  ((this        :- Anchor)
   (index       :- :fixnum)
   (object      :- :t)
   (has-object? :- :boolean)
   (resolved?   :- :boolean)
   (dict        :- (Maybe AnchorTable)))
  transparent: #f)
```

Tracks the value under construction and any pending references to its index.

#### BasicBuilder

```scheme def
(defstruct BasicBuilder (object (anchor :- Anchor))
  constructor: :init!
  transparent: #f)
```

Pairs the partially built value with the anchor that will expose it to other
objects.

#### ClassBuilder

```scheme def
(defstruct (ClassBuilder BasicBuilder) ())
```

Reconstructs a class reference from its serialized identity.

#### DAGDeserializer

```scheme def
(defstruct (DAGDeserializer Deserializer) ()
  transparent: #f
  final: #t)
```

Keeps indexed anchors so repeated references can resolve to the same reconstructed
object.

#### Deserializer

```scheme def
(defstruct Deserializer ()
  transparent: #f)
```

Provides the default operations that turn serialized classes, fields and
references into objects.

#### HashTableBuilder

```scheme def
(defstruct (HashTableBuilder BasicBuilder) ((descriptor :- interface-descriptor)))
```

Accumulates entries for the selected table backend and interface.

#### ImmediateEntries

```scheme def
(defstruct (ImmediateEntries TableEntries) ())
```

Collects entries whose keys must be immediate values.

#### InterfaceInstanceBuilder

```scheme def
(defstruct (InterfaceInstanceBuilder BasicBuilder) ())
```

Reconstructs an interface wrapper from its class and wrapped object.

#### SlotOffsets

```scheme def
(definstance SlotOffsets (Table :t :fixnum))
```

Maps field identifiers to numeric offsets for placing incoming slot values.

#### StringEntries

```scheme def
(defstruct (StringEntries TableEntries) ())
```

Collects entries for a table that requires string keys.

#### SymbolicEntries

```scheme def
(defstruct (SymbolicEntries TableEntries) ())
```

Collects entries for a table that accepts symbol and keyword keys.

#### TableEntries

```scheme def
(defstruct TableEntries
  ((table  :- HashTable)
   (anchor :- Anchor)))
```

Backend classes select the storage constructor. The enclosing interface
selects the concrete Table instance independently of that choice.

#### TempAnchor

```scheme def
(defstruct (TempAnchor BasicAnchor) ()
  final: #t)
```

Holds an intermediate value while the enclosing object is still under
construction.

#### TopAnchor

```scheme def
(defstruct (TopAnchor BasicAnchor) ()
  final: #t)
```

Holds the root value of a read through reference resolution and validation.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `:box` | [`ObjectDeserializer`](interface.md#objectdeserializer) |
| `:class` | [`ObjectDeserializer`](interface.md#objectdeserializer) |
| `:pair` | [`ObjectDeserializer`](interface.md#objectdeserializer) |
| `:structure` | [`ObjectDeserializer`](interface.md#objectdeserializer) |
| `:values` | [`ObjectDeserializer`](interface.md#objectdeserializer) |
| `:vector` | [`ObjectDeserializer`](interface.md#objectdeserializer) |
| [`BaseObjectBuilder`](#baseobjectbuilder) | [`ObjectBuilder`](interface.md#objectbuilder) |
| [`BasicAnchor`](#basicanchor) | [`Anchor`](interface.md#anchor) |
| [`ClassBuilder`](#classbuilder) | [`ObjectBuilder`](interface.md#objectbuilder) |
| [`DAGDeserializer`](#dagdeserializer) | [`ReadTraits`](interface.md#readtraits) |
| [`Deserializer`](#deserializer) | [`ReadTraits`](interface.md#readtraits) |
| `HashTable` | [`ObjectDeserializer`](interface.md#objectdeserializer) |
| [`HashTableBuilder`](#hashtablebuilder) | [`ObjectBuilder`](interface.md#objectbuilder) |
| `interface-instance` | [`ObjectDeserializer`](interface.md#objectdeserializer) |
| [`InterfaceInstanceBuilder`](#interfaceinstancebuilder) | [`ObjectBuilder`](interface.md#objectbuilder) |
| `Table::template` | [`ObjectDeserializer`](interface.md#objectdeserializer) |
| [`TableEntries`](#tableentries) | [`ObjectBuilder`](interface.md#objectbuilder) |
| [`TempAnchor`](#tempanchor) | [`Anchor`](interface.md#anchor) |
| [`TopAnchor`](#topanchor) | [`Anchor`](interface.md#anchor) |

### Macros

#### def-table-builder

```scheme def
(def-table-builder backend (builder key-type) constructor option ...)
(def-table-builder backend builder constructor option ...)
```

Define the builder and insertion logic for a table backend, optionally
constraining the key type.

#### defatomic-deserializers

```scheme def
(defatomic-deserializers klass ...)
```

Generate deserialization methods for atomic values with no child references to
traverse.

#### defmeta-constructors

```scheme def
(defmeta-constructors (klass builder (slot ...)) ...)
```

Associate classes with builders for reconstructing their instances.

#### do-vector-resolve

```scheme def
(do-vector-resolve vec ctx start
                            v-len v-ref v-set!)
```

Resolve outstanding references in the elements of a vector.

#### do-vector-validate

```scheme def
(do-vector-validate vec seen start
                             v-len v-ref)
```

Traverse the vector elements for validation, tracking objects already visited.

### Procedures

#### new-anchor

```scheme def
(def (new-anchor (index : :fixnum)
                 (dict  : (Maybe AnchorTable)))
  => Anchor)
```

Allocate an indexed anchor with the supplied reference dictionary.

#### object-builder-for-class

```scheme def
(def (object-builder-for-class (klass : :class)
                               (anchor : Anchor)
                               (hint : :t))
  => ObjectBuilder)
```

Select the class's reconstruction strategy and create a builder for the supplied
anchor and hint.

#### resolve!

```scheme def
(def (resolve! obj (ctx : ReadContext)))
```

Resolve pending references in a value through the current read context.

#### resolve-hint!

```scheme def
(def (resolve-hint! hint ctx))
```

Resolve a hint that is still an anchor and pass an ordinary hint through
unchanged.

#### resolve-object-slots!

```scheme def
(def (resolve-object-slots! (obj : :object) (ctx : ReadContext)))
```

Replace pending references in an object's slots with their resolved values.

#### resolve-table!

```scheme def
(def {K V} (resolve-table! (ht  : (Table K V))
                           (ctx : ReadContext))
  => :void)
```

A value can be an anchor during parsing. Check both components against the
concrete table's contracts once their references have been resolved.

#### temp-anchor

```scheme def
(def (temp-anchor (from : BasicAnchor))
  => Anchor)
```

Create a temporary destination for a nested read using the enclosing anchor's
position.

#### top-anchor

```scheme def
(def (top-anchor)
  => Anchor)
```

Create the root destination for a new read.

#### untaint!

```scheme def
(def (untaint! obj (seen : HashTable)))
```

Invoke the object's validation method, using the visited table to handle shared
data.

#### validate-object-slots!

```scheme def
(def (validate-object-slots! (obj : :object) (seen : HashTable)))
```

Validate the objects reached through the slots of a reconstructed instance.
