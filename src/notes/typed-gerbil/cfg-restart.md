# Typed Gerbil restart from the control-flow graph

The first acceptance test is to compile core, stdlib, and tools as ordinary Gerbil. Their authors should need no new type, mutation, capture, or effect annotations. A low-level operation that genuinely requires trust can use `unsafe!`. A second test is to take a well-typed program and show, in the generated code, which checks its declarations and the inferred facts eliminate.

The restart uses the AST compiler and structured CFG from `866e5482d`, rebased onto staging. The local branch `backup/typed-gerbil-ir-20261203` preserves the implementation, tests, and design examples from the previous switch. Its source checkpoint is `960498e58`. The generated bootstrap is a separate commit. Use that branch as a source for ports and comparisons.

## Language contract

- Preserve ordinary mutation, higher-order calls, and continuations. Assigning a value or passing a procedure to unknown code is valid Gerbil. General alias permissions and non-escape proofs are outside the language admission criteria.
- Keep optional types and procedural contracts, rich lambdas and case-lambdas, deterministic lifted arms, typed MOP and interfaces, and dotted access. Preserve argument evaluation order, default scope, multiple values, and error timing in optimized calls.
- Retain declared binding types in SSI. Keep inferred summaries and available call entries in SSXI. A client with a checked public entry can call it when supplementary optimization information is missing. Specify erased guarantees separately before admitting any construct that depends on one.
- A declared slot type is a durable invariant when every safe store checks it. An observed slot value or container length is a fact about a particular read. An element write can invalidate the observed value. A shrinking call can invalidate a length bound. The declared type survives both.
- When a possible write or escape makes an inferred fact uncertain, keep the ordinary checked operation. For example, after a call that may shrink a vector, the next indexed access checks its bound again. Existing Gerbil code can use mutation, aliasing, and higher-order procedures without new declarations.
- The proposed transitive `readonly:` modifier is outside this workstream.

### Maybe, unions, and parametric types

After the lexical binding checkpoint, reify `(Maybe T)` and `(U A B ...)` as type objects through the same hygienic type-macro protocol as `Fn`. The expander should be able to resolve, inspect, and transport either object wherever a type is accepted. Normalize first. A singleton union is its member, so a parameter declared as `(U Writer Writer)` uses the ordinary `Writer` adapter. For an interface member of a remaining union, use its exact instance predicate. Thus `(U Reader Writer)` accepts a `Reader` or `Writer` wrapper and preserves its identity. A raw object implementing either or both must be wrapped explicitly. Apply the same rule to `(Maybe Writer)`, including return declarations. After review of the union increment, implement raw SSXI emission and loading. Then implement dotted access through resolved bindings and shallow expression inference. Keep `using` as shorthand for a scoped type declaration. Resolve dotted access through the lexical binding.

Normalize nested unions and duplicate members. In particular, `(U :false A B)` and `(Maybe (U A B))` should denote the same type. Check this equivalence inside an imported `Fn` argument or result, using SSI alone, and in the compiler's subtype checks.

A writable slot has the same type and procedural contract along every inheritance path, since every parent setter can write the child instance. Keep the distinction between an inherited declaration and a new constraint. Test independent mixins, diamond inheritance, and writing through a parent setter.

When `procedure?` identifies the only callable member of a union, use the same checks as a standalone `Fn`. For example, `(Maybe (Fn (:char) :boolean))` accepts `#f` or a procedure. The compiler rejects a known incompatible implementation. An opaque procedure keeps its checked entry. The runtime tag alone provides no proof of its signature.

When several signatures share the same tag, require a statically verified implementation or an explicit unchecked assertion. A call through a union must satisfy every remaining alternative. An exact class test can narrow both branches. In `(U :char (Fn (:char) :boolean))`, a failed `char?` test leaves the procedure. A failed refinement such as `u8?` cannot exclude all fixnums.

In a later increment, introduce scoped type parameters on procedure, class, and interface declarations. Start with `call-with-parameters` as a test of parametric procedures. Its thunk returns `R` and the call returns the same `R`, including when `R` denotes multiple values. If its implementation requires a trusted result assertion around `##parameterize1`, keep that assertion at the native call site. Publish the generic signature on the safe procedure.

Keep the bootstrap boundary in the first parametric increment. The prelude owns the type objects attached to expander bindings. Its dynamic `:repr` method supplies the expression that reconstructs a declaration for an importing expander. Its dynamic `:type` and callable-signature projections supply the compiler with the binders, references, and type applications it needs. The compiler decodes these into its own `!` shadow types, including a compiler-owned type parameter, and performs substitution there. Compiler code must work when the producing prelude changes its type-object layout.

Encode references relative to their binder so that repeated occurrences denote the same parameter and a nested signature can shadow the printed name. Test round trips through SSI and compilation in a fresh process with two distinct binders both named `R`. Land the compiler reader while the prelude still emits its current forms, bootstrap that reader, then enable emission of the new forms in the prelude.

The compiler reads `(forall count (fn arm ...))` in a raw SSXI type declaration. Within an arm, `(parameter depth index)` refers to slot `index` of the binder `depth` levels out. Both start at zero. This declaration gives a procedure the result type of its thunk.

```scheme
(forall 1
  (fn (1 ((fn (0 () #f () #f (parameter 0 0))))
         #f () #f (parameter 0 0))))
```

An ordinary nested `fn` introduces no type parameters. A nested `forall` introduces a new scope, so a reference to the outer parameter becomes `(parameter 1 0)`. Reading a binder creates fresh compiler variables. Instantiating it substitutes by variable identity, including in optional arguments, keyword arguments, and results of procedure arguments. The writer rejects a free variable.

At source level the braces follow `def`, `def*`, or `Fn`. For `def*` the binder scopes over every clause. For example:

```scheme
(def {R} (retain (x : R)) => R x)
(def another-retain retain
  : (Fn {T} (T) T))
```

The compiler checks the body for an arbitrary `R` at both optimization levels. Returning `42` from `retain` fails that check. The same obligation applies to a default expression or an assignment to `x`. An opaque procedure needs static evidence or an explicit `:-` assertion to acquire a quantified signature. For a call, the compiler can infer a result variable directly from a supplied value or from the result of applying a known procedure argument. Inferring an entire polymorphic signature from an unannotated implementation is a separate step.

SSI carries the public type. For a lifted case-lambda, SSXI also records the arities and checked entry points on the implementing binding. An O1 client can call the matching arm directly. A client with SSI alone can still call the dispatcher.

Substitute the supplied types in formal arguments, results, slots, and interface methods. For example, a lookup on `(HashTable :symbol Point)` should expose `Point` on its successful path so the expander can resolve a dotted access. Start with explicit parameters and instantiation. Inference of polymorphic signatures from untyped bodies follows separately.

Allow a synthetic parametric constructor to declare a runtime membership predicate without an underlying class descriptor. Keep the constructor identity and its type arguments in SSI. The predicate proves membership in the runtime family. Construction, a trusted declaration, or an inference rule supplies the erased arguments. For `(Parameter T)`, a read produces `T` and a write accepts `T`; a successful parameter predicate alone cannot establish either for a particular `T`. For `(Promise R)`, `R` describes the result of forcing. Exercise both through the general constructor protocol and an importing module.

The declaration `(deftype (Promise R) runtime: :promise flatten: force)` identifies a unary constructor and its observer. Its reduction is `F(F(T)) = F(T)`. The observer's builtin rule also says it returns its argument unchanged outside the runtime family. Thus forcing a delayed fixnum, or an ordinary fixnum, yields a fixnum. An erased `:promise` supplies no payload type. A tuple containing a promise remains a tuple containing that promise. Constructor declarations and observer rules must describe the implementation accurately.

For threads, use `(deftype (Thread R) runtime: :thread)`. A thunk returning `R` establishes `(Thread R)` at creation, and starting the thread preserves its type. A successful join returns the entire `R`, including a values tuple or another thread. A two-argument join raises on timeout. A third argument of type `D` gives the join result `(U R D)`. For the variadic spawn family, reuse call inference on the forwarded procedure and arguments, including rich arm selection. An opaque procedure still accepts an ordinary checked call and leaves the join result unknown. Test these cases across modules without attaching result metadata to runtime threads.

### Inferring parametric procedure signatures

After explicit parametric signatures work, start each unannotated formal with a fresh type variable. Collect constraints from the body, including how the result relates to the inputs. Unify equal types and keep subtype bounds for uses that admit several types. Solve mutually recursive procedures together before generalizing. Each independent variable left after solving can become a parameter of the inferred signature. Preserve variables fixed by the enclosing scope or shared mutable storage across calls. An explicit `:t` remains a declaration.

