# Types and contracts

At a checked boundary the implementation must establish a fact before
relying on it. It may use a proof already in scope. Otherwise it performs
the necessary check, or rejects a known incompatibility. An assertion
transfers the obligation to the programmer. See the [type system](../../guide/type-system.md)
and [type semantics](../../guide/type-semantics.md) for the guarantees
of each execution mode.

## Contracts on expressions and bindings

### Checked types {#checked}

`(: expr T)` evaluates `expr` once and checks it against `T`. For a class,
the value must be an instance. An interface check can adapt the value and
return a wrapper. A structural check can inspect the contents. A failed
runtime check raises a contract violation. In `(x : T)` the formal is
bound to the checked result. A typed local uses `(x expr : T)`.

### Nullable types {#nullable}

`(:? expr T)` abbreviates `(: expr (Maybe T))`. The formal `(x :? T)`
accepts `#f` as well as a `T`. A successful test of `x` rules out `#f`.
Neither zero nor the empty list denotes absence.

### Assertions {#assert}

`(:- expr T)` gives the compiler the declared fact without testing the
value. The parameter form is `(x :- T)`. An assertion of an `Fn`
vouches for the **whole** calling contract. A false assertion may lead
to unchecked operations on an inappropriate representation.

For an already adapted interface, `(x ::- Interface)` skips adaptation
but keeps the checks on method invocations. `::-` is a binding marker.

### Predicate contracts {#predicate}

`(:~ expr pred)` returns the original value when `(pred value)` is true.
The predicate's result serves only as a test. In
`(:~ expr pred :- T)`, the check establishes the predicate and the
programmer asserts the additional type. An argument predicate can refer
to an earlier argument.

```scheme
(def (sample (v : :vector)
             (i :~ (in-range? 0 (vector-length v)) :- :fixnum := 0))
  (vector-ref v i))

(sample '#(a b))                    ; a
(sample '#(a b) 1)                  ; b
```

### Defaults {#default}

`(arg : Type := default)` adds a default to a formal. Use
`key: (arg : Type := default)` for a named optional argument. A
supplied `#f` is a value and must satisfy the contract. The default may
depend on earlier arguments. `:=` only has meaning in the surrounding
declaration.

### Soft contracts {#soft}

```scheme
(def {T} (first-item (xs :^ (List T)))
  => (:^ T)
  (car xs))
(first-item '(one . two))            ; one
```

`:^` supplies evidence for inference at calls that meet the stated
conditions. It inserts no entry scan. A soft result follows from the
corresponding input evidence. Without it the result type is unknown.
The implementation must still be correct on the inputs it actually
accepts. `(first-item [])` fails at `car`. A standalone `(:^ expr T)`
is a syntax error.

### using and with-contract

`(using (x : T) body ...)` checks an existing value and brings a binding
of the same name into the body. `(using (x :- T) body ...)` asserts
the type instead. Use this at the point where a value obtained from a
general API acquires a more precise interpretation. `with-contract`
expands the individual binding clauses used by `using` and procedure
signatures.

```scheme
(defstruct Reading ((station : :symbol)))
(def (station obj)
  (using (obj : Reading) obj.station))
(station (Reading 'north))           ; north
```

A stable declaration is an invariant for the lifetime of the binding.
Checked assignments preserve it. If an alias or another thread may
change the contents outside visible code, declare the input volatile,
for example `(v : volatile: (Vector :string))`. Repeated reads may then
require fresh checks. Volatility provides no synchronization.

## Results and procedures

### Fn

`(Fn (A B) R)` describes a procedure taking two arguments and returning
an `R`. The domain can also specify optional and keyword arguments, for
example `(Fn (:string (optional: :fixnum) end: :fixnum) :string)`.
An opaque procedure can pass `procedure?` at assignment. Its future
result still needs verification when invoked. A known compatible
procedure can avoid redundant checks.

```scheme
(def {R T ...} (invoke (f : (Fn (T ...) R)) (args : T) ...)
  => (:- R)
  (apply f args))

(invoke string-ref "Gerbil" 2)       ; #\r
```

The repeated `T ...` supplies a sequence of types, one per position.
Both occurrences describe the same sequence. This forwarding procedure
asserts that it returns exactly what `f` returns. The compiler does not
prove every such use of `apply`.

### Values

