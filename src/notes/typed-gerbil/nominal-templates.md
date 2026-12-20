# Proposal for parametric classes and interfaces

This draft uses explicit monomorphic instantiation and shared generic procedures. Each concrete `definstance` declares a distinct nominal type using the ordinary type ID generation for its defining binding.

## Declarations

```scheme
(deftemplate {T} Entry
  (struct ()
    ((value : T))))

(deftemplate {K V} Table
  (interface ()
    (set! (key : K) (value : V)) => :void
    (length) => :fixnum
    (new) => :t))

(definstance HashTable (Table :t :t))
(definstance CountEntry (Entry :fixnum))
(definstance SymbolNumbers (Table :symbol :number))

(deftype (SymbolTable V) (Table :symbol V))
```

The first list after `struct`, `class` or `interface` names the supers. An empty list selects the ordinary defaults for that kind. The rest of the body uses its existing slot or method syntax.

`deftemplate` binds the name to an expansion-time template metatype that implements the type-constructor protocol. It records the declaration kind, formal type parameters, hygienic declaration body and references to the backing runtime descriptors. `definstance` resolves that binding, substitutes the actual types for the formal bindings and emits an ordinary `defstruct`, `defclass` or `interface` declaration under the new name. The generated class inherits the abstract backing class. For an interface, this is the wrapper's class. The existing declaration macros handle layout, accessors and method generation.

`CountEntry` thus gets the ordinary struct descriptor, constructor, predicate, accessor and mutator. `SymbolNumbers` gets the ordinary interface descriptor, predicate, cast and methods. Substitution applies to supers, slot contracts, method arguments and results. A self-reference such as a method argument of type `(Table K V)` refers back to the same instantiation.

`SymbolTable` illustrates partial application. It needs no runtime descriptor. The existing parametric `deftype` spelling may already express everything we need here. If we want a uniform spelling, `(definstance {V} SymbolTable (Table :symbol V))` could mean the same thing.

## Identity and separate compilation

The module containing a `definstance` owns its generated code. Importing, re-exporting or aliasing that declaration preserves its nominal identity. Independent declarations have distinct type IDs even when their template and all their arguments agree.

```scheme
(definstance Counters (Table :symbol :number))
(definstance Gauges   (Table :symbol :number))
```

`Counters?` accepts a `Counters` instance and returns `#f` for a `Gauges` instance. A generic procedure taking `(Table K V)` accepts either and infers the same substitution, `K = :symbol` and `V = :number`. Calling `hash-new` on a `Gauges` receiver produces another `Gauges`.

Each name resolves lexically. In a type position, `(Table :symbol :number)` describes either instantiation. An operation that needs the `Counters` descriptor obtains it from the `Counters` binding. Bringing `Gauges` into scope has no effect on either expression.

Aliases normalize before lookup. Mutable families are invariant in their arguments. The provider's SSI exposes the template binding through a reference to its compiled phase object. This lets a client instantiate an imported template while its body retains the provider's lexical bindings, including private names in contracts. The compiler consumes the usual type representation and maintains its own shadow types. Compiler specialization summaries belong in SSXI.

## The residual check

A generic entry checks membership with the ordinary predicate of the abstract backing class. For example, both `Counters` and `Gauges` satisfy `Table::template?`. Membership establishes the shared layout. A dependent argument arriving at a checked entry can still need the concrete receiver’s contract.

A method defined on the backing class, such as `(defmethod {:init! QueueOf::template} ...)`, participates in ordinary C4 lookup. A concrete class can override it and call the inherited implementation with `call-next-method`.

For interfaces the predicate checks the wrapper. Each concrete interface has its own prototype-table index. Mixing a concrete interface into another inherits its declarations. Explicit adaptation produces a wrapper of the requested interface.

## Shared slot layout

The backing class defines the slot offsets, including inherited and mixin slots. Each direct instantiation preserves those offsets and substitutes its type arguments into the slot contracts. A direct match permits fixed-offset reads and writes. On an inherited match, a struct-prefix slot also retains its offset. For a slot whose position can move under multiple inheritance, use the existing class accessor or mutator that resolves the offset on the receiver's actual class.

A generic write can use the shared unchecked mutator once the value satisfies the concrete slot contract. For example, swapping two slots declared `T` on the same receiver needs only the membership proof. Writing an independently supplied value of unknown type uses the concrete slot check. A partially fixed formal such as `(Table :symbol V)` also needs evidence for the fixed key type whenever the body relies on it.

## Interface method layout