Use module call sites to refine a private procedure when all of its uses are known. Check independent uses of a generalized procedure with fresh type arguments at each call. Calling an identity procedure with a fixnum and a symbol must preserve each call's precise result. For exported procedures and those passed to unknown code, local calls give examples of valid instantiations; they cannot establish a restriction on every caller. Publish reusable inferred relationships in SSXI and verify them from a fresh client. A useful higher-order test is `(def (run k) (k))`: if `k` returns `R`, `run` returns that same `R`, including a whole values tuple. A captured mutable cell provides the negative test: separate calls cannot each choose a fresh type for the same stored value.

#### Inferring lambda arguments at a call

For a fixed positional lambda with one use, infer unannotated, immutable formals from a verified `Fn` domain. The callee's SSXI summary must show that it uses the procedure within that domain and does not let it escape. A second use through any alias leaves the original body general.

An `element-arguments` rule names the procedure position and the sequence type. For example, `(map element-arguments 0 list-id)` supplies one argument per trailing list. Each live `(List T)` proof contributes its own `T`. This introduces no list scan. A splice can invalidate the proof before the call. A write inside the lambda matters if that invocation can return and the traversal can continue. A list captured by a separate thunk needs evidence at invocation.

For fixed layouts, `fixed-element-arguments` adds the call arity and one source per lambda argument. Positions start at zero. In `(list-sort fixed-element-arguments 0 lst 2 1 1)`, both comparator inputs come from sequence 1. In `(vector-fold fixed-element-arguments 0 vec 3 accumulator 1 2)`, the first input ranges over the seed at position 1 and earlier results of the reducer. The second input is an element of vector 2. Knowing only the seed type gives no guarantee about later iterations.

During expansion, `BuiltinSignatures` supplies the single-sequence signatures of externs on demand. An inline lambda can use dotted access on an inferred argument, including in a nested call such as `(filter (lambda (x) x.live?) (reverse xs))`. The hint adds no entry contract and cannot justify unchecked access. The compiler independently checks live evidence at the call. When evaluating an operand, only its siblings can invalidate the incoming facts. The enclosing procedure runs after all operands return.

#### Variadic type parameters

Use `T ...` to bind a sequence of types. At a call with known arity, infer a fresh type for each position. Repeated uses of the same sequence agree on both length and order. The existing dotted tail `. T` still gives every rest argument the same type.

The single-signature equivalent of the `foldl` and `foldr` arms is

```scheme
(Fn {R I A T ...}
    ((Fn (A T ... (U I R)) R)
     I
     (xs :^ (List A))
     (ys :^ (List T)) ...)
    (U I R))
```

`A` accounts for the required first list. Each additional list contributes one element type to the reducer, before its final accumulator argument. The initial value can be returned unchanged. Repetition describes the relation between the two argument lists and requires no entry scans. Expand known sequences before ordinary signature matching. An opaque `apply` tail leaves the unknown positions unresolved and preserves the checked call.

In a definition, the repeated argument binds an ordinary Scheme rest list. The public signature records the repetition for callers, including clients of a separately compiled module. For example,

```scheme
(def {R T ...} (invoke-many (f : (Fn (T ...) R))
                          (args : T) ...)
  => (:- R)
  (apply f args))
```

The repeated binder comes last. Each positional argument list may contain one repetition. A nested `Fn` may have a required suffix such as a fold accumulator. In a procedure definition the repeated formal comes last and uses either the bare parameter `: T` or a soft contract such as `:^ (List T)`. A checked structural rest contract would require inspecting every argument. The procedure above asserts the result of its opaque `apply`. A direct call such as `(invoke-many string-ref "abc" 1)` supplies two distinct input positions.

#### Compatibility for higher-order calls

For `(def (run k) (k))`, generalize the result variable on `run`. Its candidate signature is `(Fn {R} ((Fn () R)) R)`. Each caller gets a fresh `R`, so a monomorphic thunk returning a fixnum gives that call a fixnum result. When the caller passes an unknown procedure, keep the ordinary checked call and leave its result unknown. Adding an inferred signature to a runtime procedure must preserve those calls. A caller that needs a fixnum can check the result with `(: (run k) :fixnum)`.

Use `call-with-parameters` as the compatibility test. At `-O0` and `-O1`, the explicit signature inferred a fixnum result from a named fixnum thunk. Both levels also compiled and ran calls forwarding an unknown thunk with zero, one and two parameter bindings, and through `apply`. Preserve these cases when introducing inference for unannotated definitions.

When passing a procedure as an argument, select its entry from the declared `Fn` domain. A known arity can select a checked arm. Proof of the procedure’s entry contracts permits its unchecked arm. For an inline typed lambda, retain any checks the declared domain cannot establish. An ordinary procedure's inferred `escapes:` summary belongs in SSXI. When that evidence is unavailable, pass the original procedure.

Keep the original procedure when the target returns or retains it, including in an escaping closure. In `(def (run (f : (Fn (:symbol) :t)) x) (f x))`, the provider checks an unknown `x` before invoking `f`. Interface methods may retain a procedure argument. For `(subscribe (handler : (Fn (:symbol) :t)))`, dispatch passes the original checked procedure so that later calls still enforce its entry contract.

An `Fn` slot stores the procedure it receives. One possible future representation is a recognizable checked closure with its unchecked procedure in a designated environment slot, for example slot 0. Ordinary application runs the entry contract and calls the enclosed procedure. A call site that proves the contract could extract that entry even when the concrete implementation is unknown. This requires a reliable representation test and a stable way to extract the entry, potentially supported by Gambit. A bare `procedure?` or `Fn` test cannot establish the layout. Evaluate this separately and preserve observable procedure identity on storage and retrieval.

A binder written inside the `Fn` argument type, as in `(f : (Fn {T} (T) T))`, is an explicit promise that the same procedure accepts every instantiation. Its caller may use it on both a fixnum and a symbol and rely on the corresponding result types. Keep that promise opt-in. The current compiler rejects even `(def (use (f : (Fn {T} (T) T))) (f 7))` while compiling the definition. Supporting this form requires establishing the promise at the call boundary, including across modules.

#### Follow-up: existential types for stored or returned values

When strengthening core signatures and migrating stdlib, look for APIs that store or return a value together with an operation that consumes it. Keep `{T}` universal on `def`, `def*`, and `Fn`. For an ordinary call to `(Fn {T} ((Fn (T) :void) T) :void)`, a symbol handler and a symbol already agree on one instantiation. The reason to consider an existential is to preserve that agreement after the two values travel together through an API that hides their concrete type.

Use a heterogeneous work queue as the design test. An entry could have the proposed type `(Exists {T} (Pair T (Fn (T) :void)))`. One producer enqueues a symbol and its handler, another enqueues a point and its handler. Opening an entry gives the worker one fresh abstract type shared by its payload and handler. Calling that handler with that payload should type-check. Calling it with a different entry's payload should require independent evidence that the types agree.

Revisit the syntax once a core or stdlib API needs this guarantee. Consider `∃` as a hygienic Unicode alias for `Exists`, as in `(∃ {T} (Pair T (Fn (T) :void)))`. Evaluate implicit packing from an expected existential type, with the witness erased so the existing pair representation suffices.

#### Instantiating signatures during shallow expansion

The expander selects the first applicable arm of a quantified procedure and matches its formal types against the shallow types of the supplied operands. For `(def {T} (retain (x : T)) => T x)`, `(.x (retain (Point 7)))` selects the checked accessor for `Point.x`. A named thunk declared to return `Point` likewise supplies `R` in `(.x (call-with-parameters make-point))`.

Each substitution is local to the call and uses the prelude's scoped parameter identities from SSI. Repeated occurrences must agree to infer a concrete type. The provider and consumer fixtures exercise direct dots and an inferred `let` binding in a fresh expander, including a provider compiled without SSXI. An opaque thunk leaves the result unknown and the ordinary call available. Shallow inference guides accessor selection and supplies no proof for eliding a runtime check.

### Multiple values

`(Values T ...)` is a subtype of `:t`. A declaration of `=> :t` admits zero, one, or multiple results and gives no count proof. Gerbil reifies zero or multiple values as a tuple. A single-variable binding keeps that tuple and its inferred type. For example, if `read-entry` returns `(Values :symbol :fixnum)`, then `(let (r (read-entry)) ...)` binds the whole tuple to `r`. A later `(let-values (((key count) r)) ...)` binds a symbol and a fixnum. The same typing must work when the producer's only available declaration comes from SSI.

Normalize `(Values T)` to `T`, just as `(values x)` returns `x` itself. If `x` already holds two values, `(values x)` preserves both. The compiler's existing count analysis forwards its operand's count in the unary case, including an unknown count. Test the same forwarding through a procedure returning its type parameter `R`.

Use the proven count in the existing multiple-value receiver lowering. For a known matching two-value result, evaluate the producer once and read tuple slots 0 and 1 directly. Inspect generated Scheme for direct projections and the absence of a tag or count check. Retain the checked receiver for unknown counts and diagnose a proved mismatch for fixed-arity destructuring. Test zero values, ordinary singleton values, binding the tuple whole, ignored components, and dotted receivers with a rest list.

