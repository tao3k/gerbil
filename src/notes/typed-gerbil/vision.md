# Towards an Advanced Type System for Gerbil v0.19

Objective:
- simplify syntax for accessing objects by adding limited type inference to the expander
- support higher order types for statically typed procedures and builtin container types
- support unions, dependent types and the requisit runtime check elimination.

## Simplify syntax for accessing objects

Right now accessing object slots requires either a type signature at procedure level
or a `using` form. Local bindings, with `let` forms do not carry the requisite type
information for syntactically accessing slots without a `using` form.

This can be resolved in two parts:
- definitions can can already carry type information. We should make sure the expansion
  emits type signatures attached to definitions.
- the expander can introduce new let forms, to replace the originals in the core exports,
  such that it infers the type of the binding by the value expression.

there are also two natural syntactic extensions that can simplify things:
- add an optional type annotation to top level bindings with def; unnecessary for procedures as
  they are already typed and the type can be inferred, useful for values.
- add an optional type annotation to let form bindings; this will eliminate most direct uses
  of the `using` macro.

The expander will have to do a limited form of type inference for let bindings that lack an
explicit annotation. This will allow us to use dotted notaion throughout the local scope
without the noise of `using` blocks.

In addition, `deftype` can be extended so that it is not limited to type alias, but general
_type constructors_

## Union Types
We already have a limited form of unions with the Maybe pseudotype for nullable values.
We can extend this to introduce a full union type which allows us to express disjoint type signatures.
The general syntax would be:
```
(U type ...)
```

which creates an `or`-like disjuniction of possible types.

## Higher Order Procedure and builtin contain types

Currently we type procedures at source level with just `:procedure`. Similarly for values, pairs,
lists, vectors, boxes, promises. We omit parameters for now as they introduce complexity.
This loses static type information that can help simplify check safety without runtime checks and
also complicates the usage of builtin container types.

The solution to this is to introduce higher order typed builtins. Thus the follwing:
```
(Procedure <signature> ...)
(Pair car-type cdr-type)
(List element-type)
(Values value-type ...)
(Vector element-type [size))
(Box value-type)
(Promise forced-type)
```

The semantics are as following.

### Procedure Types
The type is the complete signature, with named arguments and contracts.
This allows the return type inference in the expander, and argument contract checks which can be statically eliminated in the compiler.
When a procedure is passed to another procedure as value, the exact type can help the compiler
emit the unchecked version of the procedure if the argument contract can be satisfied statically.


### Pair and List Types
Pairs have the car and cdr types attached, and the exact types can be attached.
Homogeneous lists have a single type parameter. There is also an equivalence between pairs
and homogeneous lists with a recursive parameteric type declaration:
```
(deftype (List ?t)
 (U :null (Pair ?e (List ?e))))
```

### Values
This allows us to automatically type the elements of a multiple return value expression.

### Boxes
This allows us to automatically type the value of a box, with appropriate runtime checks and static elimination by the compiler.

### Promises
This allows us to automatically type the value of a forced promise; the delay constructions can check the requisite return type
of the expression statically, similarly to how procedure return types are checked.

## Dependent Types
By virtue of having the complete contract signature, including predicates, visible to the compiler we can eliminate range checks
and other constraints that we know are satisfied. The compiler can accomplish this with partial abstract evaluation.

The builtin type signatures can be extended so that range checks can be lifted and partially evaluated out (say in a loop that
checks bounds) so that the unchecked operator can be invoked.

For instance let's consisder this hypothetical signature and example:
```
(defbuiltin vector-ref (v : :vector) (el :~ (in-range 0 (vector-length v))) => :t)

(let* ((v a-vector)
       (l (vector-length v)))
  (let loop ((i 0))
    (when (fx< i l)
      (... (vector-ref v i))
      (loop (fx+ i 1)))))
```

here the compiler should understand the dependent type range end
eliminate all checks in the vector access in the body of the loop; it
should simply emit `##vector-ref`.

## Parameteric Type syntax
It would be very useful to have a _generic_ parameteric syntax for
type declarations, much akin to generics in other language, only
without the implicit monomorphization at compile time.

This is simply syntax to aid the type inference and allow us to
precisely type container access; the closest analog is generics in
java, with the associated type erasure.

Here we propose a syntax using the `{}` reader macro which expands to
`@method` for declarations.  When the signature declaration, be it
procedure signatures, classes, or interfaces, has an `{?t ...}` specification, it then denotes a parameteric type declaration.

We can also extend the syntax of `deftype` to create parameteric type constructors.

For procedures, the type parameters are signified as the first argument:
```
(defbuiltin (vector-ref {?t} (v : (Vector ?t)) (i :~ (in-range 0 (vector-length v)) :- :fixnum) => ?t))

(deftype (AList ?k ?v)
  (List (Pair ?k ?v)))

(def (aget {?k ?v} (k : ?k) (alist : (AList ?k ?v))) => (Maybe ?v)
  ....)
```

For classes and interfaces the parameters are the first argument, before the declaration had:
```
(defclass {?t} Value ((v : ?t)))

(interface {?k ?v} HashTable
  (set! (k : ?k) (v : ?v)) => :void
  (ref {?default} (k : ?k) (default : ?default)) => (U ?k ?default)
  ...)
```

It is not always possible to disambiguate the parameters from arguments to procedures and methods; for instance take the
hash table constructor:
```
(def (make-hash-table {?k ?v} ...) => (HashTable ?k ?v)
  ...)
```
Invoking the constructor does not provide any way to infer the actual parameter types; for this i propose a special construct
in application syntax that disambiguates the type parameter using the sigil `▷`, alias of digram `:>`, as the first argument:
```
(make-hash-table ▷ {A B} ...)
```

## Putting it altogether
This will require changes both in the core prelude (in :gerbil/core/contract) and the compiler.
The prelude will have to accomodate the syntactic extensions for supporting all this and the
compiler will have to be adjusted to understand the extended type family.