`(Values A B)` describes two results delivered together. Receive them
with `let-values` or `call-with-values`. A single list or pair is one
result, even if it contains two elements.

```scheme
(def (parts (x : :pair)) => (Values :t :t)
  (values (car x) (cdr x)))
(let-values (((a b) (parts '(1 . 2)))) (+ a b)) ; 3
```

The compiler knows both the result count and the type of each component.
For example, `(Values (Maybe :u8vector) :fixnum :fixnum)` promises three
results even when the first is `#f`. The system class `:values` describes
the runtime container used by low-level operations such as serialization.
Use `Values` in a result signature to describe what the caller receives.

An ordinary `=> T` promises a result, `=> (:~ pred)` a predicate and
`=> (:- T)` an asserted result. `=> :void` tells the consumer to ignore
the result. It supplies no evidence about the returned object and
doesn't force the procedure to manufacture a particular value.

### U and Maybe

`(U A B ...)` admits any listed alternative. `(Maybe T)` includes `#f`.
Use a distinguishing test before an operation that needs a specific
alternative. Two different procedure signatures both pass `procedure?`,
so a union of them cannot select an overload by a runtime tag.

## Structural types

### List, AList and PList

`(List T)` describes a finite proper list. Bare `List` defaults to
`(List :t)`, also the meaning of the compatibility alias `:list`.
`(AList K V)` abbreviates `(List (Pair K V))`. `(PList K V)` alternates
keys and values and must end after a value or be empty.

Checking a list can traverse the entire spine. Checking each remaining
suffix in a loop can therefore take quadratic time. Establish the property
once at entry, or use a soft declaration when the algorithm already tests
each step. A cdr write may invalidate finiteness even if its new tail
was a list before the write.

### Pair, Vector and Box

`(Pair A B)` constrains the car and cdr independently.
`(Pair T (List T))` describes a nonempty proper list.
`(Vector T)` describes a boxed vector. A homogeneous byte vector has its
own nominal type, `:u8vector`. `(Box T)` describes a mutable cell.
A declared component contract applies to writes as well as reads.
A checked generic `(Vector T)` can test the outer vector tag even when
the actual element parameter is unavailable.

### Promise

`(Promise R)` describes a promise whose forced result has type `R`.
Nested promise applications flatten according to the declared `force`
operation. Creating the promise does not run its computation to check
the result.

### deftype and defsyntax-for-type

`(deftype Input (U :string :u8vector))` names an existing type.
A parameterized alias can use its parameters in the expansion. A
structural constructor can declare a representation, predicate and
existing component operations. The prelude's box declaration illustrates
the convention.

```text
(deftype (Box T) runtime: :box predicate: (box-field? T)
  accessor: (unbox Box => T)
  mutator: (set-box! Box T))
```

The constructor name marks the receiver position. A type parameter
names the component. Use `_` for unrelated operands such as the index
in `(vector-set! Vector _ T)`. These declarations describe existing
procedures and preserve their first-class identity. `default: (:t)`
supplies a parameter for a bare constructor. `flatten: force` identifies
an operation with the promise flattening law.

`(defsyntax-for-type (name stx) body ...)` installs a transformer for
type syntax. The expression variant takes a transformer directly.
Use `deftype` when expansion only substitutes parameters.
[Templates](templates.md) introduce distinct nominal instances.

### defspecializer

```text
(defspecializer {K V} (fill-typed-alist! (xs : (AList K V)) (h : (Table K V)))
  for: list->hash-table!
  => (:- (Table K V))
  ...)
```

A visible specializer gives the compiler another implementation when it
can prove the call satisfies the more precise signature. The generic
procedure remains available for calls without sufficient evidence.
Equivalent observable behavior is the author's responsibility. An
ambiguous selection falls back to the generic entry and can emit
`-Wspecializer`. See [compiler diagnostics](../compiler/README.md).

## Predicate constructors

### in-range? and in-range-inclusive?

`(in-range? lo hi)` accepts fixnums from `lo` inclusive to `hi` exclusive.
`in-range-inclusive?` includes both endpoints. A literal `#f` in the low
position omits the lower comparison. These predicates suit indices and
end positions respectively.

### maybe and one-of

`(maybe pred)` accepts `#f` or a value satisfying `pred`.
`(one-of red green blue)` compares with the quasiquoted alternatives
using `eq?`. Use it for identity comparisons such as a small vocabulary
of symbols.