During this increment audit the runtime's `=> :values` declarations. Start with `append-reverse-until` and its named loop, `c4-linearize`, `c4-linearize*`, and `compute-precedence-list`. Publish the exact arity whenever known and use the strongest justified type for each component. A component typed `:t` still allows a caller to use the exact count. Refine the generic list element types when `List` is available.

### Pairs and proper lists

Review and bootstrap the structural type and rule changes before refining runtime lookup signatures. Then retire the `list::t` system class and keep `:list` as a type alias for `(List :t)` until the stdlib pass. Remove the compiler's temporary restriction on unchecked calls with a `:list` argument once structural evidence can discharge it. During the stdlib pass, migrate uses of `:list`, including the `Iterable` implementation in `std/iter/iterators`. Register its iterator on pairs and null to preserve its handling of dotted tails and empty lists.

Implement recursive type references with the generalized type constructors. When resolving a constructor application, give it a stable reference before expanding its body. A recursive occurrence with the same type arguments can then reuse that reference. Keep forward references hygienic and diagnose a cycle made entirely of aliases. Test direct recursion with `List`, mutual recursion through forward names, and rejection of `A → B → A`. Import the recursive declarations from SSI in a fresh process and verify that resolving one layer preserves the recursive reference.

Start with `(Pair A B)` and the recursive definition `(deftype (List T) (U :null (Pair T (List T))))`. Interpret List as the least fixed point: it denotes finite proper lists. Unfold one layer when a query asks about a constructor or projection. A pair alone proves that car and cdr are safe; its type arguments describe the values read from those fields. A proven `(List T)` plus a false null test proves `(Pair T (List T))` on that branch. Test that the membership loop emits one termination test per iteration and no pair checks for its car or cdr. A dotted pair and a cyclic spine must not acquire proper-list membership from the recursive rule.

The constructor `cons` establishes `(Pair A B)` from its arguments. When its tail is a proven `(List B)`, it also establishes `(List (U A B))` for a head of type A. Keep the precise pair projections available. Facts about mutable fields hold at the observation point; an intervening operation that may change a relevant field can require a new check. The pair tag of an already captured value survives such a write. No implicit whole-list scan is needed to optimize ordinary checked car/cdr calls.

The declaration `(deftype (List T) predicate: (list-of? T))` uses the runtime procedure `(list-of? pred xs)` for membership. It visits elements in order and detects a cyclic spine in the same traversal. A predicate may see a prefix of malformed input and is expected to leave the spine intact. A successful check with the membership predicate for T establishes a finite proper list of that element type at the check. When adding recursive unfolding, distinguish mutations to the car and cdr. A subsequent `set-car!` can invalidate the element fact while preserving properness. A `set-cdr!` can invalidate both, including by making a cycle.

The membership test for `(Pair A B)` has the semantics of `pair-of?`. Once the outer tag is known, check only the constrained fields. For example, `(Pair :symbol :t)` needs no cdr read and `(Vector :t)` needs no traversal. Keep the laws for `cons`, `car`, and `cdr` with their operation declarations. Those laws identify which argument or result supplies each component type. A membership test by itself does not establish that a procedure is the constructor or that a particular accessor reads the first field.

Put mutation effects on the builtin operations too. A write to the car preserves finiteness of the receiver's cdr spine. A write to the cdr can splice, truncate, or cycle that spine. Keep `set-cdr!` available on any pair. Truncating a known proper list with `'()` preserves properness. Splicing two individually finite lists can create a cycle if the new tail reaches the receiver. In the absence of a preservation proof, stop using the affected spine fact, including for a list whose tail is the mutated pair. This invalidation is a compiler operation and emits no traversal. Visible wrappers can inherit the effect from their bodies. An opaque implementation that can invalidate its caller's spine fact should declare that effect at its boundary. An explicit `list?` or `list-of?` test can establish membership again when the program needs it.

Define `(AList K V)` as `(List (Pair K V))`. The `WrappedAList` class from `std/list/walist` names the wrapper, leaving `AList` available for the structural type.

#### Soundness at the point of observation

A program may temporarily break a list's shape and repair it before the next operation that relies on that shape. This is safe only while no typed operation can observe the broken invariant without a check. The compiler must have a current proof before selecting an unchecked operation. Each operation requires only its own preconditions. For example, reading a pair's car requires no proof that the cdr chain terminates.

* A declared component type constrains writes. Reject a provably incompatible value at compile time, including at `-O0`. Check an unknown value before storing it. A successful checked store can preserve an established receiver contract. It cannot establish the shape of the rest of a previously invalidated object or preserve a narrower observation of the old value. An unannotated pair or box may still change the type of its contents.
* For `(Pair A B)`, `set-cdr!` is a component write with contract `B`. For `(List T)`, `set-car!` and `list-set!` check the new element against `T`.
* For a list, `set-cdr!` is a splice. The builtin rule `(spine-splice set-cdr! 2 0 1)` gives the arity and the zero-based receiver and tail positions. The compiler rejects a tail whose known type excludes both pairs and null. Otherwise it allows the write without traversing the tail and invalidates the spine proof. Even a finite tail can introduce a cycle. The next required list check covers both finiteness and element types.
* A component read can reuse a live proof of the element type. Index bounds remain a separate obligation. For example, a write through a vector alias can invalidate the element proof while preserving the length. If a thunk can change the contents through a captured reference without a visible write effect, declare the formal `volatile:` to keep the element check.
* A traversal over a known `(AList K V)` supplies a `(Pair K V)` to its inline lambda. The pair tag remains valid after a write. The component types are facts at entry and follow the ordinary invalidation rules. A traversal that can change later elements cannot assume their original types.
* An `immediate-thunk` rule identifies a thunk that runs once before the operator can change the caller's data. In `try`, only the protected body receives the incoming facts. The handler may run after a write. A deferred procedure starts with no such facts.
* A `local-effects` rule keeps writes confined to private storage out of the caller's summary. Method lookup updates the MOP caches and keyword dispatch rearranges its own argument list. A write to caller-visible storage must still propagate.
* On normal return from a structural check, record the fact for the same stable value. Reuse it until an invalidating effect or a control-flow join without that proof. A failed check establishes nothing. A write through an alias can invalidate the fact. Do not retain it across a deferred invocation merely because it held when the closure was created.

```scheme
(def (consume (xs : (List :string))) (null? xs))

(def (splice-and-use (xs : (List :string)) tail)
  (set-cdr! xs tail)        ; no traversal
  (consume xs)              ; validate once, possibly fail
  (consume xs))             ; reuse the proof on this path
```

If the tail reaches `xs`, the first call fails. If the program restores the original tail before either call, both calls can succeed. No traversal is needed between the two writes. The single validation in this example is an optimization at `-O1`. At `-O0` each checked entry can validate independently.

These guarantees apply to checked code under the ordinary stability convention. Use `volatile:` for independently changing storage and declare effects on opaque writers. Explicit unchecked assertions and raw primitives put the corresponding obligations on their caller.

#### Reassigning a procedure binding

After `set!`, keep the guarantees enforced on every write. For example, a checked assignment to a `:string` binding establishes `string?` before the store. A procedure's full signature is erased at runtime, so assignment and application enforce different parts of an ordinary `Fn` contract.

```scheme
(def f (lambda () "ok")
  : (Fn () :string))

(def (install! p) (set! f p))
(def (read-it) (f))
```

The compiler rejects a replacement it can prove incompatible, such as a procedure requiring one argument. When `p` is opaque, `install!` checks only `procedure?`. It never invokes `p`. A zero-argument procedure returning `42` can therefore pass through `install!`. The call in `read-it` checks the returned value with `string?` and reports the violation there. A successful check establishes the type of that particular result. The next invocation can return a different value even without another assignment.

The declared signature travels through SSI so importing modules can check assignments and applications too. A module binding can have writers in other modules. Its declaration alone cannot justify removing the result check.

For a local with a single initializer the compiler can see all assignments, including those in nested procedures. It joins the results of every arm of every possible implementation. For example, both procedures here return strings, so the optimized call needs no result check.

```scheme
(let (f (lambda () "abc") : (Fn () :string))
  (when short? (set! f (lambda () "ok")))
  (string-length (f)))
