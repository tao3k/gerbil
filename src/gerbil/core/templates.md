# Type templates

The examples build on one another in a single module compiled with `gxc`.
For an interactive session, import `:gerbil/runtime/hash` before using
`Table`. Defining a new interface template currently requires compilation
in this checkout. See [the interpreter](../interpreter.md).

A template names a family of types. Each full instantiation introduces
a new nominal type with concrete operations. Generic code can use the
common abstract base. Two instances with identical arguments still
have different identities.

### deftemplate, struct and class

```scheme def
(deftemplate {T} Entry
  (struct () ((value : T))))
(definstance Count (Entry :fixnum))
(definstance Total (Entry :fixnum))
(def {T} (entry-value (e : (Entry T))) => T e.value)

(def count (Count 7))
(entry-value count)                  ; 7
(Total? count)                       ; #f
(Entry::instance? count)             ; #t
```

`struct` and `class` mark template bodies. Their first list supplies
parents and the next list supplies fields. `Entry::template` is abstract.
Bind shared methods there and let ordinary method inheritance find them.
The expression `(Entry T)` in a signature admits the family at the
given argument. It does not choose a concrete constructor.

### definstance

`(definstance Name (Entry :symbol))` introduces the ordinary type
bindings for `Name`. A derived template may pass its parameters to
a parent. For example, continuing the preceding definitions,

```scheme
(deftemplate {T} Labeled
  (struct ((Entry T)) (label)))
(definstance LabeledCount (Labeled :fixnum))

(def tagged (LabeledCount 8 'hits))
(entry-value tagged)                 ; 8
(Count? tagged)                      ; #f
```

The abstract superclass chain makes this an entry. It does not inherit
the unrelated concrete type `Count`. A generic write through a declaration
such as `(Entry T)` still has to satisfy the concrete slot's contract.

### Selecting an instance {#select}

```scheme
(definstance Name (Entry :symbol))
(def {T :> Result : (Entry T) := Name}
  (fresh-entry (value : T))
  => Result
  (Result value))

(def name (fresh-entry 'north))
(def total (:> Total (fresh-entry 12)))
(Total? total)                       ; #t
```

The result binder after `:>` declares the family and its default
instance. `(:> Instance (proc arg ...))` selects another instance at
expansion time. The operator must be a visible identifier with an
instance selector. An arbitrary procedure passed to `apply` lacks that
information. The selected constructor establishes the identity when it
builds the value.

## Nested types

```scheme
(deftemplate {T} Bundle
  (struct () ((entry : (Entry T)))))
(definstance Inbox (Bundle :symbol))
(definstance Archive (Bundle :symbol))
(def mail (:> Inbox::entry (fresh-entry 'mail)))
(def inbox (Inbox mail))
(entry-value inbox.entry)            ; mail
```

The projection `Inbox::entry` names the instance introduced for that
slot. `Archive::entry` is distinct. Code that only reads the contained
value through `entry-value` can work with either. A writer must satisfy
the exact slot contract.

## Interface templates

```scheme
(deftemplate {K V} Lookup
  (interface ()
    (fetch {D} (key : K) (default : D)) => (U V D)))

(definstance Counters (Table :string :fixnum))
(def hits (:> Counters (make-hash-table-string)))
(hash-put! hits "/index" 7)
(hash-ref hits "/missing" #f)        ; #f
```

`D` is local to the method, so the caller may supply a default of
a different type at each call. The runtime's `Table` template uses
this pattern. The concrete wrapper supplies the interface's method
layout, and a call through the template can use that layout directly.
See [runtime tables](../runtime/hash-tables.md) and the
[object system](../../guide/object-system.md).