The interface template fixes each method's offset after incorporating its mixins. Every concrete interface preserves that layout. As today, the concrete wrapper carries the receiver and the method procedures selected for its implementation class.

For example, a generic `(table.length)` on a `(Table K V)` wrapper loads the procedure at the template's `length` offset and calls it with the receiver from the same wrapper. The same compiled call executes the method each wrapper carries, including a runtime specialization. Once wrapper membership is established, the call needs two fixed-offset loads and an indirect call. Methods with arguments retain any input checks required by their signature.

For `ref` with a caller-provided default of type `D`, the result should be `(U V D)`.

## Factories

An ordinary `def` can select a concrete instance with a trailing `:>` clause
in its type parameter list. The clause gives the result a name, constrains
its template arguments, and names the default explicitly.

```scheme
(def {K V :> Result : (Table K V) := HashTable}
  (make-hash-table ...)
  => Result
  (Result (make-hash-storage ...)))

(def counters (:> Counters (make-hash-table)))
(def plain (make-hash-table))

(def {K V} (empty-like (table : (Table K V)))
  => (:- (Table K V))
  (cast-to table (table.new)))
```

Selecting `Counters` fixes `K = :symbol` and `V = :number`. Selecting `Gauges` gives the same substitution and a different constructor. An ordinary call, including through `apply`, selects `HashTable`. An annotation on the surrounding binding retains its usual checked semantics. The same clause on a class or struct constructor lets the shared body allocate the selected class directly.

The initial form requires one trailing selection clause and an explicit `=> Result`. The template constraint must determine every listed type parameter. The default's ordinary procedure signature and a reference to the selector travel in SSI. At an explicit call the selector checks the template arguments and the ordinary arguments. In the shared body, `(Result ...)` invokes the selected constructor.

For the planned hash migration, the factory should still select an eq table, a weak table or a locked implementation at runtime. An unconstrained `(make-hash-table)` should produce the named `HashTable` instance. In `empty-like` the receiver supplies the concrete instantiation. The backing `new` and `copy` methods return `:t`. The generic front ends use `cast-to` with the original wrapper to preserve its concrete interface. The return assertion records that guarantee for the compiler.

The reduced factories fix the key argument of `Table`. For `make-hash-table-string`, it is `:string`. For `make-hash-table-symbolic`, it is `:symbolic`, the shared MOP type for symbols and keywords. An explicit selection must match the fixed key type and supplies the value type. Each reduced factory names a default instance with its fixed key type and value type `:t`.

The general factory returns a `HashTable`. The string and symbolic factories return a `StringTable` and a `SymbolicTable` respectively. Each has its own exact wrapper predicate. `Table::instance?` recognizes all three and is the predicate exported as `hash-table?`.

The public `hash-*` procedures require a `(Table K V)` instance. A caller with raw storage chooses its interface explicitly, for example `(HashTable raw)`. Key contracts apply to reads, writes, updates and deletes through that interface.

The factory returns raw storage to the selected interface constructor. A concrete instance inherits the backing `Table` methods. Given independent instances `Counters` and `Gauges` of `(Table :symbol :number)`, `(Gauges? counters)` is false and `(Gauges counters)` explicitly creates a view of the same storage. Adapting a raw table asserts that its contents and writes through other aliases respect the selected contracts. The cast checks for the required methods without scanning or copying entries.

When the factory receives a locker, it wraps the backend before applying the selected constructor. Both `hash-copy` and `hash-new` preserve the concrete interface and the supplied locker. Each result owns its storage and shares the original locker.

A method can introduce type parameters immediately after its name. For example, the table supplies `K` and `V` in the following declaration. Each call supplies its own `D` through the default argument.

```scheme
(ref {D} (key : K) (default : D)) => (U V D)
```

For `Counters`, a lookup with a string default returns `(U :number :string)`. A lookup with a false default returns `(Maybe :number)`. An implementation must satisfy its result declaration for every choice of `D`.

## Parametric procedure specializers

A module can provide an alternate implementation of a generic procedure and export its specialization name. For example, a bulk operation on a programmer-defined `Queue` can offer an entry for a list whose element type matches the queue.

```scheme
(defspecializer {T} (enqueue-list (q : (Queue T)) (items : (List T)))
  for: enqueue-many!
  => :void
  (for-each (lambda (item) (q.put! item)) items))
```