```

The call still reads the current value of `f`. An unchecked entry or an effect summary belongs to an individual implementation. An unknown initializer or replacement leaves the result check in place. In particular, a mutable formal has an incoming value supplied by its caller. For structural results such as `(List :string)`, each implementation must guarantee the shape on return. An inferred observation of a mutable list alone is insufficient.

`check-return-type!` first compares the inferred result, including the common result of a mutable local, with the expected type. If that comparison fails, `contextual-result-call%` skips mutable callees. Two implementations can both return `(List :string)` while one builds a fresh list and the other returns a shared list. Widening the shared list to `(List :t)` would let a caller store a number where another reader expects a string. Likewise, a common result does not establish that every replacement supports the same polymorphic instantiation. Either deduction would need evidence for every possible implementation.

#### Structural contracts and lookup

A bare `List` denotes `(List :t)`. A hard `: List` contract establishes finite proper-list membership. A soft formal such as `(xs :^ (AList K V))` lets callers reuse membership they have proved. It adds no entry test. An ordinary result declaration still holds for every successful invocation. A conditional result `=> (:^ T)` is available to callers that discharge the premises. The provider must verify the implication while compiling the common implementation for unrestricted soft inputs. The sigil has no standalone cast form.

An ordinary checked formal supplies structural evidence at entry. A call may reuse that evidence until a visible write or a declared or inferred pair-writing effect invalidates it. For example, `(assq key xs)` can use `##assq` inside a procedure accepting `(xs : (AList K V))`. When other code can independently change the spine or its entries, declare the formal as `(xs : volatile: (AList K V))` to retain the checked lookup. Volatility belongs to the formal. A caller passing shared storage to an ordinary formal is responsible for keeping its shape stable for the call. Replacing the caller’s binding leaves the previously passed list intact.

For the runtime migration, start with the soft `aget` and `pget` contracts and verify the omitted-default and thunk-default arms. The loader's search path and the result of `string-split` are lists of strings. Refine MOP queries according to whether they return slot names or descriptors. Defer the runtime/hash signature pass until parametric interfaces can express the key and value types of a particular HashTable. Then carry those types through lookup, defaults, and enumeration. Check each producer for redundant whole-list scans before publishing its signature. Retire the nominal list class in the runtime and compiler together, give pair and null their own direct supers, and retain `:list` as a type alias for bare `List` during the stdlib migration.

Use conditional signatures for lookup operations. With evidence for the alist, `assoc`, `assq` and `assv` return `(Maybe (Pair K V))`. For `aget` and `pget`, let D be the type of the default (or the thunk result for `/else`). The result is `(U V D)`, hence `(Maybe V)` when the default is omitted. Preserve the early return on a hit and invoke a fallback thunk only on a miss. Lower a lookup to its native unchecked counterpart only when the shape and the native arity are proven. Apply the same rule to composed pair accessors, requiring precisely the pairs on the selected path. An unknown shape keeps the original checked operation. No selection rule may introduce a runtime traversal to acquire evidence.

Use the same least-fixed-point semantics as `List` for property lists.

```scheme
(deftype (PList K V)
  (U :null (Pair K (Pair V (PList K V)))))
```

Each recursive step consumes a key and a value together. For a known nonempty `(PList K V)`, one unfolding gives `K` for `car`, `V` for `cadr`, and `(PList K V)` for `cddr`. Its runtime predicate, `(plist-of? key? value? xs)`, checks alternating fields and detects cycles in one traversal. It accepts the empty list and rejects an unpaired final key. The two-argument form returns a predicate, so `(plist-of? symbol? fixnum?)` can also be used as a procedural contract.

`(Vector T)` denotes a boxed vector. `(vector-of? pred v)` checks its elements in order and stops at the first failure. A hard `(Vector :symbol)` entry enforces symbol membership. In a quantified definition, a hard `(Vector T)` entry checks `vector?` once and the common body can use the boxed-vector representation. A user-defined structural constructor supplies the same information through `runtime:` when all its arguments are type parameters. Packed vectors have separate accessors.

Structural types can declare existing procedures as accessors and mutators. The type name marks the receiver and `_` stands for an operand such as a vector index. Each clause names the type parameter of the value read or written. For example,

```scheme
(deftype (Box T) runtime: :box predicate: (box-of? T)
  accessor: (unbox Box => T)
  mutator: (set-box! Box T))
```

The clauses can repeat. The receiver’s type supplies the declaration, so the same procedure can serve more than one type. A read through a concrete contract checks the value observed, and a write checks the supplied value before applying the mutator. The compiler can use the accessor declaration when proving a conditional result.

Soft inputs remain unchecked, including `(v :^ (Vector T))` and `(xs :^ (List T))`. The library can publish a conditional result for callers that prove the input. Representation checks belong at the public entry of a hard contract so that calls through an extern get the same protection.

### Shrinkage and bounds

Give the operations that shorten builtin containers a `shrink` effect. Initially one bit suffices for all containers. Infer it through procedure bodies, including recursive groups. When a higher-order procedure applies a procedure argument, include the argument’s possible shrink effect. A complete effect signature that omits shrink guarantees that the call preserves existing bounds. Check that guarantee against a visible body. A type-only declaration has room for inferred effects. An opaque call defaults to no shrink. A boundary that admits an opaque procedure argument that can shrink a container must explicitly declare the shrink effect. A visible procedure argument or direct callee that can shrink a container supplies that information by inference. Publish inferred shrink effects for client compilations in SSXI.

On a call that may shrink, discard lower bounds learned from observing the lengths of shrinkable containers. This covers shrinking through an alias, including one held in a closure, with no alias analysis. On a call known to preserve bounds, keep those lower bounds even if elements change. For stable local values `i` and `n`, the fact `i < n` survives either call. The extra premise for unchecked access is `n <= current-length(v)`. Growth also preserves that premise. An ordinary thread switch preserves the observation under Gerbil’s default assumption that other threads do not shrink this vector concurrently. Consider an explicit volatile container declaration separately for programs that do this. Continuation re-entry needs its own execution guarantee.

Use the same counted vector loop for two tests. With an element-writing helper, its initial bounds proof should cover subsequent reads. With a helper that shrinks the vector through a captured alias, the next read must check its bound again. Run both with the helper in a separate module as well.

## First use of the engine

Builtin declarations identify which observations an effect can invalidate. For example, `(invalidates shrink extent)` and `(invalidates shrink before-end)` protect the two facts that depend on a container's length. The compiler reads ordinary procedure effect signatures and explicit `@effect` annotations, propagates the effects relevant to these rules through visible bindings, and publishes inferred `(procedure-effect binding effect)` facts in SSXI. A new effect can invalidate a different relation using the same machinery.

Put the Horn-clause evaluator in `src/gerbil/compiler/inference.ss` as `:gerbil/compiler/inference`. A query takes a rule database, the facts available at one program point, and a goal. It returns proven, refuted, or unknown, with derivation evidence for the first two. Unit tests can supply rules and facts directly. The existing CFG walk supplies facts through its transfer, split, and join procedures. The optimizer consumes the answer and decides which checks and calls to emit.

Keep trusted Gambit rules in `builtin.ssxi.ss` and compile them to raw SSXI. The true branches of binary `<` and `fx<` can establish the same ordering relation. The bounds rule consumes that relation regardless of its source. Distinguish public call requirements from the premises of a particular lowering. Refuting a public requirement diagnoses a reachable failing call. Refuting the no-overflow premise of unchecked fixnum addition leaves generic exact addition available.

The first fixture derives a conditional summary for a local range predicate and uses it at a checked `vector-ref`. With SSXI generation enabled, O0 and O1 providers publish the successful branch's predicate calls in a `declare-predicate` record. Each arm gives its arity and the observations over its positional arguments. For example, `(2 (fx< (arg 0) (arg 1)))` records a comparison on success. A variadic arm uses its minimum arity in a singleton list. An arm without observations still participates in first-match dispatch. A client instantiates only the selected arm. Opaque predicates and missing summaries leave the checked operation available. Public syntax for authoring rules is a later design decision.

Indexed families declare their length operation with `(indexed-length vector-length ##vector-length vector)`. Each getter or setter names that family, for example `(indexed-operation vector-set! ##vector-set! vector-length set!)`. Its `public-call` schema lists the checks established on successful return. A setter can require receiver mutability and constrain the stored value. The `can-lower` schema authorizes the primitive, and the setter lowering returns `#!void` after the store.

The homogeneous vector families declare the element domain shared by reads and writes. Integer widths are refinements of exact integers. A checked argument such as `(byte :~ u8?)` and an earlier successful user predicate can supply the same range evidence. During the stdlib pass, alias the existing `uint8?` through `uint64?` and `sint8?` through `sint64?` in `:std/number/misc` to their corresponding runtime predicates and keep their public names.

Cover every checked Gambit procedure with an equivalent inlined `##` operation. Associate the public binding and arity with its primitive and the preconditions for substitution. A distinct proof obligation represents each check, including representation, bounds, overflow and any required numeric or argument contracts. Preserve evaluation order and evaluate each operand once. When all obligations hold, emit the primitive directly. When only some hold, emit just the residual checks if they preserve the checked procedure's behavior, including generic arithmetic on overflow. Keep the public call when the remaining behavior cannot be reproduced. Validate coverage against the selected Gambit compiler's primop inventory. Test generated Scheme for fully proved, partly proved and unknown inputs alongside boundary and failure behavior.

Start with a procedural range contract. On the successful edge of its check, record the predicate with the actual values checked. A library rule can derive bounds from that fact. For example, a successful check of `0 <= i < n` can discharge an indexed read's bounds obligation if the compiler can also establish that `n` is still the length of that receiver. Keep the receiver-type, index-type, and bounds obligations independent.

