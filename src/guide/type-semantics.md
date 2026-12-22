# What a type promises

This is the working language contract for Typed Gerbil. It describes
what a client may rely on, independently of whether a particular
compiler manages to eliminate a check. [The type system](./type-system.md)
shows how to write and inspect the corresponding programs.

Both interpreted and compiled programs enforce runtime contracts.
In addition to the checks introduced by the expander, `gxi` and `gxc`
share rules for [reads and writes of typed components](#mutation-aliases-and-control).
For [nominal result types](#interpretation-and-compilation), the
interpreter can check a value as the procedure returns, while the
compiler requires evidence that the implementation keeps its promise.

## What is a type?

A type describes **what operations may assume about a value**. A
declaration says where that promise is made. A contract says how we
establish it. These distinctions become interesting as soon as a
value can change, or establishing a property requires a computation.

Consider `(List :string)`. We can decide whether a value is a finite
list of strings by inspecting it. We can't decide by inspecting it
whether some other part of the program will change a pair tomorrow.
For `(Fn () :string)` we can't even check the result today without
calling the procedure. And a successful call tells us only what
*that call* returned.

Gerbil therefore puts several guarantees at the **point of observation**.

| Observation | What it establishes |
| --- | --- |
| A checked assignment to `:string` returns normally | The stored value satisfies `string?` |
| A checked assignment of an opaque procedure to `(Fn () :string)` | The stored value is a procedure |
| A successful call through that binding | This result is a string |
| A successful check of `(List :string)` | The spine terminates in null and each element is a string at that point |
| A successful check of `(Pair A B)` | The two components satisfy their respective contracts |
| A typed slot after correct initialization | Its declared invariant holds while every writer preserves it |
| A fact inferred from a test | It holds on the corresponding path while its premises hold |
| An unchecked assertion | The programmer takes responsibility for the asserted proposition |

A type needn't designate a runtime class. `List` is a useful example.
A nominal interface type also has an *adapter*. Accepting an argument
can construct a different value that satisfies the promised type.

## Establishing a contract

Read the following as the behavior to preserve when optimizing.

* **Checked** `:` evaluates the incoming expression once and establishes
  the required contract. If a concrete interface is requested this can
  return an interface instance around the object. A failed runtime
  contract raises an exception. An impossible use can be rejected
  during compilation instead.
* **Nullable** `:? T` means `: (Maybe T)`. A union with several members
  tests membership and preserves the value. It doesn't try adapters.
  Normalize first. `(U I I)` is just `I` and uses the ordinary contract.
* **Procedural** `:~ p` applies a predicate. A false result violates the
  contract. A dependent predicate can refer to earlier arguments.
  `:~ p : T` requires both guarantees. With `:~ p :- T` the type part
  is trusted. The predicate alone must then justify the assertion.
* **Unchecked** `:- T` makes the type available without testing or
  adapting the value. A false assertion can affect later code in
  another module.
* **Soft** `:^ T` on an input allows a relationship to be used when
  established by the caller. The implementation must still work
  without that evidence. `=> (:^ R)` makes the result conditional.
  There is no freestanding soft cast. A plain `=> R` remains a promise
  on every normal return, even if an input was soft.
* **Omitted** means no declaration. The compiler may infer a type.
  An explicit `:t` allows every Gerbil value. A declared `=> :void`
  tells clients to disregard the result. It supplies no evidence about
  the value the implementation actually returns.

An ordinary declared class result must be justified by the implementation.
The compiler can reject a declaration it cannot verify. Where a check
is meaningful, write it explicitly at the source of uncertainty. Some
contracts already include a residual check, such as a procedural
postcondition. A check can be omitted when proved. An arbitrary
predicate can have effects, so a proposition about its result alone
doesn't license dropping its evaluation.

### Interpretation and compilation

When `gxi` evaluates a script, imports a source module or evaluates
expanded code through `eval-syntax`, `:gerbil/interpreter` examines
the expanded forms before evaluation. It uses declared types to
identify operations that need a component check. For example, a write
to a `(Box :string)` must check the incoming value before changing the
box. The check runs when the program executes the write.

The interpreter also examines the normal exits of a procedure with a
declared nominal result. Consider this definition.

```scheme
(def (label x) => :string x)
```

In `gxi`, the definition succeeds. The call `(label "ready")` returns
`"ready"`, while `(label 42)` raises a contract violation as `label`
tries to return. Both `gxc -O0` and `gxc -O1` reject the definition
itself. There is no evidence that every value of `x` is a string.

If the procedure requires a string, place the contract on its argument.

```scheme
(def (label (x : :string)) => :string x)
```

The entry check now rejects an invalid argument before the body runs.
It also establishes the result type. Use `gxc -O0` to verify declarations
without enabling the optimizing rewrites.

The distinction matters for tail calls. If a branch ends in a call to
a procedure that already guarantees the required result, the interpreter
can leave that call in tail position. A different branch may still need
a check. An opaque procedure, or one whose result is an erased type
parameter, supplies no such guarantee. In that case the caller must
inspect the value after the call returns.

## Subtyping and substitution

Ask whether the client can use the supplied value for every operation
allowed by its contract.

* A derived class is a subtype of its ancestors. Nominal identity comes
  from the class ID. Equal slot names or equal printed names don't
  establish it. A raw implementer can be *adapted* to an interface.
  It doesn't thereby acquire the wrapper's class.
* Every alternative of a source union must fit the target. An ordinary
  value fits a target union if it fits an alternative. `Maybe` includes
  exactly the false alternative in addition to its argument. A path
  that never returns adds no possible result.
* Type applications use **invariant arguments** in the compiler's
  subtype relation. In particular a `(Box :fixnum)` cannot be treated
  as a `(Box :number)` just because fixnums are numbers. A client of
  the latter could store `1/2`. A fresh structural check and a subtype
  proof are different ways of establishing a fact.
* Writable inherited slots have to agree along all inheritance paths.
  The same restriction applies when two mixins contribute the same
  slot. Otherwise a parent's writer could contradict a child's reader.
* A list's recursive condition ends at null. A cycle of pairs doesn't
  satisfy it. Knowing that a value is a pair permits a single
  decomposition. It doesn't establish termination of a traversal.
* Multiple values of the same count can be compared component by
  component. `(Values A B)` is one possible result of a procedure
  returning `:t`. A single value is its own one-value result.

## Procedures and responsibility

A caller is responsible for a valid call, including arity, keyword
names and input contracts. The implementation is responsible for the
result on every normal exit. A method implementation may assume the
preconditions of its interface entry. Anyone calling a raw method
directly takes over the entry's job.

A substitutable procedure must accept the calls in the required
domain and return results in the required range. Inputs vary
contravariantly and results covariantly. Requiring an extra keyword
would break an existing caller. Changing the code that computes a
default needn't change a type. The implementation computes the default
when the argument is omitted. A signature can also carry procedural
preconditions. Gerbil doesn't decide arbitrary logical implication
between Scheme procedures.

Here is a deliberately changeable binding.

```scheme
(def f (lambda () "ok") : (Fn () :string))
(def (install! p) (set! f p))
(def (read-it) (f))
```

Try these steps separately at the prompt.

```scheme
(read-it)                            ; "ok"
(install! (lambda () 42))             ; succeeds at the opaque store
(read-it)                            ; contract violation on the result
```

The store doesn't invoke the procedure. Calling it for validation
could consume input, send a message or never return. The signature
belongs to the **binding through which the call is made**. Installing
a procedure doesn't rewrite every other reference to that procedure.
If an untyped caller retained the original lambda, calling it can
still return `42`.

An opaque procedure can also turn out to have the wrong arity. The
ordinary application can fail before there's a result to inspect.
For a fixed domain the typed call can check reifiable inputs. Rich
signatures communicate more information than `procedure?` can enforce.
Don't assume that every indirect call installs a complete higher-order
wrapper with blame labels. Errors identify the contract or operation
that failed. The first detectable failure can be a long way from the
assignment.

## Type parameters

`(def {T} (echo (x : T)) => T x)` gives each call a fresh choice of
`T`. The body must work for all admitted choices. Within a call,
occurrences of `T` describe the same type. This lets a client carry
the type of the input to the result. It doesn't imply purity,
termination or an inability to inspect the argument.

Type variables are generally erased. A generic vector procedure can
check `vector?` without knowing the element type. It can't manufacture
a predicate for an arbitrary `T`. A named template instance, by contrast,
has a concrete descriptor. Two independent declarations with the same
arguments are distinct instances. Both can participate in operations
on the common template.

When information is missing the compiler may retain a check, fall back
to a generic implementation, or reject a promise that has no adequate
runtime test. An explicit assertion supplies a missing guarantee at
the programmer's risk. A type variable alone never supplies a runtime
conversion.

## Mutation, aliases and control

A declaration on a variable constrains assignments **to that binding**.
It doesn't confer ownership of the object in the binding. Multiple
aliases, captured locals and escaping procedures are legal. No alias
declaration is required merely to create one.

Save the following example as `write.ss`. The element type is declared
on the list. The incoming `value` has no declaration.

```scheme
(import :gerbil/base)

(def (replace-first! (xs : (List :string)) value)
  (set-car! xs value))

(let (xs (list "a"))
  (try
    (replace-first! xs 1)
    (catch (e)
      (if (contract-violation-error? e)
        (displayln 'rejected)
        (raise e))))
  (write xs)
  (newline))
```

Running `gxi write.ss`, importing the source and loading a module
compiled with either optimization level all produce the same output.

```text
rejected
("a")
```

The entry contract checks the list as it arrives. The check at
`set-car!` serves a different purpose. It checks the incoming element
before the store, so the failed write leaves the original pair intact.
A successful write preserves the string contract, although any fact
about the previous element's value may cease to hold.

The check belongs to the operation. Both the interpreter and compiler
can follow an immutable local alias back to a declared receiver. The
same rules apply to `vector-set!` on a `(Vector :string)`, `set-box!`
on a `(Box :string)` and operations declared by a user-defined type.
The compiler can also reject a provably incompatible write or eliminate
a check it proves redundant. An ordinary untyped pair or box remains
free to hold values of different types over its lifetime.

A list splice is different. Even if both arguments are finite lists,
`(set-cdr! xs xs)` can create a cycle. A visible splice invalidates
the spine proof. It needn't walk the tail at the store. A later
operation that requires a proper list must establish that property
again. A subsequent `car` only needs a pair. This distinction permits
algorithms that temporarily detach and reconnect links.

### Stable storage

Gerbil assumes **stable storage** by default. Once a check establishes
a property of mutable data, code may rely on that property until a
visible operation invalidates it. A writer the compiler cannot see
must preserve the property while that code relies on it. A write is
visible when the compiler sees the operation itself or knows its
effect from a procedure summary.

Consider a procedure that reads a name after running a user-supplied
thunk. The thunk takes no arguments, but it can still reach the vector
through a binding it captured.

```scheme
(def (first-stable (v : (Vector :string)) refresh!)
  (refresh!)
  (vector-ref v 0))

(let (names (vector "Ada"))
  (first-stable names (lambda () (vector-set! names 0 "Grace"))))
;; => "Grace"
```

The entry contract establishes that every element is a string.
Replacing `"Ada"` with `"Grace"` preserves that fact. The optimized
procedure reads the **current** element and can omit the `string?`
test. The caller can meet this obligation even with many aliases and
frequent updates, as long as every hidden writer preserves the facts
in use. Rebinding `names` with `set!` would leave the vector held by
`v` untouched.

For a `(List :string)`, the promise covers the spine as well as the
elements. A hidden writer that joins the last pair back to the first
breaks the promise even if every element is still a string. Code that
relies on a finite list could loop indefinitely. A violation of the
stability convention needn't produce a contract error.

### When to use volatile parameters

Use `volatile:` on the parameter through which a procedure observes
storage when an independent writer can invalidate its assumptions.
For example, a cache might clear an entry by storing `#f` through an
untyped alias during `refresh!`. This can happen in a single thread.

```scheme
(def (first-after (v : volatile: (Vector :string)) refresh!)
  (refresh!)
  (vector-ref v 0))

(let (names (vector "Ada"))
  (first-after names (lambda () (vector-set! names 0 #f))))
;; contract violation at the read
```

The entry contract still requires a vector of strings. Here the
untyped write succeeds. The read checks the element it retrieves,
finds `#f` and raises a contract violation. It leaves the vector as
the writer changed it. If an empty entry is a valid result, describe
that in the type instead, for example `(Vector (Maybe :string))`, and
handle `#f` in the reader.

Volatility belongs to the **formal parameter**. It doesn't travel
with the object. If `first-after` passes `v` to an ordinary parameter
of another procedure, it must ensure the required shape holds for
that call. For example, hold a lock respected by all writers for the
duration of the call, or pass a private copy. If the callee itself
allows hidden changes, give its parameter the qualifier too. Marking
one reader volatile gives no protection to other readers of the same
storage.

### Stable extent

Element types and index bounds are separate facts. An opaque call is
assumed to preserve existing bounds. A visible shrinking primitive
can supply a shrink effect through inference. If the operation is
hidden, expose the effect at the boundary. For example, the following
low-level annotation tells the compiler that the call can shorten a
container.

```scheme
(def (visit-first (v : :vector) change)
  (when (positive? (vector-length v))
    (begin-annotation (@effect shrink) (change v))
    (vector-ref v 0)))
```

The last access must still check its bound. If `change` empties the
vector, that access should fail normally. Writing an element alone
doesn't shorten the vector.

An escaping procedure can run after a write. Capturing a reference
doesn't capture a proof about its future contents. The same issue
arises when re-entering a continuation. Restore the invariant before
resuming code that depends on it. A thread switch is no barrier to a
hidden writer. Synchronize shared mutation for the whole interval in
which the observation is used. Volatility alone cannot make a
check followed by an access atomic.

Keeping ordinary Scheme programs expressible doesn't imply that every
previously possible invisible mutation is compatible with every
optimization. A hidden shrink across an opaque boundary is the
important counterexample. An old bound can lead to unchecked access.
Expose the effect or change the synchronization and ownership protocol.

## Separate compilation

A provider publishes its binding declarations, including type and
interface information, through its `.ssi` and the code it refers to.
Clients need those declarations for expansion, checked assignments and
calls. An exported procedure contract can refer to a helper in the
provider. The client must use that binding with its original lexical
meaning.

Both `-O0` and `-O1` write a companion `.ssxi`. The compiler requires
this file when it imports a compiled interface. It records inferred
effects as well as optimization summaries. For example, a provider
that calls `vector-shrink!` can invalidate a client's bounds proof.
If the file is missing, compilation stops and names the provider to
rebuild. The expander can still read the `.ssi` alone.

An individual optimization summary may be absent from a valid
`.ssxi`. For example, without evidence that a procedure argument
stays within a call, the client retains its checked entry.
The default conventions about hidden mutation and shrinkage still
apply. Rebuild dependent modules when a declaration,
layout or trusted implementation changes. Previously compiled clients
can contain an inlined access or have omitted a check.

## Scope of the guarantee

A checked operation can proceed on evidence established earlier or
check what remains at the operation. It can fail with an ordinary
contract or application error. It may also raise for reasons unrelated
to typing, such as division by zero. Compilation success promises
neither termination nor freedom from exceptions.

The guarantee depends on truthful assertions and effect information,
correct initialization, compatible compiled modules, and preservation
of the assumed invariants by aliases and foreign code. A raw field
write, a direct call to an unchecked entry, a false `:-` or a hidden
shrink can invalidate a proof. In those cases **there is no guarantee
of a diagnostic**. This is a contract for using a gradual system with
low-level operations, without a claim of a formal soundness proof for
arbitrary Gerbil programs.
