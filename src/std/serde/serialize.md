# Writing serialized values

## Overview

These buffered writer extensions emit individual values, anchors and
references under a shared write context.

A custom writer should pass nested values through the current context.
Starting a fresh encoding for each field would hide references shared by two
fields of the same object.

```scheme
(import :std/serde/serialize)
```

### Dispatch and output

Call `(writer.serialize obj ctx)` on a `BufferedWriter` with a
[write context](interface.md#writecontext). A type supplies its traversal
through `ObjectWriter`. The context’s `WriteTraits` implementation
determines how to encode each part. For binary output, use
[`marshal-context`](marshal.md#marshal-context).

`do-serialize!` chooses among writing an ordinary value, introducing an
anchor and referring to an earlier anchor. It records the anchor before
writing the contents so that a child can refer back to its parent.
The integer result counts bytes written.

## Exports

| Binding | Purpose |
| --- | --- |
| [`@serialize!`](#serialize) | Generate the writer branches for a first occurrence, an anchor and a repeated reference. |
| [`do-serialize-list`](#do-serialize-list) | Generate the traversal for list elements, tail values and shared sublists. |
| [`do-write`](#do-write) | Accumulate byte counts across a series of writes. |
| [`do-write-hvector`](#do-write-hvector) | Emit a homogeneous vector using its element-specific representation. |
| [`do-write-vector`](#do-write-vector) | Emit vector elements in order with the current format's delimiters. |
| [`BufferedWriter-serialize`](#bufferedwriter-serialize) | Dispatch a value to its writer in the current context. |
| [`BufferedWriter-write-boolean`](#bufferedwriter-write-boolean) | Write the format's true or false representation. |
| [`BufferedWriter-write-box`](#bufferedwriter-write-box) | Emit a box and recursively serialize its contents. |
| [`BufferedWriter-write-builtin-object`](#bufferedwriter-write-builtin-object) | Emit a builtin object's class within the format's object delimiters. |
| [`BufferedWriter-write-char`](#bufferedwriter-write-char) | Encode one character using the current format. |
| [`BufferedWriter-write-class`](#bufferedwriter-write-class) | Emit the identity used to look up this class during reconstruction. |
| [`BufferedWriter-write-cpxnum`](#bufferedwriter-write-cpxnum) | Serialize the real and imaginary parts of a complex number. |
| [`BufferedWriter-write-f32vector`](#bufferedwriter-write-f32vector) | Write a packed vector of 32-bit floating-point values. |
| [`BufferedWriter-write-f64vector`](#bufferedwriter-write-f64vector) | Write a packed vector of 64-bit floating-point values. |
| [`BufferedWriter-write-field`](#bufferedwriter-write-field) | Write a named field and recursively serialize its value. |
| [`BufferedWriter-write-flonum`](#bufferedwriter-write-flonum) | Encode a floating-point number in the current format. |
| [`BufferedWriter-write-foreign`](#bufferedwriter-write-foreign) | Write identifying information about a foreign object, including its tags. |
| [`BufferedWriter-write-hash-table`](#bufferedwriter-write-hash-table) | Serialize a table's entries using the format's table representation. |
| [`BufferedWriter-write-integer`](#bufferedwriter-write-integer) | Write an exact integer subject to the format's integer width limit. |
| [`BufferedWriter-write-interface-instance`](#bufferedwriter-write-interface-instance) | Serialize an interface wrapper, taking shared references into account. |
| [`BufferedWriter-write-interface-instance-raw`](#bufferedwriter-write-interface-instance-raw) | Write the concrete interface type and the wrapped object as its `object` field. |
| [`BufferedWriter-write-keyword`](#bufferedwriter-write-keyword) | Emit the name using the format's keyword representation. |
| [`BufferedWriter-write-list`](#bufferedwriter-write-list) | Traverse list elements, handling a dotted tail or shared suffix through the current context. |
| [`BufferedWriter-write-object`](#bufferedwriter-write-object) | Serialize an instance using its class and the graph's reference information. |
| [`BufferedWriter-write-object-raw`](#bufferedwriter-write-object-raw) | Write an object's type and slots directly inside object delimiters. |
| [`BufferedWriter-write-object-slots`](#bufferedwriter-write-object-slots) | Visit and emit the fields selected by the class for serialization. |
| [`BufferedWriter-write-object-type`](#bufferedwriter-write-object-type) | Check the class filter before writing the class. |
| [`BufferedWriter-write-procedure`](#bufferedwriter-write-procedure) | Emit identifying information for a procedure, including its name when available. |
| [`BufferedWriter-write-promise`](#bufferedwriter-write-promise) | Force the promise and serialize the resulting value. |
| [`BufferedWriter-write-ratnum`](#bufferedwriter-write-ratnum) | Serialize an exact rational using its numerator and denominator. |
| [`BufferedWriter-write-s16vector`](#bufferedwriter-write-s16vector) | Write a packed vector of 16-bit signed integers. |
| [`BufferedWriter-write-s32vector`](#bufferedwriter-write-s32vector) | Write a packed vector of 32-bit signed integers. |
| [`BufferedWriter-write-s64vector`](#bufferedwriter-write-s64vector) | Write a packed vector of 64-bit signed integers. |
| [`BufferedWriter-write-s8vector`](#bufferedwriter-write-s8vector) | Write a packed vector of 8-bit signed integers. |
| [`BufferedWriter-write-slot`](#bufferedwriter-write-slot) | Fetch the value at the slot offset and write it under the supplied field name. |
| [`BufferedWriter-write-special`](#bufferedwriter-write-special) | Emit the format's representation of a distinguished runtime value. |
| [`BufferedWriter-write-string`](#bufferedwriter-write-string) | Encode the characters of a string using the format's string writer. |
| [`BufferedWriter-write-structure`](#bufferedwriter-write-structure) | Look up the structure's class and emit the corresponding object representation. |
| [`BufferedWriter-write-symbol`](#bufferedwriter-write-symbol) | Emit the name using the format's symbol representation. |
| [`BufferedWriter-write-thread`](#bufferedwriter-write-thread) | Write a description containing the thread name. |
| [`BufferedWriter-write-u16vector`](#bufferedwriter-write-u16vector) | Write a packed vector of 16-bit unsigned integers. |
| [`BufferedWriter-write-u32vector`](#bufferedwriter-write-u32vector) | Write a packed vector of 32-bit unsigned integers. |
| [`BufferedWriter-write-u64vector`](#bufferedwriter-write-u64vector) | Write a packed vector of 64-bit unsigned integers. |
| [`BufferedWriter-write-u8vector`](#bufferedwriter-write-u8vector) | Write a packed vector of 8-bit unsigned integers. |
| [`BufferedWriter-write-values`](#bufferedwriter-write-values) | Writes the elements of a runtime `:values` object in order. |
| [`BufferedWriter-write-vector`](#bufferedwriter-write-vector) | Write an ordinary vector, recursively serializing the value at each index. |
| [`do-serialize!`](#do-serialize) | Choose between a value, an anchor and a reference. |

See also [Serialization](../serde.md).

## Reference

### Macros

#### @serialize!

```scheme def
(@serialize! writer obj ctx rule)
```

Generate the writer branches for a first occurrence, an anchor and a repeated
reference.

#### do-serialize-list

```scheme def
(do-serialize-list (writer ctx) body rest ...)
```

Generate the traversal for list elements, tail values and shared sublists.

#### do-write

```scheme def
(do-write (wr init) write-op rest ... end)
```

Accumulate the byte counts of successive writer operations.

#### do-write-hvector

```scheme def
(do-write-hvector writer v ctx v-length v-ref write-method)
```

Emit a homogeneous vector using its element-specific representation.

#### do-write-vector

```scheme def
(do-write-vector writer v ctx write-begin write-end v-length v-ref)
```

Emit vector elements in order with the current format's delimiters.

### Procedures

#### BufferedWriter-serialize

```scheme def
(def (BufferedWriter-serialize (writer : BufferedWriter) obj (ctx : WriteContext)) => :fixnum)
```

Dispatch to the object's writer using the supplied context and return the byte
count.

#### BufferedWriter-write-boolean

```scheme def
(def (BufferedWriter-write-boolean (writer : BufferedWriter) (bool : :boolean) (ctx : WriteContext)) => :fixnum)
```

Write the format's true or false representation.

#### BufferedWriter-write-box

```scheme def
(def (BufferedWriter-write-box (writer : BufferedWriter) (v : :box) (ctx : WriteContext)) => :fixnum)
```

Emit a box and recursively serialize its contents.

#### BufferedWriter-write-builtin-object

```scheme def
(def (BufferedWriter-write-builtin-object (writer : BufferedWriter) (obj : :builtin) (ctx : WriteContext)) => :fixnum)
```

Emit a builtin object's class within the format's object delimiters.

#### BufferedWriter-write-char

```scheme def
(def (BufferedWriter-write-char (writer : BufferedWriter) (char : :char) (ctx : WriteContext)) => :fixnum)
```

Encode one character using the current format.

#### BufferedWriter-write-class

```scheme def
(def (BufferedWriter-write-class (writer : BufferedWriter) (klass : :class) (ctx : WriteContext)) => :fixnum)
```

Emit the identity used to look up this class during reconstruction.

#### BufferedWriter-write-cpxnum

```scheme def
(def (BufferedWriter-write-cpxnum (writer : BufferedWriter) (num : :cpxnum) (ctx : WriteContext)) => :fixnum)
```

Serialize the real and imaginary parts of a complex number.

#### BufferedWriter-write-f32vector

```scheme def
(def (BufferedWriter-write-f32vector (writer : BufferedWriter) (v : :f32vector) (ctx : WriteContext)) => :fixnum)
```

Write a packed vector of 32-bit floating-point values.

#### BufferedWriter-write-f64vector

```scheme def
(def (BufferedWriter-write-f64vector (writer : BufferedWriter) (v : :f64vector) (ctx : WriteContext)) => :fixnum)
```

Write a packed vector of 64-bit floating-point values.

#### BufferedWriter-write-field

```scheme def
(def (BufferedWriter-write-field (writer : BufferedWriter) (slot : :symbol) (obj : :t) (ctx : WriteContext)) => :fixnum)
```

Write a named field and recursively serialize its value.

#### BufferedWriter-write-flonum

```scheme def
(def (BufferedWriter-write-flonum (writer : BufferedWriter) (num : :flonum) (ctx : WriteContext)) => :fixnum)
```

Encode a floating-point number in the current format.

#### BufferedWriter-write-foreign

```scheme def
(def (BufferedWriter-write-foreign (writer : BufferedWriter) (obj : :foreign) (ctx : WriteContext)) => :fixnum)
```

Write identifying information about a foreign object, including its tags.

#### BufferedWriter-write-hash-table

```scheme def
(def (BufferedWriter-write-hash-table (writer : BufferedWriter) (ht : Table::template) (ctx : WriteContext)) => :fixnum)
```

Serialize a table's entries using the format's table representation.

#### BufferedWriter-write-integer

```scheme def
(def (BufferedWriter-write-integer (writer : BufferedWriter) (int : :integer) (ctx : WriteContext)) => :fixnum)
```

Write an exact integer subject to the format's integer width limit.

#### BufferedWriter-write-interface-instance

```scheme def
(def (BufferedWriter-write-interface-instance (writer : BufferedWriter) (inst : interface-instance) (ctx : WriteContext)) => :fixnum)
```

Serialize an interface wrapper, taking shared references into account.

#### BufferedWriter-write-interface-instance-raw

```scheme def
(def (BufferedWriter-write-interface-instance-raw (writer : BufferedWriter) (inst : interface-instance) (ctx : WriteContext)) => :fixnum)
```

Write the concrete interface type and the wrapped object as its `object` field.

#### BufferedWriter-write-keyword

```scheme def
(def (BufferedWriter-write-keyword (writer : BufferedWriter) (sym : :keyword) (ctx : WriteContext)) => :fixnum)
```

Emit the name using the format's keyword representation.

#### BufferedWriter-write-list

```scheme def
(def (BufferedWriter-write-list (writer : BufferedWriter) (lst : (U :pair :null)) (ctx : WriteContext)) => :fixnum)
```

Traverse list elements, handling a dotted tail or shared suffix through the
current context.

#### BufferedWriter-write-object

```scheme def
(def (BufferedWriter-write-object (writer : BufferedWriter) (obj : :object) (ctx : WriteContext)) => :fixnum)
```

Serialize an instance using its class and the graph's reference information.

#### BufferedWriter-write-object-raw

```scheme def
(def (BufferedWriter-write-object-raw (writer : BufferedWriter) obj (klass : :class) (ctx : WriteContext)) => :fixnum)
```

Write an object's type and slots directly inside object delimiters.

#### BufferedWriter-write-object-slots

```scheme def
(def (BufferedWriter-write-object-slots (writer : BufferedWriter) obj (klass : :class) (ctx : WriteContext)) => :fixnum)
```

Visit and emit the fields selected by the class for serialization.

#### BufferedWriter-write-object-type

```scheme def
(def (BufferedWriter-write-object-type (writer : BufferedWriter) (klass : :class) (ctx : WriteContext)) => :fixnum)
```

Write the class identifier that precedes the fields of a serialized instance.

#### BufferedWriter-write-procedure

```scheme def
(def (BufferedWriter-write-procedure (writer : BufferedWriter) (proc : :procedure) (ctx : WriteContext)) => :fixnum)
```

Emit identifying information for a procedure, including its name when available.

#### BufferedWriter-write-promise

```scheme def
(def (BufferedWriter-write-promise (writer : BufferedWriter) (v : :promise) (ctx : WriteContext)) => :fixnum)
```

Force the promise and serialize the resulting value. This can run the delayed
computation.

#### BufferedWriter-write-ratnum

```scheme def
(def (BufferedWriter-write-ratnum (writer : BufferedWriter) (num : :ratnum) (ctx : WriteContext)) => :fixnum)
```

Serialize an exact rational using its numerator and denominator.

#### BufferedWriter-write-s16vector

```scheme def
(def (BufferedWriter-write-s16vector (writer : BufferedWriter) (v : :s16vector) (ctx : WriteContext)) => :fixnum)
```

Write a packed vector of 16-bit signed integers.

#### BufferedWriter-write-s32vector

```scheme def
(def (BufferedWriter-write-s32vector (writer : BufferedWriter) (v : :s32vector) (ctx : WriteContext)) => :fixnum)
```

Write a packed vector of 32-bit signed integers.

#### BufferedWriter-write-s64vector

```scheme def
(def (BufferedWriter-write-s64vector (writer : BufferedWriter) (v : :s64vector) (ctx : WriteContext)) => :fixnum)
```

Write a packed vector of 64-bit signed integers.

#### BufferedWriter-write-s8vector

```scheme def
(def (BufferedWriter-write-s8vector (writer : BufferedWriter) (v : :s8vector) (ctx : WriteContext)) => :fixnum)
```

Write a packed vector of 8-bit signed integers.

#### BufferedWriter-write-slot

```scheme def
(def (BufferedWriter-write-slot (writer : BufferedWriter) (obj : :object) (slot : :symbol) (offset : :fixnum) (ctx : WriteContext)) => :fixnum)
```

Fetch the value at the slot offset and write it under the supplied field name.

#### BufferedWriter-write-special

```scheme def
(def (BufferedWriter-write-special (writer : BufferedWriter) (atom : :special) (ctx : WriteContext)) => :fixnum)
```

Emit the format's representation of a distinguished runtime value.

#### BufferedWriter-write-string

```scheme def
(def (BufferedWriter-write-string (writer : BufferedWriter) (str : :string) (ctx : WriteContext)) => :fixnum)
```

Encode the characters of a string using the format's string writer.

#### BufferedWriter-write-structure

```scheme def
(def (BufferedWriter-write-structure (writer : BufferedWriter) (obj : :structure) (ctx : WriteContext)) => :fixnum)
```

Look up the structure's class and emit the corresponding object representation.

#### BufferedWriter-write-symbol

```scheme def
(def (BufferedWriter-write-symbol (writer : BufferedWriter) (sym : :symbol) (ctx : WriteContext)) => :fixnum)
```

Emit the name using the format's symbol representation.

#### BufferedWriter-write-thread

```scheme def
(def (BufferedWriter-write-thread (writer : BufferedWriter) (thread : :thread) (ctx : WriteContext)) => :fixnum)
```

Write a description containing the thread name. Execution state is not captured.

#### BufferedWriter-write-u16vector

```scheme def
(def (BufferedWriter-write-u16vector (writer : BufferedWriter) (v : :u16vector) (ctx : WriteContext)) => :fixnum)
```

Write a packed vector of 16-bit unsigned integers.

#### BufferedWriter-write-u32vector

```scheme def
(def (BufferedWriter-write-u32vector (writer : BufferedWriter) (v : :u32vector) (ctx : WriteContext)) => :fixnum)
```

Write a packed vector of 32-bit unsigned integers.

#### BufferedWriter-write-u64vector

```scheme def
(def (BufferedWriter-write-u64vector (writer : BufferedWriter) (v : :u64vector) (ctx : WriteContext)) => :fixnum)
```

Write a packed vector of 64-bit unsigned integers.

#### BufferedWriter-write-u8vector

```scheme def
(def (BufferedWriter-write-u8vector (writer : BufferedWriter) (v : :u8vector) (ctx : WriteContext)) => :fixnum)
```

Write a packed vector of 8-bit unsigned integers.

#### BufferedWriter-write-values

```scheme def
(def (BufferedWriter-write-values (writer : BufferedWriter) (v : :values) (ctx : WriteContext)) => :fixnum)
```

Writes the elements of a runtime `:values` object in order. The writer
accepts a single container whose length it reads at runtime. See
[multiple-value results](../../gerbil/core/contracts.md#values) for
the signature of a procedure that returns several values.

#### BufferedWriter-write-vector

```scheme def
(def (BufferedWriter-write-vector (writer : BufferedWriter) (v : :vector) (ctx : WriteContext)) => :fixnum)
```

Write an ordinary vector, recursively serializing the value at each index.

#### do-serialize!

```scheme def
(def (do-serialize! obj (ctx : ScanContext) (do-object : :procedure) (do-anchor : :procedure) (do-reference : :procedure))
  => :fixnum)
```

Consult the scan context and invoke the appropriate procedure to emit an object,
an anchor or a reference.