A registered inline interface method can assume its declared argument preconditions. This applies to the raw implementation obtained through `method-ref` too. An ordinary interface call checks the arguments. The prelude identifies each checked argument by the provider's predicate helper and the implementation's actual formal bindings. The compiler instantiates the helper's SSXI summary at method entry. This preserves lexical scope for private predicates and works when the implementation renames the arguments. The raw receiver differs from the wrapper seen by the public entry, so observations that require the wrapper are unavailable.

The forwarding fixtures exercise a `Reader.read` with three dependent ranges and a separate interface with a keyword argument. Both retain dynamic dispatch. A predicate summary may contain a computed operand such as `(value extent u8vector-length (arg 1))`. The `extent` dependency expires on shrink, including a shrink in a later argument's predicate. Scalar observations survive. A changed argument needs its own proof, and an effectful predicate still runs on each checked call. Oversize summaries and unavailable helper summaries leave the ordinary checks in place.

A procedure can publish a unary postcondition with `=> (:~ pred)`, `=> (:~ pred : T)`, or `=> (:~ pred :- T)`. The predicate observes the returned value after any type adaptation. The unchecked entry also enforces it. The arm's SSI declaration preserves the predicate syntax. Compact SSXI summaries supply facts about stable predicates. For a byte producer, a proved `u8?` result discharges the payload obligation of a subsequent byte-vector store. The destination and index have separate obligations.

Use the buffered reader as the disjunction fixture. A method can declare `=> (:~ eof-or-u8? : (U :eof :fixnum))` where `eof-or-u8?` tests `(or (eof-object? x) (u8? x))`. Both values must survive the public return check. On the false edge of the EOF test, the byte fact applies to that same result. Keep effectful or opaque alternatives checked. Apply the signature to the stdlib reader during its migration.

The checker asks one query per obligation. A proof removes the check. A refutation can diagnose a provably invalid call. An unknown answer keeps the ordinary checked operation or its residual checks. Unknown is also the answer when the engine reaches a search limit. Failing to find a proof cannot establish the opposite proposition.

Facts belong to CFG edges and refer to particular values. At a join, keep only what holds on every incoming path that reaches it. Check an effectful predicate whenever the program requires its effects. Reusing an earlier successful check requires proof that omitting the application preserves its effects and that the observations supporting its result still hold. Keep facts about captured scalar values across calls and unrelated writes. Passing a lexical variable passes its value. An unknown call preserves facts about the binding, even when it receives the value, if the only assignments to that binding are visible in the current flow. A local set! starts a new value at that point. Where a nested procedure can set! that same binding, keep the declared type and be conservative about refinements on a later read across an unknown call. This exception can be identified from lexical assignment sites. A fact about an observed container length depends on the shrink guarantee above. Give a rule that uses mutable state a specific stability condition. If an opaque predicate has no such condition, retain its runtime check when needed again. The first engine should work without whole-program escape or alias analysis.

The engine should expose its premises and derivations. Start with compiler-verified or explicitly trusted rules for primitives and contracts. Arbitrary library assertions that authorize unchecked code need a trust model before they become public syntax. The archived `src/notes/typed-gerbil/inference-rules-review.ss` contains worked examples for the design review.

## Integration order and evidence

1. Establish a clean CFG baseline with the staging changes and PR 1530. Run the core tests and the make dependency/parallel-worker tests. Measure a clean stage1, an incremental compiler-module build, and a representative source compile. Record wall time, peak memory, core affinity, build concurrency, and optimization level. Use the same six physical performance cores for comparisons, with other builds idle. Keep a generated Scheme sample for code comparisons.
2. Bring up the typed prelude first, as an explicit prelude while the default still bootstraps. Start with type construction and SSI round trips. Store expansion-friendly types on the original bindings. Use the existing `:repr` protocol to encode declarations as reconstructible type terms with hygienic references to named types and scoped type parameters. Keep runtime descriptors available for actual class tests and allocation. Give the AST compiler a reader for the same terms. Port rich calls, typed constructors, and interface and dotted syntax in increments with checked execution. Test a fresh importing expander with SSI alone, including recursive references and a dot on the result of an imported parametric constructor.
3. Introduce the rule evaluator beside the CFG. Use the declared signatures from the prelude. Verify successful branches, joins, reassignment, calls that might change a receiver, and effectful predicates. Lower direct arms and interface dispatch as their obligations are proved. Compare a local call with a separately compiled call, including an unannotated client. Measure proof cost and inspect generated code.
4. Express arithmetic and container operations as rules. Test plain generic arithmetic with known fixnums, overflow with generic fallback, and flonums. Test indexed operations with all, some, and none of their preconditions proved. Compare generated code and runtime against checked reference programs at numerical boundaries.
5. Bootstrap and compile core, stdlib, and tools before expanding the language. Keep regression programs for previously accepted unsafe lowerings and previously rejected ordinary programs. Each increment must leave a usable compiler.

Compiler speed is a release criterion. Track expansion, Gerbil analysis, gsc/gcc, and linking separately. Also measure rule queries, cache misses, metadata bytes read, and memory when the engine is introduced. PR 1530 parallelizes std/make builds. At the restart checkpoint the stage1 driver still schedules its own compilation groups.

### Standard library refinements

Use ordinary arithmetic where inferred types and bounds preserve the
behavior and lowering. Keep fixnum operations where the API requires a
fixnum error or the algorithm relies on wrapping. Compare optimized
Scheme and Gambit C for generic calls, overflow fallbacks and residual
checks. Exercise empty inputs and boundary values.

- Keystore framing checks the decoded length with `fixnum?` before
  arithmetic. A four-byte count followed by 32-byte seeds gives
  `(= (modulo n 32) 4)`. The minimum and maximum lengths are checked
  separately. This avoids subtracting the header size before the modulo.
- `std/interface` uses the prelude's checked prototype call for
  `defcall-interface-method`. The unused `/fallback` variant and its
  raw dispatch helpers bypassed the method contract and were removed.
- The library spells a proper list of unknown element type `List`.
  This has the same contract as the compatibility alias `:list`.
  Use `(List T)` where a more precise element contract is useful.
- Write casts on local initializers in the binding itself. In a named
  `let`, unannotated variables can precede annotated ones.

#### Extensible vectors

`ExtensibleVector` is the default `(ExtensibleVectorOf :t)` instance.
Use `:>` to select a concrete instance for either conversion.

```scheme
(definstance IntegerVector (ExtensibleVectorOf :integer))
(def primes (:> IntegerVector (list->ExtensibleVector '(0 2 3 5 7 11 13))))
```

Indexed operations address the entire capacity. Conversions back to lists
and vectors return the prefix before the fill pointer. The vector constructor
shares its argument until growth, so writes through other aliases must
preserve the element type. A push that grows the default instance fills
spare slots with `#f`. Other instances use the pushed value by default.
Explicit extension needs a valid fill only when allocating more storage.
The memoizer publishes each entry after computing it successfully, so a
failed computation can be retried. Byte and bit vectors stay specialized.

#### Returned procedures and arithmetic results

For `(def before? (compare-symbolic symbol->string string<?))`, the domain
of `symbol->string` determines which inputs the returned comparator accepts.
The compiler preserves the verified `(Fn (:symbol :symbol) :boolean)` on
the immutable binding and in SSXI. It checks the arguments at each use
before inferring `:boolean`. A `procedure?` check alone establishes no
result guarantee. This matters for procedures retrieved from storage,
including the value arm of a table lookup with a default. An explicit
`(:- expr (Fn ...))` asserts the full signature. The programmer is
responsible for that claim.

Return verification uses the arithmetic lowering rules at both optimization
levels. In `std/string/uuid`, `(arithmetic-shift (u8vector-ref u.bytes 6) -4)`
fits a fixnum. A guarded operation with a generic fallback keeps its wider
result type. The enclosing return declaration cannot establish the bound.

#### Related loop indices

In `std/net/uri`, `uri-decode` starts with `i = j = 0`. Each recursive call
advances the input by one or three bytes and the output by one. Comparing
the initial values and the increments on every call proves `0 <= j <= i`.
The guard `i < len` then covers both the input and the fresh output of
length `len`. The same rule allows an unchanged index on a skip branch.
A local offset by a nonnegative literal preserves the order, so checking
the last position in a group can cover earlier positions.

The induction accepts nonnegative integer literals and steps described
by the `index-sum` result relation. An unknown step rules out that index.
Passing the loop procedure as a value rules out induction. Shrinking a
buffer invalidates the length evidence. Only a live bound establishes
that a natural index fits a fixnum. A checked `fx+` step can raise but
always returns a fixnum on success, while generic `+` can widen.

The loop rewrite compares the facts at each check with and without
the inductive hypothesis. A recursive operand may contain its own
branches and sequences. Analyze that region under both sets of facts,
including effects of earlier expressions and possible sibling effects.
In the type guide's `count-zeroes`, the read under `zero?` should lower
to `##u8vector-ref` just as it does when the byte has a local name.
A length computed in the test supplies a fixnum bound on that path.
It need not be invariant across iterations. The separate arithmetic
pass still needs a named length to lower the comparison and successor.
Follow up by sharing that numeric evidence without carrying a mutable
length across effects.