The specializer must implement the generic operation for its entire declared domain, including its result, effects and ordering. The compiler checks the implementation's return declaration. A direct optimized call can use the specializer when the declaration is visible and the compiler proves the argument types. Repeated occurrences of a type parameter must agree. The declaration accepts fixed positional arguments in this increment. A first-class call continues to use the ordinary checked procedure.

The compiler looks for a unique most specific applicable entry. An ambiguous call uses the generic entry and emits `-Wspecializer` on standard error. The warning is on by default. `-Wno-specializer` disables the group and `-Werror` turns enabled warnings into compilation errors. A future opt-in `-Wdynamic` group would report implicit checks that survive lowering.

The runtime declares entries for `list->hash-table!` and `plist->hash-table!`. Given a list with the destination table's key and value types, the loop uses the backing interface's unchecked setter. The table still selects its method at runtime, including for a locked backend. An unknown list follows the generic single-pass traversal, checking each insertion. The specializer declaration and signature are available to separately compiled clients through SSXI.

## Ordinary inheritance and nested instances

For a declaration named `Foo`, `Foo` is the type constructor and `Foo::template`
is its abstract runtime class. Concrete instances inherit its slots and methods
through the ordinary MOP. `Foo::template?` tests membership across all its
instances, and the public `Foo::instance?` names the same predicate. No
separate `Foo::family` type is needed. For interfaces the relevant class is the
wrapper class. The raw object's class continues to supply method implementations.
The `abstract:` class property clears Gambit’s concrete flag on that descriptor.
`class-type-abstract?` reads the flag. A concrete subclass gets its own flag.
The compiler rejects allocation of a known abstract descriptor, including one
imported through SSI. The allocator checks the flag when a caller supplies the
descriptor dynamically.

An optimized named constructor such as `(make-Queue)` calls the first known
initializer in ordinary class precedence order. A separately compiled client
gets that order and the initializer binding from the provider's SSXI. Later
method bindings are visible to dynamic construction with `make-instance`.
If lookup reaches a custom metaclass that can supply the initializer, the
named constructor also uses runtime dispatch.


Consider two declarations, `(definstance Inbox (Foo :symbol))` and
`(definstance Archive (Foo :symbol))`, where `Foo` has a `(QueueOf A)` slot.
Each outer declaration can introduce a private concrete queue class with the common
abstract queue superclass. All `Inbox` objects share the queue type introduced by
`Inbox`. Importing or re-exporting `Inbox` preserves that type. Constructing another
`Inbox` allocates an object and reuses the existing descriptor.

The slot's contract is its owner's concrete witness. The projection `Inbox::queue`
names that type so a caller can supply `(:> Inbox::queue (make-queue))` to the
outer constructor. Both the constructor and a later slot write require this witness;
an `Archive::queue` fails the ordinary nominal check. A generic procedure expecting
`(QueueOf :symbol)` can use either queue. A recursive occurrence of the enclosing
type refers back to the existing declaration.

A slot of type `(Maybe (QueueOf A))` or `(List (QueueOf A))` exposes the same
queue witness as a direct `(QueueOf A)` slot in that declaration. For example,
`(:> Inbox::pending (make-queue))` constructs one queue for a list-valued
`pending` slot. The slot itself still expects a list of those queues.

Parameterized supers need a separate treatment from nested storage. If `Labeled T`
extends `Entry T`, C4 rejects giving `LabeledCount` both an abstract `Labeled`
struct and a concrete `IntEntry` struct as parents: both extend the abstract
`Entry` and neither extends the other. The physical chain is
`LabeledCount → Labeled → Entry`. At expansion time, `LabeledCount` specializes
the inherited slot contracts with `T = :fixnum`. This preserves membership in
both families without identifying `LabeledCount` with a particular named
`(Entry :fixnum)` instantiation.

## First experiment

1. Implement one class template and instantiate it independently in two modules with the same arguments. Verify that the predicates distinguish the instances, a re-export preserves identity, and a shared generic accepts both. Check that the generated generic read and swap use the backing class's slot offsets and that a checked write rejects a value outside the concrete slot contract. Exercise partial application.
2. Implement one interface template with two instantiations backed by the same runtime class. Give them distinguishable method implementations and call both through one generic procedure. Verify the generated call uses the template's method offset and the wrapper's receiver. Test checked writes, inheritance, `new` and `copy`. Verify that concrete calls generate the current dispatch and instance checks.
3. Measure concrete membership and residual family membership, including a match through either concrete instantiation and a miss on an unrelated value. Compare against the current nominal predicate, count descriptor bytes and generated code per instantiation, and time bootstrap before migrating the runtime hash interface.
