# Unmarshalling values

## Overview

The unmarshaller reads binary tags and delegates reconstruction to the
active read context. The context determines which classes are available to
the decoder.

Reading a saved application object requires its class definition. Choose the
read environment before decoding so the reader can resolve the names in the
stream as it encounters them.

```scheme
(import :std/serde/unmarshal)
```

### Choosing a read environment

```scheme
(import :std/serde/marshal)
(def env (unmarshal-environment max-element: 256
                                allow-class: (lambda (name) #f)))
(unmarshal (marshal 42) env)   ; => 42
```

The `max-element:` limit applies to individual encoded lengths. For
vectors it counts elements, for strings it counts UTF-8 bytes. Both
`max-element:` and `max-integer-bits:` default to 65,536. A read
environment also holds the anchors and class cache for the current graph. Create a fresh one for an independent message.

The class filter receives the serialized class name before
[loading the class](util.md#load-class). The defaults admit classes and
reject procedures. The default name converters require symbols and
keywords to be interned already. A process receiving a new name can
therefore fail where a round trip in the sending process succeeds.

For stream input, `(reader.deserialize env)` reads a value from a
`BufferedReader` and resolves its top-level anchor. An unknown tag
raises a parse error. Reaching the end of input in place of a tag
raises a premature end of input error.

## Exports

| Binding | Purpose |
| --- | --- |
| [`UnmarshalEnv`](#unmarshalenv) | Hold the read context and decoding limits. |
| [`defatom-parsers`](#defatom-parsers) | Generate readers for tags whose values need no additional payload. |
| [`defparse-atom`](#defparse-atom) | Define the reader for a tag representing a fixed value. |
| [`defparse-hvector`](#defparse-hvector) | Define a packed vector reader for the specified element type. |
| [`defparse-string`](#defparse-string) | Generate the reader for a length-prefixed textual value and its conversion. |
| [`defparse-vector`](#defparse-vector) | Generate the loop that fills an indexed collection from successive encoded values. |
| [`deftag-parsers`](#deftag-parsers) | Construct the tag dispatch table for binary input. |
| [`BufferedReader-deserialize`](#bufferedreader-deserialize) | Read one value from a buffered stream and resolve its references. |
| [`parse`](#parse) | Consume one tag and dispatch to the corresponding parser. |
| [`parse-absent`](#parse-absent) | Assign the runtime's absent-argument marker to the current anchor. |
| [`parse-anchor`](#parse-anchor) | Register a reference number and read its value. |
| [`parse-box`](#parse-box) | Reconstruct a box around the decoded value. |
| [`parse-char`](#parse-char) | Decode the character code and store the resulting character. |
| [`parse-class`](#parse-class) | Resolve a serialized class name under the current read policy. |
| [`parse-cpxnum`](#parse-cpxnum) | Reconstruct a complex number from its real and imaginary components. |
| [`parse-deleted`](#parse-deleted) | Set the destination anchor to the `#!deleted` marker represented by this tag. |
| [`parse-eof`](#parse-eof) | Set the destination anchor to the end-of-file object represented by this tag. |
| [`parse-f32vector`](#parse-f32vector) | Read the element count and reconstruct a packed vector of 32-bit floating-point values. |
| [`parse-f64vector`](#parse-f64vector) | Read the element count and reconstruct a packed vector of 64-bit floating-point values. |
| [`parse-false`](#parse-false) | Set the destination anchor to the boolean `#f` represented by this tag. |
| [`parse-float32`](#parse-float32) | Read a single-precision floating-point payload into a flonum. |
| [`parse-float64`](#parse-float64) | Read a double-precision floating-point payload into a flonum. |
| [`parse-hash-table`](#parse-hash-table) | Rebuild a table from the encoded type information and entries. |
| [`parse-key`](#parse-key) | Set the destination anchor to the `#!key` marker represented by this tag. |
| [`parse-keyword`](#parse-keyword) | Decode the name of a keyword and store the resulting keyword. |
| [`parse-list`](#parse-list) | Read a proper or dotted list through its end tag. |
| [`parse-null`](#parse-null) | Assign the empty list to the current anchor. |
| [`parse-object`](#parse-object) | Choose a builder from the encoded class and feed it the incoming object fields. |
| [`parse-optional`](#parse-optional) | Set the destination anchor to the `#!optional` marker represented by this tag. |
| [`parse-ratnum`](#parse-ratnum) | Reconstruct an exact rational from its numerator and denominator. |
| [`parse-reference`](#parse-reference) | Find the anchor for a previously registered number. |
| [`parse-rest`](#parse-rest) | Set the destination anchor to the `#!rest` marker represented by this tag. |
| [`parse-s16vector`](#parse-s16vector) | Read the element count and reconstruct a packed vector of 16-bit signed integers. |
| [`parse-s32vector`](#parse-s32vector) | Read the element count and reconstruct a packed vector of 32-bit signed integers. |
| [`parse-s64vector`](#parse-s64vector) | Read the element count and reconstruct a packed vector of 64-bit signed integers. |
| [`parse-s8vector`](#parse-s8vector) | Read the element count and reconstruct a packed vector of 8-bit signed integers. |
| [`parse-sint`](#parse-sint) | Read a signed variable-length integer within the configured bit limit. |
| [`parse-string`](#parse-string) | Decode a length-prefixed UTF-8 string. |
| [`parse-symbol`](#parse-symbol) | Decode a name and store the resulting symbol. |
| [`parse-true`](#parse-true) | Set the destination anchor to the boolean `#t` represented by this tag. |
| [`parse-u16vector`](#parse-u16vector) | Read the element count and reconstruct a packed vector of 16-bit unsigned integers. |
| [`parse-u32vector`](#parse-u32vector) | Read the element count and reconstruct a packed vector of 32-bit unsigned integers. |
| [`parse-u64vector`](#parse-u64vector) | Read the element count and reconstruct a packed vector of 64-bit unsigned integers. |
| [`parse-u8vector`](#parse-u8vector) | Read the element count and reconstruct a packed vector of 8-bit unsigned integers. |
| [`parse-uint`](#parse-uint) | Read an unsigned variable-length integer within the configured bit limit. |
| [`parse-unbound`](#parse-unbound) | Set the destination anchor to the `#!unbound` marker represented by this tag. |
| [`parse-unbound2`](#parse-unbound2) | Set the destination anchor to the `#!unbound2` marker represented by this tag. |
| [`parse-unused`](#parse-unused) | Set the destination anchor to the `#!unused` marker represented by this tag. |
| [`parse-values`](#parse-values) | Reconstruct the ordered bundle of values from its encoded elements. |
| [`parse-vector`](#parse-vector) | Allocate an ordinary vector and read its elements in index order. |
| [`parse-void`](#parse-void) | Set the destination anchor to the `#!void` marker represented by this tag. |
| [`parse/resolve`](#parseresolve) | Parse a value and resolve it if it is an anchor. |
| [`unmarshal`](#unmarshal) | Decode one value from a byte vector. |
| [`unmarshal-environment`](#unmarshal-environment) | Select limits, class policy, name resolution and cycle handling. |

See also [Serialization](../serde.md).

## Reference

### Types and templates

#### UnmarshalEnv

```scheme def
(defclass UnmarshalEnv
  ((ctx              :- ReadContext)
   (max-integer-bits :- :fixnum)
   (max-elements     :- :fixnum))
  final: #t)
```

Carries decoding limits and class and procedure filters for binary input.

### Macros

#### defatom-parsers

```scheme def
(defatom-parsers (parsef atom) ...)
```

Generate readers for tags whose values need no additional payload.

#### defparse-atom

```scheme def
(defparse-atom parsef atom)
```

Define the reader for a tag representing a fixed value.

#### defparse-hvector

```scheme def
(defparse-hvector parsef make setf method)
```

Define a packed vector reader for the specified element type.

#### defparse-string

```scheme def
(defparse-string parsef wrap)
```

Generate the reader for a length-prefixed textual value and its conversion.

#### defparse-vector

```scheme def
(defparse-vector parsef make setf)
```

Generate the loop that fills an indexed collection from successive encoded values.

#### deftag-parsers

```scheme def
(deftag-parsers (tag parsef) ...)
```

Construct the tag dispatch table for binary input.

### Procedures

#### BufferedReader-deserialize

```scheme def
(def (BufferedReader-deserialize (reader : BufferedReader) (env : UnmarshalEnv)))
```

Decode one value from the reader and complete reference resolution and validation.

#### parse

```scheme def
(def (parse (reader : BufferedReader)
            (env    : UnmarshalEnv)
            (anchor : Anchor)))
```

Read a binary tag and dispatch to its parser with the current destination anchor.

#### parse-absent

```scheme def
(def (parse-absent (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Assign the runtime's absent-argument marker to the current anchor.

#### parse-anchor

```scheme def
(def (parse-anchor (reader : BufferedReader)
                   (env    : UnmarshalEnv)
                   (anchor : Anchor)))
```

Read an index and register a destination for the following value so it can be
referenced again.

#### parse-box

```scheme def
(def (parse-box (reader : BufferedReader)
                (env    : UnmarshalEnv)
                (anchor : Anchor)))
```

Reconstruct a box around the decoded value.

#### parse-char

```scheme def
(def (parse-char (reader : BufferedReader)
                 (env    : UnmarshalEnv)
                 (anchor : Anchor)))
```

Decode the character code and store the resulting character.

#### parse-class

```scheme def
(def (parse-class (reader : BufferedReader)
                  (env    : UnmarshalEnv)
                  (anchor : Anchor)))
```

Resolve the serialized class name through the read context and its class policy.

#### parse-cpxnum

```scheme def
(def (parse-cpxnum (reader : BufferedReader)
                   (env    : UnmarshalEnv)
                   (anchor : Anchor)))
```

Reconstruct a complex number from its real and imaginary components.

#### parse-deleted

```scheme def
(def (parse-deleted (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Set the destination anchor to the `#!deleted` marker represented by this tag.

#### parse-eof

```scheme def
(def (parse-eof (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Set the destination anchor to the end-of-file object represented by this tag.

#### parse-f32vector

```scheme def
(def (parse-f32vector (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Read the element count and reconstruct a packed vector of 32-bit floating-point
values.

#### parse-f64vector

```scheme def
(def (parse-f64vector (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Read the element count and reconstruct a packed vector of 64-bit floating-point
values.

#### parse-false

```scheme def
(def (parse-false (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Set the destination anchor to the boolean `#f` represented by this tag.

#### parse-float32

```scheme def
(def (parse-float32 (reader : BufferedReader)
                    (env    : UnmarshalEnv)
                    (anchor : Anchor)))
```

Read a single-precision floating-point payload into a flonum.

#### parse-float64

```scheme def
(def (parse-float64 (reader : BufferedReader)
                    (env    : UnmarshalEnv)
                    (anchor : Anchor)))
```

Read a double-precision floating-point payload into a flonum.

#### parse-hash-table

```scheme def
(def (parse-hash-table (reader : BufferedReader)
                       (env    : UnmarshalEnv)
                       (anchor : Anchor)))
```

Rebuild a table from the encoded type information and entries.

#### parse-key

```scheme def
(def (parse-key (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Set the destination anchor to the `#!key` marker represented by this tag.

#### parse-keyword

```scheme def
(def (parse-keyword (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Read a length-prefixed UTF-8 name, intern it as a keyword with the context of *env*, and store it at *anchor*.

#### parse-list

```scheme def
(def (parse-list (reader : BufferedReader)
                 (env    : UnmarshalEnv)
                 (anchor : Anchor)))
```

Read elements up to the list terminator or an explicitly encoded tail.

#### parse-null

```scheme def
(def (parse-null (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Assign the empty list to the current anchor. The null tag carries no further
payload.

#### parse-object

```scheme def
(def (parse-object (reader : BufferedReader)
                   (env    : UnmarshalEnv)
                   (anchor : Anchor)))
```

Choose a builder from the encoded class and feed it the incoming object fields.

#### parse-optional

```scheme def
(def (parse-optional (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Set the destination anchor to the `#!optional` marker represented by this tag.

#### parse-ratnum

```scheme def
(def (parse-ratnum (reader : BufferedReader)
                   (env    : UnmarshalEnv)
                   (anchor : Anchor)))
```

Reconstruct an exact rational from its numerator and denominator.

#### parse-reference

```scheme def
(def (parse-reference (reader : BufferedReader)
                      (env    : UnmarshalEnv)
                      (anchor : Anchor)))
```

Read the index of a shared value and refer to its anchor in the current graph.

#### parse-rest

```scheme def
(def (parse-rest (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Set the destination anchor to the `#!rest` marker represented by this tag.

#### parse-s16vector

```scheme def
(def (parse-s16vector (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Read the element count and reconstruct a packed vector of 16-bit signed integers.

#### parse-s32vector

```scheme def
(def (parse-s32vector (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Read the element count and reconstruct a packed vector of 32-bit signed integers.

#### parse-s64vector

```scheme def
(def (parse-s64vector (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Read the element count and reconstruct a packed vector of 64-bit signed integers.

#### parse-s8vector

```scheme def
(def (parse-s8vector (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Read the element count and reconstruct a packed vector of 8-bit signed integers.

#### parse-sint

```scheme def
(def (parse-sint (reader : BufferedReader)
                 (env    : UnmarshalEnv)
                 (anchor : Anchor)))
```

Read a signed variable-length integer within the configured bit limit.

#### parse-string

```scheme def
(def (parse-string (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Read a length-prefixed UTF-8 string and store it at *anchor*.

#### parse-symbol

```scheme def
(def (parse-symbol (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Read a length-prefixed UTF-8 name, intern it as a symbol with the context of *env*, and store it at *anchor*.

#### parse-true

```scheme def
(def (parse-true (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Set the destination anchor to the boolean `#t` represented by this tag.

#### parse-u16vector

```scheme def
(def (parse-u16vector (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Read the element count and reconstruct a packed vector of 16-bit unsigned
integers.

#### parse-u32vector

```scheme def
(def (parse-u32vector (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Read the element count and reconstruct a packed vector of 32-bit unsigned
integers.

#### parse-u64vector

```scheme def
(def (parse-u64vector (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Read the element count and reconstruct a packed vector of 64-bit unsigned
integers.

#### parse-u8vector

```scheme def
(def (parse-u8vector (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Read the element count and reconstruct a packed vector of 8-bit unsigned integers.

#### parse-uint

```scheme def
(def (parse-uint (reader : BufferedReader)
                 (env    : UnmarshalEnv)
                 (anchor : Anchor)))
```

Read an unsigned variable-length integer within the configured bit limit.

#### parse-unbound

```scheme def
(def (parse-unbound (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Set the destination anchor to the `#!unbound` marker represented by this tag.

#### parse-unbound2

```scheme def
(def (parse-unbound2 (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Set the destination anchor to the `#!unbound2` marker represented by this tag.

#### parse-unused

```scheme def
(def (parse-unused (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Set the destination anchor to the `#!unused` marker represented by this tag.

#### parse-values

```scheme def
(def (parse-values (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Reconstruct the ordered bundle of values from its encoded elements.

#### parse-vector

```scheme def
(def (parse-vector (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Allocate an ordinary vector and read its elements in index order.

#### parse-void

```scheme def
(def (parse-void (reader : BufferedReader) (env : UnmarshalEnv) (anchor : Anchor)))
```

Set the destination anchor to the `#!void` marker represented by this tag.

#### parse/resolve

```scheme def
(def (parse/resolve (reader : BufferedReader)
                    (env    : UnmarshalEnv)
                    (anchor : Anchor)))
```

Parse a value and resolve it before using it as part of the surrounding object.

#### unmarshal

```scheme def
(def (unmarshal (bytes : :u8vector) (env (unmarshal-environment) : UnmarshalEnv)))
```

Decode one value from a byte vector using the supplied environment.

#### unmarshal-environment

```scheme def
(def (unmarshal-environment max-integer-bits: (max-integer-bits : :fixnum := 65536)
                            max-element:      (max-elements     : :fixnum := 65536)
                            allow-class:      (allow-class?     : :procedure := (lambda (x) #t))
                            allow-procedure:  (allow-procedure? : :procedure := (lambda (x) #f))
                            intern-symbol:    (intern-symbol    : :procedure := weak-string->symbol)
                            intern-keyword:   (intern-keyword   : :procedure := weak-string->keyword)
                            dag:              (dag?             : :boolean := #f)))
```

Prepare binary input with bounds on integers and collection sizes. The default
filters allow classes and reject procedures.