#### Constructed containers

A fresh vector satisfies its checked result contract when its fill and
every visible store satisfy the element contract. Passing the vector to
another operation, rebinding it, or storing a value of unknown type keeps
the scan. This proof covers `make-uri-encoding-table` in `std/net/uri`.
A vector write preserves evidence about a pair of characters but can
invalidate a shape such as `(List (Vector :char))`.

For an inline procedure returning a freshly built pair or `#f`, the result
proof retains the pair fields locally. This lets `form-url-decode` return
`(AList :string (Maybe :string))` without rechecking the retained pairs.
A captured reference alone provides no evidence about its current fields.

Optional prepends share their tail with the shorter branch. Joining the
element types once per prepend keeps the WebSocket server’s upgrade headers
typed across both branches. The HTTP client still checks the result when
the caller supplies a soft `headers:` tail.

#### List accumulators and traversals

For a named loop with an empty list seed, check that each recursive
argument carries the accumulator unchanged, prepends complete groups
of elements, or uses another result of the same loop. The result
contract can select the spine family. Its declared width determines
the grouping. Infer the type of each field from the prepends and join
corresponding positions across groups and branches. A normal exit can
return the accumulator or apply a declared element-preserving operation
such as `reverse!`. This covers both the
nested traversal in `s3-object-keys` and the branches of the static HTTP
mux parser. An unknown step or an exposed accumulator keeps the result
check. The proof does not authorize an unchecked destructive reversal.

For example, `[key value . out]` adds one group to a `PList`. Both
expressions must satisfy their respective contracts. An odd number of
prepends in a single step keeps the check. For an `AList`, each group
contains one pair. A loop can build fresh pairs and reverse the outer
list on exit without checking their fields again. For a reused pair,
a write that could affect its contents invalidates the proof.

For iteration, follow each recursive input back through lexical aliases,
parallel bindings and single-use local calls. Explicit calls and native
projections from `match` use the same declared paths. An unchanged input
or a tail beginning at a group boundary preserves the type. For example,
`cddr` advances a `PList` by one group and `cdr` loses alignment. A
nonempty test proves that the first group exists. A projection into
the following group still needs a check. An unknown tail or a possible
write to the spine prevents the deduction. In the static
mux dispatch loop the `pair?` guard establishes that the head exists,
while the list supplies its `StaticRule` type. The checked binding
`(using (rule : StaticRule) ...)` enables dotted access in the expander.
The compiler eliminates the check and emits both field reads directly.

#### List results and their consumers

A checked read can establish a type parameter even when the shared
procedure checks only the representation of its input. In
`list-random-ref`, the entry checks `pair?`, `length` checks the spine,
and a successful `list-ref` returns the declared element type `T`.
The accessor declaration supplies that last fact. It does not justify
skipping the accessor's own checks. A visible write through an alias
can invalidate the fact. Soft and volatile inputs supply no such guarantee.

When a higher-order procedure returns the result of an inline lambda,
keep the alternatives of a fresh product until checking the consumer's
contract. In `scram-parse-message` the two branches construct pairs whose
second fields are a string and `#f`. The aborting handler contributes no
other result, so the mapped list satisfies `(AList :string (Maybe :string))`.
A handler returning an unknown value keeps the check.

In the S3 client, `s3-bucket-names` supplies the element type across the
module boundary, so the ordinary `make-client-bucket` call needs no
per-name check. The private signing comparators accept pairs of strings
constructed by their callers and use direct field reads and comparisons.

#### Decoded byte ranges

A live extent of 256 covers every byte index. The same rule works for
other unsigned widths and requires a strict upper bound. An extent of
255 still needs a check. Bitwise AND, OR and XOR of two unsigned values
of the same width preserve that width. For an exact left shift, the
input's upper bound must leave room for the shift.

In `std/net/uri`, `hex-digit-value` returns a digit or 255. One test,
`(<= (bitwise-ior hi lo) 15)`, bounds both digits because the operands are
nonnegative and OR preserves every set bit. A negative operand would
invalidate that inference. Shifting the high digit by four and combining
it with the low digit then yields a byte. When an earlier premise binds
a symbol, the engine can use the first-operand index for the next premise.
This keeps the proof within the existing work budget.

A custom substitution vector can contain arbitrary values. Check that a selected
entry is a character and its code is at most 255. The lower bound follows
from `char->integer`. No preliminary scan is needed. All three paths use
ordinary `u8vector-set!` and lower to the primitive.

When an arithmetic operation requires a proof and has no guarded
fallback, the compiler can apply its rule while the branch facts are
still available. In `uri-decode` this lowers `(arithmetic-shift hi 4)`
and the following `bitwise-ior`. An upper bound alone leaves negative
overflow possible, so the checked operation must remain in that case.

A parallel `let` publishes observations such as a string length to its
body. Every initializer sees the incoming context. A sibling that can
shrink the observed container may execute last, so the body cannot rely
on that length.

#### Results with several nominal alternatives

Joining the two exits of a buffered read by class alone yields
`:immediate`. When checking a declared union of classes, first compare
each exit with that union. If all normal exits satisfy it, elide the
check. A branch returning an unknown value keeps the check. This
local query leaves ordinary joins and the rules for mutable structural
types unchanged.

`read-u8`, `peek-u8` and the buffered-reader methods declare
`(U :fixnum :eof)`. Proving the narrower range 0 through 255 on the
non-EOF branch would also require carrying the byte predicate through
the disjunction. Avoid a per-byte result check in these implementations.

#### Higher-order calls with keyword arguments

Keep the quantified signature on the public binding when lifting a
keyword procedure. Store the dispatch information separately so that
the compiler can infer the result from a procedure argument and still
select the positional worker. Test both a supplied keyword and an
omitted default from a separately compiled client.

The file reader and writer helpers preserve the result of the supplied
procedure. For an inline lambda with plain positional parameters, match
the enclosing call's optional and keyword arguments before supplying
dotted access hints. Preserve each occurrence in the source call. A
macro can pass the same syntax object in two positions whose argument
types differ. The hint supplies no proof of an entry contract.

### Component contracts in source evaluation

Source evaluation in `gxi` checks a declared `(List :string)` on entry
but accepts `(set-car! xs value)` when the caller supplies an integer.
Compiled modules check the store at both optimization levels. Investigate
sharing the component guard logic before the interpreter discards binding
information. Use the existing type operation declarations and preserve
operand evaluation exactly once. Cover user-defined operations, aliases,
shadowing and untyped receivers without pulling the optimizer into scripts.

### Type system reference

