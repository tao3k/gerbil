# Serialization contracts

## Overview

The interfaces divide serialization into traversal, writing and
reconstruction. A context carries the state needed to recognize repeated
references during one operation.

When adding a type, consider which other objects its fields can reach, how to
encode the fields, and when a reader can expose the new object to other
references in the graph.

```scheme
(import :std/serde/interface)
```

### Choosing an extension point

| Task | Contract |
| --- | --- |
| Identify a value’s children before writing | [`ObjectScanner`](scan.md#objectscanner) |
| Write one kind of value | [`ObjectWriter`](#objectwriter) |
| Encode delimiters, primitive values and references | [`WriteTraits`](#writetraits) |
| Associate reference numbers with values during reading | [`ReadTraits`](#readtraits) and [`Anchor`](#anchor) |
| Construct a value incrementally | [`ObjectBuilder`](#objectbuilder) |
| Resolve references and validate reconstructed values | [`ObjectDeserializer`](#objectdeserializer) |

For a concrete implementation, compare the [binary writer](marshal.md)
with the [object writer](serialize.md). The former chooses a wire tag.
The latter determines which parts of an object to visit.

## Exports

| Binding | Description |
| --- | --- |
| [`Anchor`](#anchor) | Refer to a value while it is still under construction. |
| [`AnchorTable`](#anchortable) | Map reference numbers to anchors. |
| [`ClassTable`](#classtable) | Cache classes by their serialized names. |
| [`MetaConstructor`](#metaconstructor) | Choose an object builder for a class and an anchor. |
| [`ObjectBuilder`](#objectbuilder) | Accumulate fields and finish constructing a value. |
| [`ObjectDeserializer`](#objectdeserializer) | Resolve references and validate a reconstructed value. |
| [`ObjectWriter`](#objectwriter) | Write one kind of value to a buffered writer. |
| [`ParseError`](#parseerror) | Report malformed input. |
| [`ReadContext`](#readcontext) | Keep the anchors, resolved classes and read policy for a graph. |
| [`ReadTraits`](#readtraits) | Register anchors, follow references and resolve class names. |
| [`WriteContext`](#writecontext) | Combine a scan context, output operations and a class filter. |
| [`WriteTraits`](#writetraits) | Define the representation of individual values and delimiters. |
| [`defobject-untaint`](#defobject-untaint) | Register the validation method for a class. |
| [`defobject-writer`](#defobject-writer) | Define a writer extension and bind it to one or more classes. |
| [`raise-parse-error`](#raise-parse-error) | Raise a serialization parse error. |
| [`untaint-slot!`](#untaint-slot) | Validate a field of a reconstructed object. |
| [`parse-error?`](#parse-error) | Recognize a serialization parse error. |

See also [Serialization](../serde.md).

## Reference

### Types and templates

#### Anchor

```scheme def
(interface Anchor
  (cons! (klass : :class) hint)
  => ObjectBuilder
  (set! obj)
  => :t
  (temporary)
  => Anchor
  (resolve! (ctx : ReadContext))
  => :t)
```

Provides a destination for an incoming value, including references whose targets
are still under construction.

#### AnchorTable

```scheme def
(definstance AnchorTable (Table :fixnum Anchor))
```

Maps numeric reference labels to the anchors that hold their values.

#### ClassTable

```scheme def
(definstance ClassTable (Table :string :class))
```

Caches class descriptors by serialized name.

#### MetaConstructor

```scheme def
(interface MetaConstructor
  (new (klass : :class) (anchor : Anchor) hint)
  => ObjectBuilder)
```

Chooses a builder for a class before the reader supplies its fields.

#### ObjectBuilder

```scheme def
(interface ObjectBuilder
  (push! val hint (ctx : ReadContext))
  => :void
  (finish!)
  => :t)
```

Receives decoded fields and completes an instance at its anchor.

#### ObjectDeserializer

```scheme def
(interface ObjectDeserializer
  (resolve! (ctx : ReadContext)) => :void
  (untaint! (seen : HashTable)) => :void)
```

`resolve!` replaces references with the objects they denote. `untaint!`
checks the resulting object. A validator that descends into child values
must pass along `seen` so that a cycle does not restart validation.

#### ObjectWriter

```scheme def
(interface ObjectWriter
  (write (writer : BufferedWriter) (ctx : WriteContext))
  => :fixnum)
```

Defines how an object emits its representation to a buffered writer and reports
the byte count.

#### ParseError

```scheme def
(deferror-class (ParseError IOError) ())
```

Signals that the reader could not reconstruct a value from the input. The
associated diagnostic identifies the failed parsing operation.

#### ReadContext

```scheme def
(defstruct ReadContext
  ((dict             :- AnchorTable)
   (methods          :- ReadTraits)
   (classes          :- ClassTable)
   (allow-class?     :- :procedure)
   (allow-procedure? :- :procedure)
   (intern-symbol    :- :procedure)
   (intern-keyword   :- :procedure)
   (trusted          :- HashTable))
  transparent: #f
  final: #t
  constructor: :init!)
```

Carries class resolution, reference tracking and reconstruction methods through a
read.

#### ReadTraits

```scheme def
(interface ReadTraits
  (anchor! (index : :fixnum) (ctx : ReadContext))
  => Anchor
  (reference (index : :fixnum) (ctx : ReadContext))
  => Anchor
  (resolve-class! name (ctx : ReadContext))
  => :class)
```

Describes the format-specific operations available while reconstructing data.

#### WriteContext

```scheme def
(defstruct WriteContext
  ((scan         :- ScanContext)
   (methods      :- WriteTraits)
   (allow-class? :- :procedure))
  transparent: #f
  final: #t)
```

Carries serialization methods and graph traversal state through nested writes.

#### WriteTraits

```scheme def
(interface WriteTraits
  (write-delimiter (writer : BufferedWriter)
                   (ctx    : WriteContext))
  => :fixnum
  (write-field-delimiter (writer : BufferedWriter)
                         (ctx    : WriteContext))
  => :fixnum
  (write-pair-delimiter (writer : BufferedWriter)
                        (ctx    : WriteContext))
  => :fixnum
  (write-anchor-begin (writer : BufferedWriter)
                      (id     : :fixnum)
                      (ctx    : WriteContext))
  => :fixnum
  (write-anchor-end (writer : BufferedWriter)
                    (ctx    : WriteContext))
  => :fixnum
  (write-reference (writer : BufferedWriter)
                   (id     : :fixnum)
                   (ctx    : WriteContext))
  => :fixnum
  (write-object-begin (writer : BufferedWriter)
                      (object : :t)
                      (ctx    : WriteContext))
  => :fixnum
  (write-object-end (writer : BufferedWriter)
                    (ctx    : WriteContext))
  => :fixnum

  (write-list-begin (writer : BufferedWriter)
                    (ctx    : WriteContext))
  => :fixnum
  (write-list-end (writer : BufferedWriter)
                  (ctx    : WriteContext))
  => :fixnum
  (write-class (writer : BufferedWriter)
               (klass  : :class)
               (ctx    : WriteContext))
  => :fixnum
  (write-slot (writer : BufferedWriter)
              (slot   : :symbol)
              (ctx    : WriteContext))
  => :fixnum
  (write-char (writer : BufferedWriter)
              (char   : :char)
              (ctx    : WriteContext))
  => :fixnum
  (write-boolean (writer : BufferedWriter)
                 (bool   : :boolean)
                 (ctx    : WriteContext))
  => :fixnum
  (write-special (writer : BufferedWriter)
                 (atom   : :special)
                 (ctx    : WriteContext))
  => :fixnum
  (write-integer (writer : BufferedWriter)
                 (int    : :integer)
                 (ctx    : WriteContext))
  => :fixnum
  (write-flonum (writer : BufferedWriter)
                (int    : :flonum)
                (ctx    : WriteContext))
  => :fixnum
  (write-ratnum (writer : BufferedWriter)
                (int    : :ratnum)
                (ctx    : WriteContext))
  => :fixnum
  (write-cpxnum (writer : BufferedWriter)
                (int    : :cpxnum)
                (ctx    : WriteContext))
  => :fixnum
  (write-symbol (writer : BufferedWriter)
                (sym    : :symbol)
                (ctx    : WriteContext))
  => :fixnum
  (write-keyword (writer : BufferedWriter)
                 (sym    : :keyword)
                 (ctx    : WriteContext))
  => :fixnum
  (write-string (writer : BufferedWriter)
                (str    : :string)
                (ctx    : WriteContext))
  => :fixnum
  (write-vector-begin (writer : BufferedWriter)
                      (vec    : :vector)
                      (ctx    : WriteContext))
  => :fixnum
  (write-vector-end (writer : BufferedWriter)
                    (ctx    : WriteContext))
  => :fixnum
  (write-hvector-begin (writer : BufferedWriter)
                       (vec    : :hvector)
                       (ctx    : WriteContext))
  => :fixnum
  (write-hvector-end (writer : BufferedWriter)
                     (ctx    : WriteContext))
  => :fixnum
  (write-values-begin (writer : BufferedWriter)
                      (vals   : :values)
                      (ctx    : WriteContext))
  => :fixnum
  (write-values-end (writer : BufferedWriter)
                    (ctx    : WriteContext))
  => :fixnum
  (write-box-begin (writer : BufferedWriter)
                   (ctx    : WriteContext))
  => :fixnum
  (write-box-end (writer : BufferedWriter)
                 (ctx    : WriteContext))
  => :fixnum
  (write-hash-table (writer : BufferedWriter)
                    (ht     : Table::template)
                    (ctx    : WriteContext))
  => :fixnum)
```

Describes the format-specific operations used to emit values and delimiters.

### Macros

#### defobject-untaint

```scheme def
(defobject-untaint klass)
(defobject-untaint klass ...)
```

Define a validation method that runs after references in a reconstructed object
have been resolved.

#### defobject-writer

```scheme def
(defobject-writer klass head body ...)
(defobject-writer (klass ...) (write-method writer obj ctx) body ...)
```

Define an object serialization method and bind it to the indicated class or
classes.

#### raise-parse-error

```scheme def
(raise-parse-error where message irritants ...)
```

Raise a parse error with the operation, explanation and supplied context.

#### untaint-slot!

```scheme def
(untaint-slot! klass slot self seen)
```

Validate the value held in the named slot as part of the enclosing object's
validation.

### Procedures

#### parse-error?

```scheme def
(parse-error? value)
```

Test whether an exception reports a failure to parse serialized input.