After the code changes are complete, write a user-facing reference for the type system. Use tested examples to explain checked, unchecked and soft contracts, inference, parametric types, templates and interface dispatch. Cover mutation and soundness at the point of observation, including when a structural check can be reused and [what a checked assignment to a procedure binding guarantees](#reassigning-a-procedure-binding). Distinguish language guarantees from optimizations that depend on the compiler's available evidence.

### Builtins and method calls

Mark optional and keyword lambda expansions with `@rich-lambda` so arm lifting and method specialization inspect their layout only for marked expressions. A plain case-lambda already has its own core form. Keep executable checks and the corresponding contract annotations on the arms. The existing direct-call macro can continue lifting those checks while the compiler gains the ability to specialize aliases and higher-order calls.

Extend the prelude's existing class and interface metadata with a shared type representation protocol. Their current common parent, `runtime-type-info`, includes a runtime descriptor. A constructor such as `List` and an application such as `(List Point)` also need representations, even when the application has no distinct runtime descriptor. Keep the live object available to macros. Use its representation at the compiler boundary so the bootstrap compiler can read an annotation without knowing the prelude object's slot layout.

The existing SSI binding writer calls `:repr` and the importing expander evaluates the resulting `type:` expression at the next phase. Encode a named type as a hygienic reference to its defining syntax binding. Encode an application by its constructor and arguments, and a procedural obligation by the predicate binding and the actual formal arguments it checks. Keep the nominal type alongside the obligation. Test an imported alias and a recursive or forward reference in a fresh process, with SSI alone. A compiler reading the same declaration must recover the same predicate identity and argument order.

### Lexical bindings, shallow inference, and dots

Attach declared types to the lexical bindings introduced by `let` and lambda formals. For rich formals, a later default must see earlier typed arguments. In the same increment, give the expander a shallow expression-type query shared by binding expansion and dotted syntax. It can obtain a type from a resolved reference, a cast, or the declared result of an applicable procedure arm, constructor, accessor, or interface method. Leave the result unknown when the available arms give different answers and the call cannot be disambiguated. Keep inferred information distinct from a declaration so the compiler can refine it and an initializer alone cannot impose a new contract on later assignments.

Use the query for `let` and `def` initializers and for receivers in dotted references, calls, and assignments. Resolve each segment against the type of the preceding expression. Test that `(let (p (make-point)) p.x)` and `(.x (make-point))` both resolve the accessor from an imported constructor's SSI and evaluate the constructor once. Cover lexical shadowing, nullable receivers, a dotted access in an optional default, and a multi-segment method call.

Keep `(using (x : T) body ...)` as shorthand for `(let (x x : T) body ...)`. The contract applies to the inner binding for the duration of the body. Several clauses nest in source order so later checks can refer to earlier bindings. Preserve interface adaptation and the scope of assertions. When introducing a new name, prefer a typed `let` or let the expander infer the type from the initializer.

### Compiler follow-up

For the inference-engine increment, publish compact summaries of proven facts in `.ssxi` for procedures, including lifted contract helpers referenced by a published signature. Key each summary by the provider binding and, where needed, the arm. Express premises and conclusions in terms of its formals and result so a consumer can substitute the actual arguments. For example, a successful helper call could establish that its second argument is at least its first. Test that a fresh compiler can eliminate a redundant check from that summary and retains the check when the summary is absent or its premises are unknown.

Audit each emitted declaration against what can already be recovered from the module’s SSI bindings. SSI owns general module interface metadata, including declared types and procedural contracts. SSXI owns compiler-specific metadata, including inferred facts, optimized entries and, once the rule engine is in place, inference rules and summaries. Load it directly from the directory of the resolved SSI. Test with two load paths containing different builds of the same module.

Use a standalone `.ssxi` as the compiler metadata format for both builtins and separately compiled modules. Compile the maintained `src/gerbil/builtin.ssxi.ss` declarations at build time. For generated module metadata, have the writer emit the same format directly from the facts it already collected. Use one reader throughout separate compilation and bootstrap. Test in fresh processes with the metadata source unavailable, compare builtin and provider facts with the source-based path, and verify that loading either artifact never enters the expander. Measure cold load time and allocation for a single file and an import closure. The existing per-optimizer cache already avoids repeated imports within one compilation.

Keep the full callable signature on the procedure binding and in its module interface. A separately compiled caller needs the argument contracts, accepted arities, keyword layout, and result. A declared `Fn` on a variable describes what its clients expect. Discovering an unchecked implementation entry requires evidence about the procedure itself.

The `@return` path reconstructs each implementation arm's argument declarations from its lexical formals. It works for anonymous lambdas as well as named procedures. A missing result declaration is `#f` and invites inference. An explicit `:t` survives separate compilation. The checked procedure binding identifies its unchecked entry and arm lifting transfers that link to the full positional implementation. The interface constructors use the same formal bindings and `@return`, with `(@effect cast)` recording their cast effect. Both compiler passes now consume the new representation.

For module-level procedure declarations, preserve each input predicate's syntax and a hygienic reference to its executable helper. The helper lives in the provider and accepts the preceding formal values in order followed by the candidate value. The checked and unchecked entries of an interface method share its helpers. The compiler can use this calling convention for residual checks without copying a predicate expression across lexical scopes.

Derive accessor and mutator signatures from the class and slot already recorded on each operation binding. For a slot of type `T` on class `C`, expose `(Fn (C) T)` for the getter. Resolve the setter result convention in this increment. The generated setter currently returns its receiver on success, while the checked wrapper and compiler signature declare `:void`. The proposal is to specify `(Fn (C T) C)` and preserve receiver identity across checked, unchecked, and inlined named setters. Test an inherited setter on a subclass instance and evaluate the receiver expression only once.

Preserve nullability, inherited slot declarations, and the hygienic procedural contract on the setter's value argument. Keep receiver checks and slot-value checks distinct when describing raw entries. Test that a fresh client using SSI alone infers the same result from the named getter and the dotted read, and that lowering a checked setter preserves its residual predicate check.

Use the existing `@loop` hint and recursive bindings to infer loop variable and result types at a fixpoint. Test a base case, a recursive back edge, an opaque call and a loop with an escape. A recursive result awaiting refinement must be distinguishable from an unknown external result.

At `3a0ed8c7c`, running call optimization once, twice and three times took 32.769, 33.429 and 34.263 seconds respectively to regenerate the bootstrap (medians of three interleaved runs on CPUs 0, 2, 4, 6, 8 and 10). All 90 static modules had the same emitted operator counts. Comparing successive ASTs within one process found two newly unchecked calls in `expander/module`, to `direct-method-ref` and `error`. Both already compile under `(declare (not safe))`. The third pass only repeated `@values-count` annotations.

A separate `let-values` probe showed where revisiting a rewritten expression pays off. Given a fixnum `n`, the first pass reduces `(if (fixnum? n) (two f) (fallback))` to `(two f)`. The declared two-value result of `two` then suffices to remove the receiver's count check. The second pass removed it and the third produced the same Scheme.

The single-pass implementation now consults the rewritten right-hand side when the source has no known value count. It produced the same Scheme for the probe as the two-pass compiler, apart from the module timestamp. The regression also exercises a result declaration imported through SSI and an opaque call that still needs a count check. Stage1 built in 118.14 seconds. Three bootstrap generations with the rebuilt compiler took 32.45, 32.47 and 32.71 seconds on the same six cores.

Use the back edge to reuse stable checks on invariant operands, including checks whose summaries come from another module. Hoist a check to entry when execution and error ordering permit. Otherwise consider peeling the first iteration: keep the original check at its original program point and run the remaining iterations without it when every path reaching that back edge establishes the fact. Test zero trips, conditional checks, effects before the first check, and effects that invalidate a fact between iterations.

Discuss type parameters for classes and interfaces before selecting their binding and substitution rules. An instantiated interface should expose concrete method result types. Later, try inferring polymorphic procedure signatures by assigning candidate type variables to untyped inputs, unifying them with body constraints and generalizing the remaining variables where sound.

Put public declarations needed at expansion time in the prelude, including declarations for existing extern bindings. A Gerbil runtime binding publishes its declaration through its defining module. Keep backend primitive preconditions and lowering rules in compiler metadata. A checked builtin can delegate to a primitive once its preconditions hold. A source import should give dotted expansion the same answer whether or not supplementary SSXI is installed.

In a dotted application, first look for a slot with the complete segment name. If none exists, `(obj.Interface::method args ...)` checks the declared method arguments at the call site and dispatches through the prototype with the raw receiver. The same rule applies to `(.Interface::method expr args ...)`. During the stdlib migration, update `std/interface`'s `defcall-interface-method` to use this checked path. Its current direct dispatch bypasses the method's argument contracts.

Proposed dynamic method policy: a visible template supplies a hygienic namespaced selector and a declared call signature. Typed registrations for that selector must satisfy the declaration, including overrides in other modules. Ordinary runtime lookup still chooses the implementation. A bare method with no template uses ordinary dynamic dispatch with unknown result and effects. The compiler can establish new facts from subsequent checks.

The return-type pass currently preserves the element type of `reverse!` for a fresh spine or an immediately checked operand. A call on a `(List T)` formal can still publish bare `List`. Reuse the CFG's valid structural facts when inferring result summaries, including after an argument has been checked and before a visible write.

In a later increment, use Gambit's object mutability marking as evidence for destructive primitive calls. For example, lowering `reverse!` to `##reverse!` requires proof that each pair being rewritten is mutable. A proper-list proof alone establishes only the spine shape. Measure the benefit on fresh spines and retain the checked call when mutability is unknown.

### Move evaluation and syntax into the expander

Near the end of the workstream, move `gerbil/runtime/eval` and `gerbil/runtime/syntax` into the expander package. The runtime aggregate imports and reexports both modules, and `runtime/init` wires `__compile` to the expander through `__compile-top`. Revisit that wiring and consolidate the overlapping AST and syntax operations in the expander.

Compare the linked modules and binary size of the same small compiled program before and after the move. A program that never expands or evaluates source should be able to leave that code out. Exercise script loading, macro expansion, and bootstrap to verify the expander side of the move.

### Deferred proposal for unsafe binding assignment

Native globals that support mutation should provide a setter in the defining module. Block compilation can optimize reads of a binding the defining module never assigns. Any future proposal for `%#unsafe-set!` must account for code already compiled under that assumption.

### Checking custom constructors (proposal)

`new-instance` fills the object with `#f`. At each normal exit of a custom constructor, every slot whose contract excludes `#f` must have been initialized. For example, `QueueOf` needs writes to `front` and `length`. Its nullable `back` may retain the initial value. Count a default only if this construction path actually installs it.

Track writes to the receiver through slot mutators and positional or keyword initialization. Intersect the initialized sets from returning branches, excluding aborts. Check each constructor arm and use the actual constructor selector. Check an inherited initializer against the concrete subclass, including new slots and specialized template contracts. Carry summaries of established writes in SSXI so that a parent initializer or a known helper can contribute its guarantees across modules.

Reject a demonstrable omission with a diagnostic identifying the slot and the returning path. Consider a constructor warning for unresolved helper effects. Ordinary `new-instance` allocation remains available to deserializers. This analysis concerns required slot initialization at constructor exit and adds no runtime traversal.

### Deferred proposal for slot initialization

Revisit `const:` slots and once-only `lazy:` initialization in a separate language proposal after this workstream. That proposal must explain how opted-in slots behave through aliases, setters, and reflection while preserving existing unannotated code. The current compiler and prelude can ship without tracking initialization across writes or escapes.

### Late experiment with a primary structure tag

Test a Gerbil-specific configuration in the Gambit fork after the language and compiler changes settle. In Gambit `b3ff304f`, the configured 64-bit C header has three tag bits, zero self-tagged flonum tags and a dedicated vector tag (`011`). Reassign that tag to structures in configurations which currently give it to vectors. Vectors can use their ordinary header subtype. This also accommodates the one-tag self-tagging configuration without changing its flonum encoding. Leave two-, three- and four-tag self-tagging modes, NaN boxing and 32-bit builds on their existing layouts initially. An apparently vacant even tag in the current layout would also require changing the low-bit heap-pointer test used by the collector.

The C backend already emits `STRUCTUREP` and `VECTORP`. An isolated GCC 16.2 x86-64 assembly comparison showed the subtype header load moving from the structure test to the vector test. Class identity and ancestry still require the descriptor. In a separate C probe the straightforward tag substitution made GCC flag an uninitialized `___temp` in `___STRUCTUREDIOP`. Today the header test incidentally saves the operand there. Bind the operand explicitly before testing it.

Audit inline allocation and length access in `gambit.h.in`, permanent and still allocations in `lib/mem.c`, constant relocation in `lib/setup.c`, processor/VM objects and the class-descriptor and serialization paths. The moving collector forwards the original tag. The Gerbil C-target MOP must derive its primary dispatch table from the selected configuration, classify a structure by its actual descriptor (including shadow classes), and recognize ordinary vectors on the subtype path. Rebuild Gambit, Gerbil and native extensions together in each isolated build tree.

Test compiled and first-class predicates, checked accessors and mutators, inheritance, static constants, serialization, moving/still/permanent objects, forced GC, threads, and flonum edge cases. Compare positive and negative checks with mixed inputs and a vector-heavy control. Measure pinned stage1 and bootstrap generation on identical sources and flags across repeated runs. The assembly observation measures instruction selection only. Decide on enabling the option using whole-program timings.

### Bootstrap generation baseline

Measure `make rebootstrap` alongside stage1 for compiler changes. The target regenerates builtin SSXI and runs one optimized `gxc -s -S` batch over core, runtime, expander, and compiler. Its wall time covers source expansion, optimization, and writing Scheme and metadata. Stage0 consumes that output in a separate build.

On 2026-12-04 the dotted-access and interface-verification worktree based on `3b2994316` took **29.858 seconds median** over three successful runs. The filesystem cache was warm, the stage1 compiler was already built, and the core tests had finished before timing. Each run regenerated the complete output.

| Run | Wall (s) | User CPU (s) | System CPU (s) |
| --- | ---: | ---: | ---: |
| 1 | 30.035 | 29.338 | 0.539 |
| 2 | 29.811 | 29.214 | 0.530 |
| 3 | 29.858 | 29.238 | 0.505 |

Use the same six physical performance cores as the stage1 measurement. In Bash, run the following three times after building stage1 and report the median wall time. Record the compiler revision and any uncommitted source changes with the samples.

```bash
TIMEFORMAT='wall=%3R user=%3U sys=%3S'
time taskset -c 0,2,4,6,8,10 env -u GERBIL_BUILD_NOOPT GERBIL_BUILD_CORES=6 make rebootstrap
```

### Stage1 baseline

On 2026-12-03, `make stage1` took **128.876 seconds wall time** at `b66e8601b` with Gambit `b3ff304f1`. The host was an Intel Core 7 240H with GCC 16.2.1. A fresh checkout was configured with `--prefix=/usr/local/gerbil`. Both `make boot` and `make stage0` completed before timing, so the filesystem cache was warm and the Gerbil stage1 output tree was empty. The timed invocation was equivalent to:

```sh
GERBIL_BUILD_CORES=6 taskset -c 0,2,4,6,8,10 make stage1
```

The six CPUs were the even-numbered hardware threads of six distinct performance cores. The build used the default optimized configuration. Core compilation took approximately 85 seconds and BACH compilation and linking took approximately 43 seconds. Outside the timer, the resulting `gxi` evaluated an expression and `gxc -O` compiled `runtime/c3.ss`.

The performance goal is to keep a clean stage1 at or below **3 minutes wall time** on this host with the six pinned performance cores. Use the measured 129 seconds as the regression baseline. Repeat an apparent slowdown under matching conditions and justify any reproducible increase, even when the build still meets the three-minute goal.

The first vector-read proof increment built stage1 in 145.237 seconds with an empty target core library and CPUs 0, 2, 4, 6, 8 and 10. The resulting compiler regenerated the bootstrap in 32.888 seconds. These are single wall-clock samples.

After generalizing effect invalidation and the compiler walks, bootstrap generation took 33.397 seconds and clean stage1 took 145.963 seconds with the same CPU affinity. Each timing is one sample.

With indexed reads, writes and length queries registered through SSXI, clean stage1 took 148.099 seconds on the same six cores. Bootstrap generation with the resulting compiler took 33.610 seconds. Each timing is one sample, with stage0 rebuilt before timing stage1.

With inferred predicate summaries transported across modules, clean stage1 took 146.332 seconds and the resulting compiler regenerated the bootstrap in 33.639 seconds under the same conditions. Each timing is one sample.

With homogeneous vector rules and the runtime integer predicates, stage1 took 151.112 seconds on the same six cores with fresh Gerbil module and static outputs. Bootstrap generation took 33.844 seconds. The ten targeted core test modules passed, including generated-code and native runtime checks for range evidence. Each timing is one sample.

On 2026-12-04 the same dotted-access and interface-verification worktree used for the bootstrap generation measurements above completed a clean optimized stage1 in **135.903 seconds** with the regenerated stage0 compiler.

The explicit parametric procedure checkpoint took 32.391 seconds to regenerate the bootstrap and 192.333 seconds for its final stage1 build on the six pinned cores. Another session was building stdlib on the same host. These timings document validation under load. A comparison with the three-minute goal needs an uncontended run.

An uncontended run at `185577505` on 2026-12-04 used an isolated copy of the committed sources, the existing Gambit toolchain and the same six pinned cores. With stage0 built and the stage1 output tree empty, optimized stage1 took **138.695 seconds** wall time (464.706 user, 55.419 system). This was 2.792 seconds above the preceding checkpoint and 41.305 seconds under the target. Three consecutive bootstrap generations using that stage1 compiler took **31.568, 31.579 and 31.678 seconds** wall time. The median was 1.721 seconds above the preceding checkpoint. After timing, the built interpreter evaluated a `call-with-parameters` probe and the built compiler emitted Scheme for `runtime/c3.ss`.

With the exact `Values` changes on top of `6ce91d7d1`, one bootstrap generation took **32.100 seconds**. After rebuilding stage0 from that output, optimized stage1 took **142.571 seconds** (472.205 user, 54.412 system) on the same six cores, using the existing output tree. An earlier stage1 using an intermediate bootstrap took 367.737 seconds. The cause of that sample was not established.

At the structural list and runtime signature checkpoint, optimized stage1 took **183.767 seconds** with the existing output tree, a rebuilt stage0, and the same six pinned cores. Bootstrap generation took **49.647 seconds**. Two preceding stage1 runs during review took 186.420 and 186.364 seconds. Use these measurements to compare the next optimization pass.

Keep the stage1 driver and the six-core affinity for future measurements. At `8515e7a9d` the driver submits each generated Scheme file for native compilation while expansion continues and runs the largest waiting file first. Clean stage1 took **114.726 seconds** on six pinned performance cores, compared with **148.163 seconds** for the FIFO batch control. This closes the stage1 parallelization experiment. Measure cold metadata loads separately in fresh `gxc` processes.

Once the inference engine works, add type signatures to compiler procedures and use the compiler itself as an optimization benchmark. On the same engine revision, compare the emitted Scheme for a hot pass before and after annotating it. Measure the cost to compile the pass, then use each resulting compiler to compile identical input modules and time stage1 under the existing scheduler.

Defer expander optimizations to the same final performance pass. Test the inherited-binding cache from `740a114d1` and the syntax-wrap `syntax-e` cache from `e3d6a5a76` separately. The latter commit also contains unrelated changes to context allocation and import sizing. Compare against the same checkout with alternating pinned runs of macro-heavy module expansion, recording elapsed time, allocation and GC time, then time clean stage1. Check binding identity through shadowing, later ancestor definitions, and phase shifts. For structural syntax caching, check mark cancellation, sealed syntax, and repeated exposure of false, pair, vector, and box values.
