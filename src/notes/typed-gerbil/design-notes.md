# Advanced Type System Design Notes

Running log of the discussion accompanying [the vision](vision.md).
Participants: vyzo and astra.
This document distinguishes agreed requirements from proposals and open questions;
it is not yet an implementation specification.

## 2026-09-21: Scope and Implementation Direction

### Agreed scope and sequencing

- Extend the core prelude and compiler to support the type constructs outlined in
  the vision: local type inference for object access, unions, parameterized and
  higher-order types, and contract-based check elimination.
- Implement and test the prelude and compiler support before migrating the Gerbil
  source tree to the new constructs.
- Keep the initial work focused on design and feasibility. No implementation has
  started as part of this discussion.

### Initial architectural assessment

The existing contract machinery, checked/unchecked procedure entry points,
compiler type inference, nullable types, and module metadata provide a useful
foundation. The proposed system nevertheless requires a richer type language and
additional analysis, not just new surface syntax.

- Expansion-time inference must supply receiver types before dotted syntax is
  expanded. Compiler inference runs too late to serve that purpose directly.
- A proposed architecture is limited inference in the expander and deeper
  analysis in the compiler, with a consistent type language and metadata format.
  This must not introduce an expander dependency on the compiler.
- Structural procedure signatures must remain distinct from callable identity
  and the availability of a particular unchecked entry point.
- Erasure alone does not justify eliminating checks on parameterized containers.
  Mutation through aliases and interaction with untyped code must be accounted for.
- The proposed initial approach to dependent contracts is restricted refinement
  analysis, including bounds and simple loop invariants, rather than a general
  dependent type checker. Unrecognized predicates retain runtime enforcement;
  analysis must preserve observable effects.

### Proposed implementation stages

These stages are an initial outline, not an agreed final schedule.

1. Establish the type language, substitution and normalization rules, and
   cross-module metadata representation.
2. Add typed value/local bindings and limited expansion-time inference, preserving
   hygiene, evaluation order, mutation safety, and recursive binding semantics.
3. Generalize nullable types to finite unions and conservative flow refinement.
4. Add parametric and higher-order types, generic instantiation, container types,
   class/interface parameters, and recursive type constructors.
5. Add refinement-based check elimination, progressing from straight-line proofs
   to branch facts and simple loop reasoning.
6. Migrate the source tree only after the new machinery is implemented and tested.

Validation should include runtime contract failures, cross-module metadata,
interpreted and compiled behavior, mutation and aliasing, generated-code checks
for both eliminated and retained guards, and bootstrap/self-hosting compatibility.

## 2026-09-21: Checked Boundaries and Explicit Assertions

### Agreed safety requirement

vyzo's preferred model is a boundary where contracts are checked, establishing
the trust needed by statically typed code. Ordinary dynamic code using typed
Gerbil must not become unsafe or crash because of a user error at the REPL.
Contract enforcement at the boundary is therefore required, not optional.

An explicit type assertion cast must also be available, following the existing
`:-` annotation sigil. This is an intentional assertion mechanism, distinct from
the default checked boundary behavior. The precise obligations and consequences
of a false assertion remain to be specified.

### Consequences and open design questions

- A failed ordinary boundary contract must produce a controlled error rather
  than permit an invalid value to reach an unsafe primitive.
- Checking a mutable container once is not sufficient if an untyped alias can
  subsequently store incompatible values. The design must preserve the contract
  or re-establish the necessary facts before unsafe use.
- Checking that a value is a procedure does not establish its argument and result
  contracts. Higher-order boundaries need enforcement on calls, trusted evidence,
  or another mechanism sufficient to uphold the safety requirement.
- At this point the enforcement mechanism had not been selected. Options included
  wrappers/adapters, checked reads and writes, and compiler proofs that justify
  removing otherwise necessary checks.
- Identity, aliasing, mutation through untyped operations, and the semantics of
  explicit assertions need to be specified before choosing that mechanism.
- The compiler may remove a check only when its evidence remains valid under the
  chosen boundary and mutation semantics. An annotation alone is not such proof
  for ordinary checked code.

## 2026-09-21: Identity Preservation and Immutability Annotations

### Agreed direction

Use an identity-preserving approach to typed containers rather than requiring
container wrappers at every boundary.

- When the compiler knows or proves that a use or borrow does not invalidate the
  container's type invariants, it can eliminate redundant runtime checks.
- When it cannot establish that proof, it must retain runtime enforcement, for
  example through the checked `:` cast, before relying on the relevant type fact.
- This does not require rejecting every incompatible mutation through an untyped
  alias at the point of mutation. Typed uses must remain safe even when such a
  mutation has occurred.
- A successful check establishes evidence at a particular point; it does not
  freeze an otherwise mutable object for the remainder of its lifetime.

### Proposed signature extension

vyzo proposes immutability annotations in procedure signatures, for example
an argument written as `(x : (const A))`. This is proposed syntax, not an
implemented construct or a settled definition of `const`.

Such annotations could help the compiler determine when calls preserve facts
about arguments and eliminate checks across uses or borrows.

### Semantic distinctions to resolve

- Read-only access through an argument is weaker than a guarantee that the call
  preserves that object's invariants. A second argument, a captured alias, or a
  callback may still mutate the same object.
- Shallow constness protects the immediate object's slots or elements; deep
  constness also constrains reachable mutable objects. The intended scope needs
  to be explicit.
- Not mutating an object and not invalidating its type invariants are different
  guarantees. A mutation that stores another value of the declared element type
  may preserve the invariant.
- Escape/retention is separate from mutation during a call. Saving an alias can
  affect which facts remain valid later; the term borrow does not yet imply a
  lifetime or ownership system.
- An ordinary checked annotation cannot establish nonmutation of arbitrary
  dynamic procedure code merely by inspecting the argument. Any effect guarantee
  used for optimization needs verification, enforcement, or explicitly trusted
  provenance.
- Callbacks, reentrancy, continuations, and concurrent mutation must be accounted
  for when defining how long a proof remains valid.

### Proposed compiler approach

Keep value types and effect/provenance information distinct, even if the source
syntax presents them together. Initially use conservative call-effect summaries
and invalidate affected content facts at unknown calls. Preserve facts that are
independent of element mutation, such as the length of an ordinary fixed-length
vector whose identity remains known.

When content evidence is unavailable, load a value once, check that loaded value,
and use that same value. Checking a slot and then reloading it for an unchecked use
would leave a mutation window. Whole-container checks likewise do not establish
lasting invariants in the presence of uncontrolled concurrent mutation.

These compiler rules are proposals for meeting the agreed safety requirement;
the precise effect system, concurrency assumptions, and `const` semantics remain
open.

## 2026-09-21: Deep Const and Move

### Discussion direction

vyzo accepts the preceding read-only/effect distinction as reasonable and
asks how to express deep const. vyzo also proposes a `(move A)` annotation,
analogous to move facilities in C++ and Rust. Neither deep const syntax nor move
semantics is settled yet.

### Proposed deep const semantics

Use `(deep-const A)` as a candidate spelling alongside shallow `(const A)`.
Treat it as a transitive read-only capability, not a runtime freeze of the object:
references to mutable data obtained through that capability remain read-only.
Nested field and element access must not silently recover a writable capability.
Runtime identity is preserved, and cyclic object graphs must not require infinite
type expansion or repeated whole-graph traversal.

External writable aliases may still exist. Deep const therefore does not by
itself establish temporal stability or justify eliminating content checks across
arbitrary calls or concurrent mutation. Read-only capability and exclusive access
are separate properties.

Method calls require compatible effects. Constness of a stored procedure value
does not imply that invoking it is pure or cannot mutate captured state. The
treatment of abstract interfaces, promises, hidden state, and derived references
needs explicit rules rather than assuming structural field traversal covers them.

### Proposed move semantics

For a garbage-collected language, a useful initial interpretation of `(move A)`
is transfer of a caller's capability without copying the object. The caller's
moved binding or tracked capability becomes unavailable for subsequent use; the
callee receives an `A` with its existing permissions. Moving must not remove a
const restriction.

Moving one binding does not establish that other aliases do not exist. C++-style
move operations and Rust-style ownership transfer have different guarantees;
the design must not conflate them. If move is to establish exclusive access for
optimization, it needs an additional ownership/uniqueness argument.

### Open questions and proposed first scope

- Decide whether move only consumes a binding/capability, or requires and
  transfers exclusive ownership. These are different features.
- Initially consider moves of local bindings, with definite-use tracking through
  branches and joins. Moving fields, elements, captured bindings, or globals
  requires additional rules; it should not be implicitly supported.
- Specify caller-visible consumption, argument evaluation order, repeated aliases
  within a call, exceptional exits, closure capture, and continuation re-entry.
- Runtime predicates cannot generally prove the absence of aliases to ordinary
  Gerbil objects. A dynamic call cannot establish unique ownership merely by
  passing an object to a move-annotated parameter.
- Preserve ordinary checked fallback behavior when ownership is not established,
  or require an explicit ownership-establishing mechanism if exclusivity is part
  of the public contract. Do not silently assume uniqueness at dynamic boundaries.
- Keep read-only access, consumption, non-escape/borrowing, and uniqueness as
  distinct compiler properties, even if some source constructs combine them.

The proposed incremental approach is deep read-only capabilities and conservative
effect analysis first, then a precisely scoped move facility. General ownership
and borrowing across dynamic boundaries remain a separate design commitment.

## 2026-09-21: Compiler-First Development and Working Nomenclature

### Agreed sequencing clarification

Bootstrap the new compiler capabilities before introducing the corresponding
syntactic features. The earlier implementation outline is provisional and should
not be read as requiring surface binding/type syntax before compiler support.
Establish representations, analysis, metadata, and tests first; expose the
capabilities through the prelude afterwards. Source-tree migration remains last.

vyzo accepts the preceding direction as reasonable and requests working names
for the eventual syntactic constraints, including a better name than deep const.

### Proposed vocabulary, pending agreement

| Name | Meaning | Does not imply |
| --- | --- | --- |
| `const` | Shallow read-only capability | Read-only reachable objects or absence of writable aliases |
| `readonly` | Transitive read-only capability, replacing the candidate `deep-const` spelling | Object freezing or stability under external mutation |
| `move` | Consuming transfer of a capability | Unique ownership or increased write permissions |
| `borrow` | Temporary, non-escaping use of a capability for the call | Read-only access or exclusivity |
| `unique` | Exclusive ownership capability, with any derived borrows tracked | Immutability or automatic transfer |

`readonly` is preferred over `immutable` or `frozen` because the proposed guarantee
restricts access through a capability, not mutation through all possible aliases.
The distinction between shallow `const` and transitive `readonly` must be explicit
in the language documentation; these names are not synonyms.

`borrow` is proposed as the source-level name for the non-escape constraint.
It forbids retaining or returning the borrowed capability, or a derived alias,
beyond the call. Returning borrowed views would require a later lifetime model.
It is not shorthand for a Rust-style exclusive borrow.

These names describe independent dimensions, not five interchangeable runtime
type constructors. Read-only constraints describe access; move and borrow
describe use/transfer; uniqueness describes ownership. Their composition and
legal syntactic positions remain to be specified. In particular, moving a
read-only capability must preserve its restriction, and moving a unique capability
can transfer ownership only when uniqueness has actually been established.

### Effect-summary terminology

Use `preserves` as a provisional name for an effect relation stating that a call
preserves a specified type invariant of an argument. This permits compatible
mutation and is distinct from exact value preservation or nonmutation. Its scope,
including indirect effects through aliases and callbacks, must be explicit.

Do not yet commit to a public `preserves` annotation or classify it as a unary
type qualifier. Likewise, global purity is a procedure effect, not a consequence
of `const` or `readonly` arguments. The initial vocabulary should not imply that
these guarantees can be established by ordinary runtime type predicates.

## 2026-09-21: Control Flow, Abortive Guards, and SSA

### Direction and motivation

vyzo accepts the working nomenclature and emphasizes that compiler changes
are unrestricted in scope, provided bootstrapping is handled carefully. An SSA
internal transform is a candidate. Improving block control-flow analysis is a
priority: when one side of a condition aborts, subsequent expressions should
inherit the consequences of the surviving condition.

### Current implementation findings

- The optimizer operates on expanded core syntax, not a general SSA/CFG IR.
  Match-specific block machinery in `compiler/optimize-ann.ss` is a precedent,
  not an existing general-purpose CFG implementation.
- `!abort` and abort-aware branch result joins already exist in
  `compiler/optimize-top.ss`. A result-type join does not currently propagate
  surviving branch facts to subsequent expressions in a sequence.
- `expression-path-types` provides limited branch-local refinement. Sequence
  processing does not thread a normal-completion fact environment.
- Mutation tracking is currently binding-wide; branch refinement excludes
  bindings recorded as mutable rather than tracking successive assigned values.
- A call named `raise` must not automatically be treated as non-returning.
  Gerbil's explicit `abort!` annotation supplies a stronger noncontinuation
  assumption; exception handling and continuation semantics must be respected.

### Proposed flow semantics

Analyze each expression with separate information for its result and its normal
completion: whether a normal successor is reachable, and which facts hold there.
Thread those facts through sequences in evaluation order.

For conditionals, analyze each arm with the corresponding condition facts. At
the normal successor, merge only reachable exits. If one arm cannot complete
normally, retain the other arm's outgoing facts. If neither can complete normally,
there is no normal successor. If both can, retain facts valid on either incoming
path, joining value types as necessary.

This is a general rule for expanded conditionals, not a special case for `unless`
or any particular error procedure. Effects within the surviving arm can invalidate
facts before they reach the successor. Nonlocal and exceptional exits must not be
confused with ordinary fallthrough, and handlers that resume normal execution
must be modeled conservatively.

Use the flow information during inference and return validation as well as check
elimination; adding it only to the last optimization pass would be insufficient.

### SSA proposal and bootstrap strategy

An intraprocedural CFG with SSA values, using block parameters or phi nodes at
joins, would support assignment-sensitive inference, dominance, loop analysis,
and refinement-based optimization. It need not replace the expander core syntax
or the existing backend representation.

SSA versions of lexical values do not solve mutable heap aliasing. Captured
mutable bindings, container contents, unknown calls, callbacks, and continuation
effects still require memory/effect modeling and conservative invalidation.

A proposed incremental path is:

1. Specify and test normal-completion flow semantics, initially for stable bindings.
2. Implement an internal IR and lowering/raising transformations using constructs
   understood by the current bootstrap compiler, initially without optimizations.
3. Validate semantic preservation, including evaluation order, multiple values,
   tail calls, exceptions, closures, and continuations.
4. Port flow analysis and add SSA-sensitive precision and optimizations in stages.
5. Enable new source syntax only after its compiler support can be built and tested;
   migrate compiler implementation sources and the wider tree afterwards.

The first step can use the structured AST and need not wait for SSA. Whether to
implement it there first or directly in a new IR remains an implementation choice.
SSA is under consideration, not yet an agreed requirement. Bootstrap validation
should include rebuilding with the newly built compiler and running the same
semantic tests, rather than relying only on a successful first-stage build.

## 2026-09-21: Rolling Bootstrap Policy

### Agreed policy

The first bootstrap uses the existing branch compiler at the start of this work.
There is no requirement to keep subsequent phases bootstrap-compatible with that
compiler or with a compiler external to this branch.

As each phase stabilizes, generate a new bootstrap that supports the next phase.
Repeat this process throughout development. References above to the "current
bootstrap compiler" therefore mean the accepted bootstrap for the phase being
implemented, not a permanently fixed starting compiler.

This allows later compiler implementation code to use capabilities delivered by
earlier stable phases. It does not change the requirement to implement and test
support before depending on it, or the decision to defer broad source-tree
migration until the prelude and compiler facilities are ready.

### Proposed promotion discipline

- Build a candidate compiler using the preceding accepted bootstrap.
- Validate the phase's behavior and self-hosting rebuild before promoting a new
  bootstrap, including relevant semantic and regression tests.
- Generate and validate the new bootstrap artifacts through the repository's
  bootstrap workflow; merely retaining a locally built executable is not a
  substitute for a reproducible bootstrap.
- Record the producing source revision, bootstrap provenance, and validation
  results so failures can be traced to a specific transition.
- Only then let the next phase depend on the newly available capabilities.

Exact promotion commands and test gates remain to be specified when implementation
begins. No bootstrap has been generated as part of this design discussion.

## 2026-09-21: Inferred Invariants and Interprocedural Summaries

### Requested capability

Given partial user type information, such as an argument declared `(a : A)`,
infer additional invariants from the implementation. In particular, infer whether
the procedure uses the argument read-only and record verified facts in its `.ssxi`
meta module for use by importing compilation units and subsequent phases.

Extend inference to unexported and local procedures, aiming to minimize required
annotations. vyzo identifies higher-order procedure types for arguments as
the likely place where explicit invariant declarations may still be needed.

### Proposed semantic model

Separate declared contracts, inferred value types, and inferred effect summaries.
An inferred read-only summary describes implementation behavior; it should not
silently change the public argument contract or impose a new requirement that
callers supply an immutable or unique value.

Summaries should distinguish shallow writes, writes through reachable objects,
escape/retention, returned aliases, and preservation of particular type invariants.
They must account for relevant aliases and called procedures, not merely scan for
direct mutations syntactically mentioning the parameter. Nonmutation and
non-escape remain independent properties.

Infer summaries for known procedures interprocedurally. Recursive groups require
a conservative fixed-point analysis; unknown calls must not initially be assumed
read-only. Local and unexported procedures permit additional analysis using known
call sites, provided escaping uses are included. Caller-specific facts must not
be exported as unconditional guarantees about all calls to a procedure.

Only unconditional summaries, or summaries with explicit represented conditions,
may be persisted as generally usable `.ssxi` facts. Their validity depends on the
implementation and its dependencies; metadata must not outlive the code or effect
assumptions from which it was derived. Unknown, old, or unavailable summary data
must conservatively mean unknown effects, not absence of effects.

### Higher-order arguments

A known callback can contribute its inferred summary. An unknown callback can
instead be constrained by a declared procedure type, or a caller's summary can
express a conditional relationship to the callback's effects. The latter is a
possible later extension, not a requirement to implement full effect polymorphism
at the outset.

Without either information source, compile conservatively and retain checks.
Explicit callback invariants may be required to verify a particular promised
effect contract or obtain an optimization; they need not be mandatory for all
otherwise valid dynamic higher-order programs.

An ordinary runtime procedure/type check cannot certify arbitrary callback
nonmutation or non-escape. A higher-order effect declaration must be backed by
verified provenance, an adequate enforcement mechanism, or an explicit trusted
assertion before it can justify unsafe operations. Dynamic callbacks with unknown
effects must not silently acquire verified guarantees from the declaration alone.

### Suggested development order

Start with conservative summaries for direct known calls, per-argument mutation
and escape information, and recursive-group analysis. Serialize these summaries
in `.ssxi` and test their use across modules. Then improve reachable-object and
alias precision, and eventually support callback-dependent summaries as useful.

The objective is explicit contracts at intentional API boundaries and inferred
implementation facts elsewhere, rather than requiring users to annotate every
local binding and helper procedure.

## 2026-09-21: Interface Contracts and Outward Requirement Inference

### Requested direction

Preserve the interface model in which method implementations declared through
`implement`/`defmethod` with `interface:` receive implicit argument contract
assertions, while checked call sites establish the contracts. Interface method
declarations can carry a heavier annotation burden than ordinary procedures.

The compiler should discharge individual call-site obligations when possible and
retain only unresolved checks. It should also propagate requirements outward
through enclosing blocks and procedures where justified, recording inferred
contracts and invariants in `.ssxi`.

### Existing machinery and gaps

- `implement` in `std/interface.ss` expands to interface-annotated method
  definitions and prototype creation. Recognized lambda implementations receive
  rewritten interface argument assumptions in `core/contract.ss`.
- Checked interface entries establish argument contracts; `::-` assumptions in
  implementations retain checked operations through the assumed values.
- Return enforcement differs between ordinary and nullable returns; it is not
  uniformly a dynamic check on every dispatch path.
- Macro-expanded checks already allow some individual predicate/cast elimination.
  Selection of a whole unchecked entry is a separate, stronger optimization.
- Macro-time interface metadata retains richer contracts than the compiler's
  interface descriptor. Full method contracts and effect obligations need an
  explicit compiler representation.
- Runtime prototype construction establishes method availability, not general
  argument/result/effect conformance. Arbitrary procedure expressions and fallback
  method lookup paths must not implicitly acquire verified effect guarantees.

### Proposed contract model

Represent method preconditions, postconditions, effects, and provenance separately.
At a call, substitute actual arguments for formal contract binders and discharge
requirements against current flow facts. Emit residual checks/adapters in their
required evaluation order. Use only established postconditions and effect
guarantees to update facts after the call.

At an implementation, verify the body under the interface's argument assumptions.
Its results and effects must satisfy the interface guarantees. A body requirement
not implied by the interface contract must remain locally checked or produce a
conformance diagnostic according to the declared guarantee; it must not silently
strengthen the interface's caller obligations.

Distinguish implementation entry assumptions from guarantees proved about its
behavior. Proving a body correct under its declared precondition is legitimate;
using an assumed effect guarantee as evidence that the implementation satisfies
that same guarantee is circular.

Track effects of argument checks, defaults, adapters, method bodies, and return
checks separately enough that a read-only body does not imply a read-only checked
call when contract predicates themselves have effects.

### Outward propagation versus check motion

Infer requirements backwards from uses and propagate established facts forwards
through control flow. Conditional uses produce conditional requirements: a check
needed only on one branch must not become an unconditional public requirement.

Recording a sufficient precondition for an unchecked entry is distinct from moving
a runtime check to procedure entry or narrowing the public contract. A checked
entry can preserve existing control flow while callers that prove a sufficient
precondition use an optimized entry or discharge checks after inlining.

Moving checks requires separate justification concerning evaluation order,
preceding side effects, exception timing/handlers, and mutation that may invalidate
an early check. A sufficient precondition is not necessarily the weakest or full
semantic contract of the procedure. Inference should be conservative and bounded,
not promise complete contracts for arbitrary programs.

### Metadata and dispatch trust

Persist interface method contracts, implementation conformance evidence, inferred
effects/results, conditional requirements where supported, and entry-point
relationships through suitable `.ssxi` metadata. The exact encoding is open.

Unknown dynamic implementations need conservative dispatch/enforcement; nominal
interface membership alone cannot certify nonmutation or non-escape. Effect-based
optimization requires verified or explicitly trusted implementation provenance.
Method rebinding, cached prototypes, and existing interface shells must preserve
the validity of those guarantees or trigger appropriate invalidation/guards.

### Proposed initial scope

Begin with explicit interface contracts, verified implementation summaries, and
per-obligation elimination. Add outward inference for straightforward unconditional
uses, then path-conditional requirements. Keep the checked dynamic path safe and
avoid requiring exact weakest-precondition inference as a prerequisite for useful
optimization.

## 2026-09-21: Strict Interface Binding and Safe Interpretation

### Requested requirements

Reject a method binding implementing an interface contract when the compiler
cannot prove that the implementation satisfies the interface requirements.
This strengthens interface binding beyond checking method availability and
connects static interface guarantees with dynamic installation of implementations.

Default interpretation must remain safe. Explore an interpreter that infers types
and effects of local definitions and rejects operations it can establish are
invalid, while retaining runtime checks for valid dynamic operations whose safety
cannot be decided statically.

Preserve an explicitly selected entirely unsafe interpretation facility for
systems programmers debugging or inspecting the system. Crashes caused by that
opt-in facility are outside the safety model. Its concrete interface and scope
have not been chosen.

### Proposed conformance rule

Under the interface preconditions, prove the implementation's promised result
properties and effect constraints before accepting the binding. Failure to prove
conformance is a binding error, not permission to publish unverified guarantees.

Retained runtime guards or adapters may be part of the implementation being
verified where the contract permits them. They cannot substitute for proof of
properties that those guards do not enforce, such as non-escape or nonmutation.
Whether the language accepts a guarded implementation for a particular promise
depends on that promise's specified semantics, including permitted exceptional
behavior; it is not a silent weakening of strict binding.

For dynamic installation, require verified evidence tied to the actual procedure
and interface contract, or analyze an available implementation before installation.
Unknown implementations without adequate evidence cannot enter the verified
binding path. Structural fallback resolution must not bypass this requirement.

Rebinding must satisfy the same interface contract. Existing shells may retain
older verified implementations while new bindings select newer verified ones;
optimizations that depend on a specific implementation rather than the interface
guarantee still require appropriate invalidation or identity guards.

### Interpretation proposal

Share the compiler's contract and effect analysis with the interpreter where
practical. Analyze definitions or recursive definition groups incrementally;
cache results with dependencies and invalidate them on relevant redefinitions.
Do not require whole-program inference on each REPL expression.

Keep the distinction between strict interface admission and ordinary dynamic
execution: unresolved interface guarantees cause binding rejection, whereas
unknown value types in ordinary expressions generally call for checked execution,
not blanket rejection. Known-invalid operations may be diagnosed statically.

Evaluation must retain the guards/adapters on which analysis relies. Returning
to unchecked execution after merely running an analyzer would not establish the
safe interpreter requirement. Raw unsafe primitives and assertion facilities also
need an explicit policy so they cannot silently bypass default safety.

### Unsafe interpretation boundary

Unsafe interpretation is a deliberate escape from the safety model, not verified
evidence. It must not accidentally mark a procedure or method as proven conforming
for consumption by safe code. Deliberately corrupting trusted state in unsafe mode
can invalidate process-wide guarantees; switching back to safe interpretation
cannot be assumed to repair such state.

The relationship between unsafe interpretation, `:-` assertions, trusted method
installation, and persisted metadata remains to be specified explicitly.

### Performance questions

Measure definition-analysis latency, recursive-group fixed points, dependency
invalidation, cache reuse, and runtime guard overhead separately. A tiered design
could perform bounded mandatory safety/conformance analysis first and defer
optional precision/optimization work. No performance claims or implementation
choice have been established by this discussion.

## 2026-09-21: Runtime Interface Specialization

### Required capability

Preserve compiler-generated method specializers and runtime interface
specialization, including devirtualization of self method calls and slot access.
Audit correctness as part of the new contract/effect machinery and consider
augmenting specialization with the new analysis. This is an existing optimization
to retain, not a feature to replace with purely static dispatch.

### Current mechanism observed

- `compiler/optimize-spec.ss` generates a specializer for eligible method
  definitions and attaches it through `bind-specializer!`. The runtime registry
  associates the original procedure identity with its specializer.
- Specializers receive a concrete class and a shared method table. Self method
  calls use delayed lookup into that table, supporting recursive dependencies.
  Slot offsets are resolved at specialization time; eligible accesses become
  unchecked structure operations.
- `runtime/mop.ss` caches specialized method tables per concrete class.
  `runtime/interface.ss` constructs prototypes from resolved methods and copies
  their procedure fields into interface shells.
- Existing shells retain captured implementations after rebinding. Specialized
  closures retain their captured method tables, including for delayed lookups.
  This is observed snapshot behavior, not an established defect.
- Cache invalidation differs by operation: method binding clears specialization
  caches, interface prototypes are cleared on explicit rebinding, and replacing
  a specializer registry entry does not itself flush those caches. These paths
  need to be included in the audit rather than presumed interchangeable.

### Proposed verification model

Verify the specializer as a transformation under explicit assumptions about the
receiver class/layout and contracts of resolved self methods. At specialization,
validate that the concrete dependencies satisfy those assumptions before
publishing a callable as verified. This need not mean rerunning compiler analysis
at every runtime specialization; validated summaries can discharge the obligations.

The specialized procedure must preserve the original interface contract. Stronger
facts derived from concrete callees belong to that specialization and its captured
dependencies, not automatically to the original generic method.

Concrete self calls may select subclass overrides. A base implementation's effect
summary is not sufficient if its self-call assumptions are violated by an override.
Recursive specialized groups require mutually consistent contracts, not circular
assumptions of unverified effects.

Prefer evidence tied to the actual captured dispatch snapshot if retaining current
snapshot semantics. Optimizations relying on live dispatch instead require
invalidation or guards. Strict admission applies to the specialized implementation
and its dependencies as well as the original method binding. The exact evidence
representation and publication protocol remain open.

### Audit targets, not established bugs

- Receiver identity across assignment, aliasing, nested closures, and annotations.
- Legality of each removed receiver/layout/value check; a known slot offset alone
  does not prove a stored value satisfies its declared type.
- Method resolution, inheritance, overrides, fallback names, and recursive calls.
- Rebinding and specializer replacement, prototype caches including negative
  entries, existing shells, and delayed lookups into old tables.
- Effects and error timing of specialization itself, including eager slot lookup,
  custom metaclass specializers, and prototype creation during satisfaction tests.
- Concurrent construction, verification, rebinding, and cache publication so that
  evidence cannot describe a different dispatch generation from the procedures.
- Boundary behavior for dynamically supplied or explicitly unsafe specializers.

Test observable behavior against nonspecialized execution where semantics require
equivalence, and separately test the intended snapshot behavior. Include generated
code checks for retained versus eliminated guards and adversarial contract tests.
No correctness defect has been demonstrated by this source inspection, and no
specialization tests have been run during this discussion.

### Possible augmentation

SSA receiver identity can extend specialization beyond syntactically direct self
references. Concrete callee summaries can support additional check elimination
and more precise effects. Such improvements must follow the audit and attach their
stronger guarantees to the relevant specialization, with bounded code growth and
runtime specialization costs measured rather than assumed negligible.

## 2026-09-21: Polarized Constraints and Algebraic Subtyping

### Reference and terminology

vyzo asks about Dolan's 2017 work, recalled as "bidirectional type inference,"
and positive/negative constraints. The likely reference is Stephen Dolan and Alan
Mycroft, *Polymorphism, subtyping, and type inference in MLsub*, POPL 2017,
<https://doi.org/10.1145/3009837.3009882>, with related material in Dolan's
*Algebraic Subtyping* thesis. Bibliographic metadata and the paper abstract were
checked; the exact intended reference still needs confirmation. This discussion
is an architectural assessment, not a completed review of the paper's algorithm.

Distinguish ordinary bidirectional typing (synthesizing a type versus checking
against an expected type) from polarized/algebraic subtype inference. Also,
negative polarity does not mean logical negation or facts from a false branch.

### Relevance to the proposed compiler

Polarized constraints distinguish produced values from requirements imposed by
their uses. A value flowing to a use creates a subtype obligation. Multiple
possible producers naturally introduce joins/unions; multiple simultaneous use
requirements introduce meets/intersections. Function arguments reverse variance,
while results preserve it.

This is relevant to partial annotations, generic and higher-order inference,
outward propagation of interface-call requirements, recursive summaries, and
compact exported types. Internal intersections may be useful without immediately
adding public intersection syntax. Nominal multiple inheritance means intersections
of unrelated classes must not automatically be treated as empty.

### Limits and integration requirements

- The source language's dynamic boundary behavior is additional machinery, not
  supplied by MLsub. An unresolved proof obligation may require a checked boundary;
  it must not be satisfied by pretending unknown values have any desired subtype.
- CFG/SSA path facts remain necessary. Polarity does not by itself make a
  branch-local requirement conditional or establish facts after abortive guards.
- Mutable storage requires sound read/write variance, alias/effect analysis, and
  safe generalization of polymorphic bindings. SSA identities alone do not solve
  these issues, nor does a read-only view remove external writable aliases.
- Range constraints, heap effects, borrowing, move, uniqueness, and dynamic method
  specialization need their own semantics and evidence. They are not solved by
  adopting a value-type constraint solver.
- The paper's principal-type and inference results cannot be assumed to extend
  automatically to Gerbil's nominal types, contracts, effects, and dynamic features.

### Proposed investigation

Evaluate a polarized subtype-constraint solver as a candidate foundation for the
value-type inference layer, composed with flow/refinement and effect analyses.
Retain proof provenance and residual-check obligations for checked dynamic use and
strict interface admission.

Before committing, study the algorithm and prototype constraints covering unions,
higher-order variance, generic instantiation, recursive procedures, nominal class
overlap, and mutable containers. Assess simplification, diagnostic quality,
termination/precision controls, and `.ssxi` size. No solver choice is settled yet.

## 2026-09-21: Trusted Assertions and Further MLsub Research

### Confirmed reference and assertion requirement

vyzo confirms the intended paper is Dolan and Mycroft's POPL 2017 MLsub paper.
vyzo also requires retaining `:-` as an arbitrary programmer-supplied type
assertion: "trust me." For a well-formed supported type assertion, accept the
programmer's claim rather than requiring a proof or inserting a checked cast.

This resolves the earlier question about whether default interpretation should
reject or dynamically check an unproved `:-`: the assertion is itself an explicit
trust escape. Safe-by-default execution is conditional on the correctness of
explicit trusted assertions. A false assertion can authorize unsafe operations
and cause crashes; that is outside the ordinary checked safety guarantee.

### Proposed treatment in analysis and metadata

- Distinguish statically proved facts, facts established by runtime checks, and
  programmer-asserted assumptions. All can support downstream reasoning, but their
  provenance differs.
- An assertion introduces a local assumed type for the asserted value/view. Do not
  solve it by adding a global subtype relation between incompatible source and
  target types or rejecting it because that relation cannot be proved.
- Accepting the assertion still requires valid syntax, resolved type constructors,
  and well-formed binders. It need not make every later operation type-correct.
- Arbitrary assertions range over supported type/invariant forms, including
  behavioral guarantees expressible in a procedure type. They do not grant the
  solver complete reasoning about arbitrary mathematical propositions.
- Record relevant trust dependencies in summaries rather than relabeling asserted
  effect guarantees as independently verified implementation facts.
- Strict interface admission remains the default: establish conformance using
  available evidence. An explicit assertion can supply a trusted premise; any
  resulting guarantee is conditional on that assertion, not an inferred proof of
  the asserted implementation behavior.
- Assertions about mutable contents have the scope specified by their type and
  program point. They must not silently establish timeless facts about every alias.
  Ordinary effect invalidation still applies unless a stronger invariant is itself
  explicitly asserted.

The exact encoding of provenance and whether tooling warns about trust-dependent
guarantees remain open. Explicit trusted assertions must not be confused with
unknown effects, which still require conservative treatment.

### Follow-up source review

The MLsub paper and the Simple-sub preprint were retrieved, converted from PDF,
and inspected during follow-up research. Useful references:

- Dolan and Mycroft, *Polymorphism, subtyping, and type inference in MLsub*, 2017:
  <https://doi.org/10.1145/3009837.3009882>.
- Parreaux, *The Simple Essence of Algebraic Subtyping: Principal Type Inference
  with Subtyping Made Easy*, 2020: <https://doi.org/10.1145/3409006>.
- Accessible Simple-sub overview:
  <https://lptk.github.io/programming/2020/03/26/demystifying-mlsub.html>.
- Dolan, *Algebraic Subtyping*, particularly the mutable-collection discussion:
  <https://www.cs.tufts.edu/~nr/cs257/archive/stephen-dolan/thesis.pdf>.

### Findings relevant to implementation

MLsub's polarized inference representation admits unions in positive positions
and intersections in negative positions. Function domains reverse polarity.
Biunification preserves directional bounds rather than identifying both sides as
ordinary unification would. Its simplification uses connections to finite automata;
the inference result does not promise globally minimal printed signatures.

Simple-sub offers a more direct implementation model: type variables carry lower
and upper bounds, new bounds are propagated against existing opposite bounds,
and compared pairs are cached. Coalescing reconstructs positive unions and
negative intersections, tracking polarity when handling recursive cycles.
Generalization/instantiation also require level and scope management. Recursive
definitions are not thereby granted unrestricted polymorphic recursion.

Important adaptation limits:

- The MLsub paper's proved core is pure. Split contravariant write and covariant
  read parameters are a useful mutable-container idea, not a complete solution to
  aliased mutation or polymorphic generalization of shared mutable state.
- Simple-sub explicitly discusses how MLsub type equalities can erase correlations
  between record fields in unions, or overload distinctions in function
  intersections. Gerbil's flow refinement must preserve any such distinctions it
  intends to use; do not import simplification laws without checking their meaning.
- Annotation subsumption is distinct from inference and is not supplied in full by
  the Simple-sub presentation. Strict interface conformance needs its own explicit
  checking design in addition to an inference solver.
- Neither system supplies Gerbil's dynamic boundary semantics or trusted `:-`
  assertions. Top is not an unchecked conversion to an arbitrary specific type.
- Principal inference and complexity results apply to the specified calculi and
  algorithms, not automatically to the proposed Gerbil extension.

The current recommendation is to investigate a Simple-sub-style bounds graph,
while defining Gerbil's type algebra and preserving flow-sensitive relationships
before choosing normalization rules. This remains research, not a solver decision.

## 2026-09-21: A Gerbil-Specific Type Algebra

### Agreed design decision

Gerbil is substantially richer than the ML subsets studied in MLsub and
Simple-sub. Adopt techniques that fit, but define Gerbil's own type algebra and
reasoning rules. Do not adopt either calculus wholesale or assume its theorems
automatically cover the resulting language.

In particular, choose equivalence, subtyping, variance, joins/meets, recursive
types, and normalization rules according to the distinctions Gerbil must preserve:
nominal class/interface relationships, flow-sensitive union correlations,
multiple-value results, mutation and aliasing, higher-order contracts, and explicit
trusted assertions. Coordinate the value-type algebra with effects and refinements
without assuming all these properties belong in one solver.

Polarized constraints, bounds graphs, cycle handling, and summary simplification
remain candidate implementation techniques. Their use must respect the chosen
Gerbil semantics; convenience of an existing algorithm is not a reason to erase
information required for correctness or intended inference precision.

## 2026-09-21: Continuation Effects and Raw Primitive Trust

### Discussion scope

vyzo proposes modeling escaping continuations at the type/effect level,
starting from explicit descriptions of Gambit capture and continuation-activation
primitives. This is important for reasoning about `unwind-protect` versus
`unwind-protect!`, beyond existing abort assertions.

vyzo also asks whether raw `##` operations should be an implicit programmer
trust escape or require an unsafe declaration/provenance. No policy choice has yet
been agreed.

### Observed control semantics

- `runtime/control.ss` implements ordinary unwind protection with `dynamic-wind`,
  including an entry guard intended to reject re-entry. The fast `!` form uses
  normal-return cleanup and an exception handler, without a dynamic-wind frame.
- A continuation escape can bypass fast cleanup. Additionally, fast cleanup runs
  before forwarding an exception, even when the outer handler returns and execution
  resumes. Its cleanup order can differ from nested dynamic finalizers. Existing
  `gerbil/test/control-test.ss` tests explicitly cover these distinctions.
- Thus absence of continuation capture or even direct continuation escape is not
  by itself a proof that the two protection forms are interchangeable.
- `continuation-capture` reifies the current continuation and calls its receiver;
  capture alone does not imply transfer or nonreturn. `call/cc` supplies a procedure
  whose later invocation activates the captured continuation.
- Public continuation graft/return operations perform dynamic-wind transitions;
  low-level no-winding variants have different obligations. Before/after hooks
  can themselves raise or transfer control.
- Ordinary `raise` can return through a continuable handler. Gerbil also captures
  continuations for exception stack traces; retention for inspection is not itself
  activation. `with-catch` uses a captured continuation for abortive handling.
- `abort!` is a compiler-facing nonreturn assertion, not a runtime operation that
  makes arbitrary code noncontinuable.

### Proposed control-effect distinctions

| Property | Meaning |
| --- | --- |
| Normal-return behavior | Whether there is an ordinary successor to the call |
| Capture | Reification of the current continuation/dynamic context |
| Retention | A continuation remains reachable beyond its immediate use |
| Activation | Invocation/installation of a captured continuation |
| Extent crossing | Transfer out of or back into a particular protected region |
| Exception signaling | Invocation of exception handling, potentially continuable |

These are distinct from object non-escape and are not mutually exclusive. Treat
normal nonreturn as a reachability property; mere possibility of transfer does not
make a call abortive. Activation effects belong in higher-order procedure types
as latent effects when a continuation is represented by a procedure.

Primitive summaries must combine intrinsic effects with callback/handler effects.
Unknown callbacks and unclassified primitives remain conservative. Boundary-relative
precision can come later; initially retain broad possible-activation/capture facts.
Captured continuations also affect move/borrow lifetimes and resource validity.

Use analysis to diagnose hazardous fast-unwind contexts first. Do not automatically
replace ordinary unwind protection with the fast form without separately proving
exception, cleanup-order, and re-entry behavior compatible.

### Existing metadata audit

`builtin.ssxi.ss` already declares continuation-capture and abort effects for some
primitives. Source inspection of `compiler/ssxi.ss` found paths where explicit
unchecked declarations discard supplied effects and generated unchecked signatures
omit effects. Validate and address these paths before relying on end-to-end effect
propagation. This observation has not yet been checked by expansion or tests.

### Raw primitive findings and proposed policy

The current expander admits raw external identifiers without an import serving as
a safety gate. Backend code generation has special handling for direct `##` calls,
including unsafe regions and exceptions for checked structure primitives. This
is not a complete language-level authorization model.

`##` spelling alone does not classify safety: some primitives are total predicates,
others have unchecked operand/layout/bounds requirements, and some affect control
or runtime state. Names can also be hidden by aliases or introduced by macros.

The proposed policy is to classify resolved primitive operations and distinguish:

- Proven safe use: discharge all primitive-specific obligations and permit lowering.
- Checked use: retain a suitable checked operation or adapter where semantics allow.
- Explicit trusted use: an unsafe context permits obligations to be assumed.

Reject an unproved unsafe use outside such a context if no appropriate checked
path exists. An unsafe context grants trust permission, not evidence of purity,
noncapture, or absence of mutation; absent stronger explicit assertions, unknown
effects must remain unknown.

Keep compiler-generated unchecked operations justified by proof/transformation
provenance separate from user-requested unchecked execution. Macro expansion,
renaming, procedure aliases, higher-order uses, and re-exporting must preserve
relevant operation/provenance information. Importing a module should not implicitly
grant ambient unsafe authority to all client code.

Whether existing `(declare (not safe))` becomes the explicit source-level trust
boundary, or remains backend policy alongside another construct, is open. A
scoped unsafe facility and a module-level systems-code declaration are candidates;
blanket trust based only on `##` naming is not the recommended default.

## 2026-09-21: Explicit Unsafe Annotation for Raw Primitives

### Agreed policy

Permit known harmless `##` primitives without an unsafe annotation. Dangerous
primitives and unknown/unclassified primitives require an explicit programmer
unsafe annotation, with simple syntax to be designed.

This is an allowlist policy: missing metadata must not mean harmless. It refines
the preceding proposal by requiring explicit permission for programmer-written
dangerous raw primitive use, rather than treating inferred operand safety alone
as sufficient source-level authorization. Ordinary checked operations can still
be lowered to unchecked primitives when the compiler proves that transformation
safe; such generated operations have separate compiler provenance.

### Implementation implications

- Classify resolved primitives, not just textual names. Aliases, higher-order
  references, and macro-generated references must not bypass the policy.
- Define harmlessness in terms of the primitive's actual semantics under the
  relevant backend settings, not merely the existence of a familiar name or a
  type signature. A classification is not a claim of purity unless separately
  established.
- Keep permission and effect knowledge separate. An unsafe annotation authorizes
  use but does not establish nonmutation, noncapture, nonreturn, or any other
  optimization fact about an unknown primitive.
- Do not silently replace explicitly requested dangerous raw operations with
  checked ones as a substitute for the required annotation. Checked source APIs
  remain the normal alternative.
- Scope, macro provenance, module-level usage, and concrete syntax remain to be
  specified. The underlying permission must be explicit even if syntax makes
  common low-level use concise.

## 2026-09-21: Proposed Effect-Summary Semantics

### Next discussion topic

Define the meaning and composition of procedure effects before choosing syntax.
The following is a proposal, not an agreed effect algebra.

### Possible effects and established guarantees

Represent possible behavior conservatively: writes, retention/publication,
continuation capture/activation, exception signaling, and other observable effects.
An inferred summary overapproximates actual behavior. Unknown is the conservative
upper bound, not an empty effect set.

Keep established guarantees distinct from possible effects. In particular, "may
transfer control" is not "cannot return normally." Likewise, absence of direct
writes through one formal does not establish preservation of an aliased object's
invariants across callbacks or writes through other formals.

An implementation conforms to an interface's effect upper bound when every effect
it may exhibit is permitted by that bound. Postconditions, nonreturn promises,
and other guarantees require their own proof obligations. Effects and obligations
may depend on argument aliasing and callback summaries; this is not necessarily
simple subset checking over a flat set of symbols.

### Relative footprints and composition

Describe effects relative to receiver/arguments and reachable objects, with a
conservative category for captured/global/unknown state. At a call, instantiate
the summary with actual arguments and their alias relationships.

Track immediate-object and reachable-object writes separately. Keep retention
separate from mutation, and returned aliases separate from publication so that
the caller can track their subsequent uses where possible.

Compose sequential effects in evaluation order, following only normal successors
for facts after a call. Join possible effects across reachable branches. Exception
handlers and continuation transfers require their own control edges or conservative
summaries; a nonreturning branch can still have observable effects before exit.

For an unknown callback, assume unknown relevant effects. Later, summaries may
express dependence on callback effects rather than collapsing every higher-order
procedure to unknown. Explicit trusted assertions can supply premises without
being confused with inferred guarantees.

### Suggested first implementation scope

Start with coarse per-argument shallow/reachable mutation, retention, unknown-state
effects, continuation capture/activation, exception signaling, and normal-return
information. Preserve enough structure for future precision without requiring
full region, ownership, lifetime, or effect-polymorphism inference immediately.

Keep allocation, identity observability, runtime failure, and divergence in mind
when defining optimizations that remove or reorder calls. A read-only or
noncapturing summary alone does not justify dead-call elimination.

The next decision is whether non-escape/borrow remains strictly call-scoped in the
first version, and how explicit interface effect contracts describe relative
footprints and callback-dependent behavior. No new syntax has been selected.

## 2026-09-21: Slot Write Policies and Construction

### Discussion direction

vyzo agrees with the preceding effect-summary direction and proposes class
definitions that restrict some or all slots to constructor-only writes, or allow
writes only through a non-const/non-readonly object reference. No slot syntax or
construction protocol has been chosen.

### Proposed distinction

Keep per-slot write policy separate from reference capabilities:

- Ordinary mutable slots permit writes through a writable capability, subject to
  slot contracts. `const` and `readonly` capabilities do not authorize those writes.
- Initialization-only slots permit writes only while the actual object is under
  authorized construction. After successful construction they cannot be rebound
  through any ordinary alias, even a writable one.

Constness is a property of access through a capability, not a global flag toggled
on the object. Initialization-only storage is a property of the object layout and
lifecycle. It can provide stronger stability facts than a read-only view alone.

An initialization-only slot containing a mutable vector fixes the slot's reference,
not the vector's elements. Read-only access to the reachable object graph and
actual transitive immutability remain separate properties. Marking all slots
initialization-only does not automatically establish deep immutability.

### Construction obligations

Constructor authorization must attach to a particular fresh object under
construction, not merely to code lexically inside a constructor. Constructors
must not gain permission to mutate initialization-only slots of arbitrary existing
instances.

Define when required slots become initialized and when the object becomes available
for ordinary use. Constructor helpers may receive a scoped initialization
capability; it must not remain usable after completion. Defaults, custom
constructors, inheritance, exceptional exits, object escape, and continuation
capture/re-entry require explicit treatment.

The simplest initial policy to investigate is preventing publication of partially
initialized objects, or conservatively rejecting construction paths whose safe
publication cannot be established. Do not assume that a constructor name or call
boundary alone proves successful initialization. Cyclic construction may require
a later explicit protocol rather than weakening the invariant silently.

### Enforcement and optimization

Safe reflective setters, generated mutators, generic slot operations, and interface
methods must obey the slot policy. Omitting a named setter is not sufficient.
Unsafe primitives remain available under the explicit unsafe policy; violating
the initialization-only guarantee through them is outside the safety model.

Carry slot policies and relevant initialization guarantees in class/compiler
metadata. Runtime specialization must preserve them when replacing generic slot
operations with direct structure operations. Inheritance must not weaken an
inherited initialization-only guarantee used by base-class code.

After verified construction, an initialization-only slot with an established value
contract can retain its value/type fact across calls that might mutate ordinary
slots. Facts about mutable objects reachable from that value still need ordinary
effect invalidation. This can improve repeated access, devirtualization, and check
elimination without asserting that the entire object graph is immutable.

Whether the source name should be `init-only`, `immutable`, or another modifier,
and how to express a class-wide default with per-slot overrides, remain open.

## 2026-09-21: Initialization-Only Slots and Default False

### Agreed requirements

Include initialization-only slots as a first-class guarantee. Continue emitting
their setters; enforce when those setters may be used rather than omitting them.
Setter invocation must satisfy the slot's construction/write policy and value
contract, including through aliases, generic calls, and specialized code.

An unwritten slot has the effective value `#f`. Constructors must properly
initialize slots whose contracts do not admit that value before construction
successfully completes. Nullable and boolean-admitting contracts can permit the
initial `#f`; the general rule is admission of `#f` by the actual slot contract,
not a syntactic test for a particular type name.

### Proposed validation model

Track slot initialization along constructor control flow, including defaults and
initialization performed by authorized helpers or base constructors. At every
successful completion, establish that each slot's current value satisfies its
contract. An unwritten slot is valid only when its contract admits `#f`.

A write does not by itself establish valid initialization: the written value
must satisfy the contract. Conversely, a slot admitting `#f` does not require an
explicit write merely to count as valid. Predicate refinements can exclude `#f`
even when the underlying nominal type or union includes it.

Keep lifecycle state distinct from the slot value. `#f` may be an intentional
initialized value, so it cannot serve as a sentinel granting construction-time
write permission. After completion, an initialization-only slot left at an allowed
`#f` is fixed just like any other initialization-only slot.

Defaults, required writes, branch joins, early returns, and exceptional paths must
be checked consistently. A constructor that exits exceptionally need not produce
a valid completed instance, but escaped partial instances and continuation re-entry
remain subject to the construction/publication safety rules.

Static proof can eliminate initialization checks. Where proof is unavailable,
the design must choose an adequate runtime validation path or a diagnostic;
it must not assume an unwritten non-false-admitting slot has its declared type.
The exact static/runtime split and construction-capability representation remain
to be specified.

## 2026-09-21: Constructor Non-Reentry Contract

### Agreed requirement

Constructors must not capture continuations for re-entry. This is a hard contract,
not merely an optimization hint: continuation capture must not permit construction
to be resumed with initialization authority after that authority has ended.

### Proposed enforcement implications

Verify this obligation transitively through constructor helpers, callbacks, and
other callees. Unknown relevant control effects cannot silently count as proof of
conformance. If the compiler cannot establish the hard contract from available
evidence, including explicit trusted premises where applicable, reject the
constructor rather than publish an unsupported guarantee.

Reject capture that exposes a resumable constructor continuation for later use,
whether returned, stored, published through an exception, or retained by a closure.
Normal completion and exceptional exit must end initialization authority; neither
continuation activation nor helper retention may restore it afterwards.

The exact treatment of locally contained control capture and inspection-only
continuations remains open. vyzo's requirement is no capture for re-entry,
not yet an explicit ban on every implementation-level capture. In particular,
ordinary exception machinery may capture stack information. Permit such capture
only if its treatment actually prevents re-entry or its safety is otherwise
established; an intention to use a resumable continuation only for inspection is
not sufficient evidence.

A conservative initial verifier may reject unclassified capture during
construction. Any runtime backstop would need to guard construction authority on
resumption and exceptional paths, not merely check slot values at normal return.
Such a backstop does not replace the hard static contract without a separately
agreed enforcement design.

As with other invariants, an explicit false trusted assertion or an unsafe bypass
can violate this guarantee outside the ordinary safety model. The requirement
does not eliminate the previously agreed programmer trust escape.

## 2026-09-21: Diagnostic Capture Is Permitted

### Agreed clarification

Capture for stack traces is harmless diagnostic behavior and essential for
debugging. Permit it during construction; the non-reentry contract must not
become a blanket prohibition on continuation capture or ordinary error reporting.

### Proposed effect distinction

Distinguish inspection-only diagnostic capture from capture that exposes a
continuation for activation. Retaining stack-trace information in an exception
does not by itself violate constructor non-reentry.

The runtime representation and safe APIs must uphold that distinction: inspection
access must not silently grant a resumable constructor continuation. Existing
exception/continuation inspection paths need auditing to determine how to preserve
debugging while enforcing this separation. Trusted runtime implementations may
provide diagnostic capture as an audited operation; its classification must not
be inferred merely from a function's name or the caller's stated intent.

Any deliberate unsafe extraction or activation remains outside the safety model.
Diagnostic capture may allocate and retain execution state, so permission under
the non-reentry contract does not mean that it is effect-free for all optimizations.

## 2026-09-21: Proposed Construction Protocol

### Next discussion topic

Specify initialization authority, use of partial instances, and successful
publication. The following protocol is a proposal, not an agreed runtime layout
or source syntax.

### Logical lifecycle

Distinguish an object under construction, a completed instance, and an abandoned
construction. While under construction, runtime class identity alone does not
establish that all declared slot contracts hold. An unwritten slot contains `#f`,
which may not satisfy its declared type.

Successful completion establishes all slot contracts and ends initialization-only
write authority. Exceptional exit ends that authority without producing a completed
instance. Any enclosing handler that resumes within an active construction must
be distinguished from an actual exit from that construction extent.

These are logical states. Whether they require object state, an initialization
token, trusted wrapper machinery, or compiler-only evidence on proven paths is an
implementation decision. Do not prematurely require a field on every object.

### Authority and helper calls

Initialization authority belongs to a particular construction, is distinct from
an ordinary writable reference, and cannot be retained or used after that
construction ends. Generated setters remain available; permission depends on the
slot policy, supplied authority, and the value contract.

An authorized helper may initialize slots. Its summary should describe required
initialized slots, newly established slot facts on normal return, and relevant
mutation/retention/control effects. Branch joins retain only initialization facts
established on all normal incoming paths.

### Partial-instance use

Do not pass an under-construction object to an ordinary API merely because its
runtime class tag matches. Ordinary compiled methods may assume all class slot
contracts already hold, so this boundary needs separate evidence or enforcement.

A conservative initial policy is to permit direct checked initialization and
verified construction helpers, but reject publication or ordinary dispatch of
partial instances without proof that the callee's requirements hold. In particular,
base constructors must not call arbitrary subclass overrides on a partial receiver
under a completed-instance assumption.

Diagnostic retention for stack traces remains permitted. Such retention does not
authorize treating an abandoned partial object as a completed typed instance or
recovering its initialization authority. Safe inspection versus ordinary typed
use must be distinguished; unsafe debugging remains an explicit escape.

### Runtime enforcement questions

Audit allocation, custom constructors, generated setters, generic/reflective
access, interface casts, and deserialization paths so that they cannot manufacture
completed-instance evidence from a class tag alone. Static proof may remove checks
on proven construction paths; otherwise an adequate runtime protocol is required.

The next design choice is how much method dispatch to permit during construction:
verified initialization helpers only initially, or ordinary methods whose precise
read/write and control requirements are established for the partial receiver.

## 2026-09-21: Requirement-Driven Construction and Internal Cycles

### Agreed requirements

Use requirement-driven admission of calls during construction: permit operations
whose required slot invariants and effects are established for the partial
receiver, rather than categorically banning method dispatch.

Explicitly support internal cyclic construction, especially creating an interface
instance of `self` and storing it in the object. This is a common Gerbil idiom that
avoids repeated interface casts and their prototype-copy allocations. Support the
same internal-reference patterns in ordinary procedures and methods when their
write policies and contracts permit them.

This refines the earlier conservative construction proposals: a cycle is not
inherently publication, and a self-reference must not be rejected merely because
an object stores a reference leading back to itself.

### Proposed escape model

Track reachability and publication rather than treating every heap store as an
external escape. A fresh interface shell retaining its under-construction receiver,
then stored in that receiver, creates an internal cycle. It does not by itself
expose the receiver through a pre-existing externally accessible root.

The shell remains associated with the receiver's construction state. Constructing
an interface view and verifying its method bindings does not establish that all
receiver slots are initialized. Calls through the shell during construction must
meet the same partial-receiver requirements as direct calls; the cast must not
erase that distinction.

An internal store can still publish if its destination is already externally
reachable. Likewise, an unknown callback, global store, or returned alias may
expose the partial receiver. Diagnose or enforce actual unsatisfied publication
requirements rather than rejecting all retention or all cycles.

### Construction and completion

Allow the interface-valued slot to be initialized with the shell without demanding
recursive proof that the entire receiver graph is already complete. Keep interface
binding conformance, receiver initialization state, and graph publication as
distinct obligations. Method preconditions govern use of the resulting view.

Once receiver construction successfully establishes its required slot contracts,
the retained interface view becomes usable under the completed receiver's
invariants without allocating a replacement shell. The implementation must make
that shared lifecycle relationship sound; no concrete token/layout mechanism has
yet been selected.

Initialization-only cached interface slots remain writable only during authorized
construction. Ordinary mutable cached-interface slots may be updated later through
writable capabilities, subject to their contracts and relevant effect analysis.

### Implementation implications

- Model the underlying receiver identity of interface shells in alias analysis.
- Separate interface wrapping/prototype resolution from method invocation, while
  retaining any effects of specialization, allocation, or custom hooks during
  wrapping. Wrapping is not automatically inert.
- Preserve partial-receiver requirements through specialized interface calls and
  through casts or aliases of the cached view.
- Handle cycles with finite graph identities and visited-node reasoning where
  needed, not recursive whole-graph initialization checks.
- Do not infer uniqueness or non-escape solely from syntactic self-storage. Internal
  aliases may coexist, and external roots still determine publication.

The self/interface-shell cycle is a required initial use case. More general mutually
constructed object graphs may use the same principles but still need an explicit
completion/publication design; their full scope is not settled by this example.

## 2026-09-21: Proposed Initialization Summaries

### Discussion direction

vyzo agrees with distinguishing internal cycles from publication and preserving
partial-receiver state through cached interface views. The next proposal is to
represent initialization requirements and guarantees in method/helper summaries.

### Requirements and normal-return guarantees

Use `requires` and `ensures` as internal working terms, not selected source syntax.
For each relevant receiver/argument, describe the slot contracts needed at entry
and the slot contracts established on every normal return. Track these alongside
mutation, publication, alias, and control effects.

An operation that consumes a slot as its declared type requires evidence that the
slot satisfies that contract, or retains an appropriate check. A successful checked
write can establish the slot contract when the receiver identity and write target
are sufficiently precise. Merely taking or storing an interface view does not
require every receiver slot to be initialized.

Compose helper summaries by substituting actual object identities. At branch joins,
retain facts established on all normal incoming paths. Exceptional and nonlocal
exits do not contribute normal-return guarantees. Mutation and uncertain aliases
can invalidate facts; do not perform strong updates without adequate target evidence.

### Ordinary methods and partial receivers

Do not derive a weak construction precondition from code already optimized under
the assumption that the entire receiver is valid. Infer requirements before
eliminating dependent checks, or preserve explicit dependency evidence through
optimization. Otherwise the compiler could lose the very reads whose requirements
it needs to report.

An existing generic method with only completed-instance guarantees remains usable
only when those guarantees hold. A construction-compatible method needs a verified
summary and an entry whose implementation is valid under its stated partial-state
requirements. Separate entries may be useful, but are not required by this proposal.

### Dynamic dispatch

For a known concrete specialization, use its verified initialization requirements,
including requirements of resolved self calls. For an unknown dispatch target,
use a declared construction contract respected by every admitted implementation,
or conservatively require a completed receiver.

Do not expose base-method-specific weak initialization requirements as a universal
interface guarantee when an override may read additional slots. If construction
requirements are part of an interface contract, strict binding must enforce them
alongside result and effect guarantees. A class-independent interface can describe
abstract readiness conditions rather than publicly naming concrete implementation
slots; that abstraction remains to be designed if needed.

### Completion and diagnostics

Successful construction must establish every required slot contract, including
valid defaults. Internal cyclic interface views do not recursively demand another
completion proof. Completion ends initialization authority, independently of the
presence of internal aliases.

Diagnostics should identify the missing slot invariant and the call/read that
requires it, including transitive requirements from helper or specialized self
calls. This makes rejection actionable without requiring users to annotate every
helper manually.

This proposal does not choose runtime lifecycle representation, public constructor
syntax, or a general typestate system. Those choices should follow the minimum
evidence needed to enforce the agreed construction and dispatch guarantees.

## 2026-09-21: Automatic Admission and Constructor Dynamic Dispatch

### Agreed requirements

Use `requires`/`ensures` in the sense of preconditions and normal-return
postconditions. Construction-callable methods do not need a separate explicit
declaration when the compiler can derive and verify the necessary requirements.
If it cannot verify a call, produce an error and require the necessary annotations
or evidence; do not silently accept an unknown construction obligation.

vyzo identifies dynamic method dispatch, particularly within a constructor's
dynamic extent, as the next policy issue to resolve.

### Proposed separation of obligations

Distinguish receiver readiness from constructor-wide control obligations. Calls on
the partial receiver must meet their slot requirements. Calls on other, completed
objects do not need that receiver-initialization proof, but still must respect the
constructor's non-reentry contract and any obligations concerning retained partial
objects or initialization authority.

These obligations compose transitively through helpers, callbacks, and dispatch;
they are not limited to syntactically direct self calls. Retaining a reference to
the unfinished receiver inside its own unpublished graph remains permitted.

### Candidate dispatch policy

For a statically known target, use its verified summary. For interface dispatch,
use guarantees enforced by strict interface binding, supplemented by any stronger
facts justified for a known specialization. Receiver readiness and relevant
control/retention guarantees must all be available; nominal interface membership
alone does not supply missing construction guarantees.

For open dynamic dispatch without a common method contract, knowledge of the
currently installed method is insufficient when the binding may change. A proposed
safe first policy is to reject calls with unresolved obligations and require a
suitable interface/procedure contract, a stable resolved target with verified
metadata, or an explicit trusted assertion supplying the missing premise.

An alternative worth considering later is runtime admission of the resolved target
against a required summary, before invocation. This validates verified metadata,
not arbitrary behavior by runtime testing. It must be an explicit, proven dispatch
mechanism, not a silent replacement of failed static verification. The exact target
checked must be the target invoked, and the constructor's current slot facts must
still justify its requirements. This mechanism is not yet agreed.

### Binding changes and evidence lifetime

Calls justified by stable interface guarantees remain valid across conforming
rebindings. Calls justified by a particular implementation need a stable procedure
snapshot, a guard, or invalidation/reverification. Retain the previously observed
interface-shell snapshot semantics unless explicitly deciding otherwise.

A captured procedure snapshot alone does not stabilize any live dynamic dispatch
performed inside that procedure. Its summary must account for those dependencies
or bind them to verified specializations/contracts.

Diagnostics should identify whether failure is due to an unknown target, missing
receiver readiness, unknown control effects, or unverified publication/retention,
and point to the boundary where additional annotations are needed. Annotations
must be checked against implementations unless explicitly trusted with `:-`.

## 2026-09-21: Inferred Contracts Constrain Overrides and Rebinding

### Agreed requirement

A method visible to the compiler with known sufficient effects and requirements
can be admitted. Bidirectionally, the guarantees relied upon by that admission
become contractual requirements on subclass overrides and subsequent rebinding.
Do not treat them merely as observations about the current implementation while
allowing future dispatch targets to violate them.

### Proposed contract attachment and propagation

Attach the inferred dispatch contract to the relevant method protocol/binding
domain, not only to the original procedure identity or globally to a method-name
symbol. Record it in compiler metadata and provide corresponding runtime binding
evidence so installation can enforce it.

Separate a particular implementation's inferred summary from the stable dispatch
guarantees exported to callers. The latter must include the guarantees upon which
accepted calls rely. Stronger incidental implementation facts may remain local to
known-target optimization instead of unnecessarily constraining every override.

Substituting implementations must accept at least the states/arguments permitted
by the dispatch contract, establish its promised results and normal-return
postconditions, and stay within its permitted effects. An override must not add
required initialized slots at a call permitted on a partial receiver, drop a
promised initialization guarantee, or introduce forbidden control/publication
effects. Check all applicable inherited/interface obligations.

Requirements induced by callers and summaries inferred from bodies must be solved
consistently across dependency groups. A mismatch requires an error or explicit
contract revision; do not silently change the contract underneath optimized callers.

### Publication and evolution

Before relying on a newly inferred dispatch contract, establish that the binding
domain enforces it for all eligible current and future targets. Audit existing
subclass overrides, bindings, specializations, and retained interface snapshots;
registering restrictions only for future rebindings is insufficient.

In separate compilation or interactive development, strengthening/revising an
established dispatch contract requires revalidation of affected implementations
and dependent optimized code, or a separately identified contract generation.
An importing compilation unit must not silently impose stronger requirements on
an already published mutable binding domain.

The mechanism for contract publication/versioning is still open. It must align
with the snapshot/invalidation policy and strict interface admission. Explicit
trusted assertions remain premises whose correctness is the programmer's
responsibility; ordinary rebinding does not implicitly supply them.

## 2026-09-21: General Bidirectional Dynamic-Dispatch Contracts

### Agreed scope

Generalize the preceding rule beyond construction: every dynamic method call
visible to compiler analysis contributes contractual requirements to the relevant
dynamic method protocol. Check admitted implementations against the established
contract at binding and rebinding time, including subclass overrides.

Constructor readiness and non-reentry are particular instances of this rule.
Ordinary callers may likewise depend on argument/result relationships, effects,
alias/retention behavior, and refinements. Those dependencies must not remain
unenforced observations about whichever implementation happens to be installed.

### Constraint generation and acceptance

Calls contribute requirements; they do not constitute evidence that those
requirements are satisfied. Combine caller obligations, explicit declarations,
and implementation summaries into a consistent contract before publishing or
relying on it. Incompatible requirements or an implementation that cannot satisfy
them require a diagnostic, an explicit contract revision with revalidation, or
the previously agreed explicit trust mechanism.

Distinguish the arguments observed at one call from restrictions on all callers.
For example, an integer argument at one site contributes an obligation to accept
that use, not permission to reject every noninteger argument at every other site.
Likewise, a caller's surrounding result check may discharge its requirement locally
rather than require the raw method result to satisfy that check unconditionally.

### Dispatch-domain and lifecycle questions

Identify the actual binding domain using available receiver/interface/method
information. Do not merge unrelated methods solely because their names match.
For computed names or unknown receivers, determine which runtime contract-bearing
dispatch mechanism or explicit annotation can represent the obligation; limited
static visibility must not silently become trusted evidence.

Persist established contracts and dependencies in metadata. New callers in another
module or at the REPL must conform to an existing contract or explicitly trigger
its controlled refinement and revalidation, not silently strengthen it underneath
existing implementations and optimized code.

The exact representation for open dispatch domains, accumulated constraints,
runtime admission evidence, and contract generations remains an implementation
design question. The general requirement for bidirectional contractual enforcement
is agreed.

## 2026-09-21: Interpreter Package and Expansion-Time Evaluation

### Direction and compatibility requirement

vyzo proposes a `gerbil/interpreter` package that implements the new interactive
semantics using compiler facilities, then delegates execution to Gambit. Preserve
dynamic evaluation performed by the expander during expansion and compilation;
the new layer must not break macro evaluation, module loading, or bootstrapping.

### Current evaluation paths

- The Gambit REPL enters Gerbil through a source-expansion hook installed by
  `runtime/init.ss`. That hook invokes expansion and `__compile-top` directly.
- Expander-requested evaluation instead uses `eval-syntax*` with
  `current-expander-compile` and `current-expander-eval` in `expander/core.ss`.
  Changing only those parameters does not replace the ordinary REPL source hook.
- Generated Scheme uses a no-expansion wrapper to avoid re-entering Gerbil
  expansion. There is also a raw-Scheme loading path.
- `begin-syntax`, transformer construction, `@eval`, and `eval-when-compile`
  execute code while expansion is still in progress. Source-module evaluation
  and positive-phase imports also invoke evaluation.
- The optimizer evaluates `.ssxi` modules and inline rules. Analysis can therefore
  recursively request evaluation of code needed by the analyzer itself.

### Proposed layering

Keep a compiler-independent execution/lowering substrate beneath the expander.
Expose reusable, scoped analysis of expanded forms from the compiler, and build
the higher-level interpreter frontend above those facilities. Install integration
hooks after the relevant components have initialized rather than making the
expander statically depend on a compiler-backed interpreter.

Avoid the cycle expander -> interpreter -> compiler -> expander. Also handle
dynamic reentrancy through metadata loading; an acyclic import graph alone does
not prevent analysis/evaluation recursion.

The interpreter should share analysis, contracts, and evidence rules with the
compiler, not invoke the entire module-compilation lifecycle for every form.
Interactive state needs explicit handling of rebinding and summary invalidation.

### Semantic preservation requirements

- Analyze expanded binding-aware forms with the correct phase and expander context;
  do not reconstruct environments from identifier spellings alone.
- Preserve nested expansion-time execution and its ordering. Do not re-execute
  residual `begin-syntax` forms whose effects have already occurred during expansion.
- Preserve generated-code no-expansion paths, module forcing/loading behavior,
  multiple values, exception behavior, hygiene, and source locations.
- Do not mark interpreted analysis as `current-expander-compiling?` merely because
  it uses compiler facilities; that flag changes `eval-when-compile` semantics.
- Type/effect evidence must be associated with the relevant phase bindings and
  binding generations. Phase-zero rebinding and phase-one transformer rebinding
  are not the same event.

### Safety and bootstrap policy

Expansion-time user code is executable Gerbil code, not an implicit unsafe escape.
Mandatory contract and unsafe-primitive rules must not disappear merely because
evaluation occurs during expansion or recursively inside analysis.

A low-level bootstrap/metadata evaluation path may be necessary, but its trusted
scope and mandatory checks need explicit definition. A generic reentrancy flag
that silently bypasses validation for arbitrary nested user evaluation would
violate safe-default semantics.

Use the rolling-bootstrap policy to introduce the shared analysis API and interpreter
integration in stages. Preserve a working evaluator throughout; add the new package
to build/link inventories when its dependencies are available.

### Required regression coverage

Cover REPL and explicit eval, nested `begin-syntax`, transformer construction,
phase-shifted imports, source and compiled module loading, metadata/inline-rule
evaluation, interpreted definitions and redefinitions, and compilation that invokes
user macros. Verify both execution counts/order and the new safety/contract rules.
No interpreter implementation or runtime validation has been performed yet.

## 2026-09-21: Proposed Contract Lifecycle for Interactive Definitions

### Next discussion topic

Specify when inferred contracts become authoritative, how new callers contribute
requirements, and how evidence remains valid across interactive changes. This is
a proposal; the exact registry and update protocol remain open.

### Separate identities

Distinguish the hygienic, phase-specific binding identity, the identity of a
particular procedure implementation, and the identity/generation of the established
dispatch contract. A new procedure in a binding is not necessarily a new public
contract. An old captured procedure or interface shell may remain valid against
its original evidence after that binding changes.

Use these distinctions for dependency tracking without requiring a particular
counter/hash representation yet. `.ssxi` summaries and runtime admission evidence
must agree about which implementation or stable contract supports a guarantee.

### Candidate and published state

Analyze a definition or recursive group with provisional summaries. Solve its
requirements, verify explicit promises, and establish binding obligations before
publishing verified callable entries or dispatch guarantees. Recursive analysis
assumptions are not externally usable guarantees until the group is validated.

This is not a claim that arbitrary top-level evaluation can be rolled back. Macro
expansion and initializer execution can have effects. Keep publication of verified
evidence disciplined while preserving language evaluation order; if analysis or
initialization fails, do not leave provisional facts marked as established.

### New callers and replacements

A new caller must first be checked against an established dispatch contract.
If it contributes a stronger requirement, either establish it locally without
changing that contract, reject with an actionable diagnostic, or perform an
explicit contract revision with dependent implementation/caller revalidation.
Do not silently strengthen a published contract.

A replacement implementation satisfying the same contract may be installed
without invalidating facts based solely on that contract. Facts based on the old
implementation require separate treatment: retained snapshots can keep their old
evidence, while code performing live lookup needs guards or invalidation.

Explicit contract revision must cover existing subclasses and dispatch targets,
not only the new binding. Incompatible replacement is rejected before publishing
it as a conforming method. The scope of supported automatic revalidation is still
to be determined; source availability cannot be assumed for every dependency.

### Runtime and phase concerns

Publish procedure identity and conformance evidence coherently so concurrent
dispatch cannot observe a target paired with another target's guarantees. Preserve
phase contexts during nested evaluation and attach dependencies to actual bindings,
not a process-global map keyed by printed names.

Safe unknown dynamic values still take checked paths where possible. Unknown
evidence for a hard interface, constructor, or control guarantee remains an error
unless supplied by the agreed explicit trust mechanism.

An initial implementation can be conservative: preserve stable published contracts,
reject incompatible changes, and support recompilation/revalidation explicitly
rather than promising transparent repair of arbitrary live optimized code.

## 2026-09-21: Exploratory REPL Contracts and Hot Loading

### Agreed correction to the lifecycle proposal

Preserve REPL-driven exploratory programming. Inferred contracts for interpreted
code replacing interpreted code must not accumulate strong permanent requirements
merely because earlier exploratory uses happened to infer them.

Contracts relied upon by compiled code must remain enforced when interpreted code
replaces compiled implementations. The relevant distinction is whether guarantees
have become dependencies of compiled/optimized execution, not merely whether the
new procedure will be interpreted.

vyzo clarifies that `load-module`, Gerbil's own loader entry point, is the
semantic boundary for hot loading. Raw `##load` is a lower-level mechanism or an
explicit unsafe bypass, not the API that should define the loading policy.

### Proposed provisional versus committed evidence

Treat exploratory inferred summaries as provisional and revisable. Redefinition
invalidates affected interpreter evidence; subsequent uses remain checked or are
reanalyzed rather than relying on stale facts. Explicit hard contracts, interface
admission, constructor guarantees, and compiled dependencies still apply.

Compilation that relies on an interpreted binding's guarantees must establish a
committed dependency, guard the binding, or capture a stable implementation. A
binding does not remain freely replaceable merely because its initial definition
was interpreted if optimized callers later rely on its properties.

Provisional inference does not migrate old closures or objects automatically.
Captured implementations retain their identity; live lookups use the new binding
under the applicable checked/guarded semantics. The precise commitment protocol
is still open. This distinction supersedes any implication above that all inferred
REPL contracts should become permanently stable on first definition.

### Current loader behavior observed

- `runtime/loader.ss` caches `load-module` by module-path string. Repeated successful
  loads return the cached result; they are not implicit hot replacements.
- `reload-module!` is the replacement path. Generated Scheme can reload at the
  same path; native object reload depends on resolution selecting a different
  artifact path. Builtin reload is rejected.
- Loading status is synchronized, but module initialization runs outside the
  loader mutex. Globals and method registrations are updated by ordinary effectful
  initialization, not atomically installed as a detached module generation.
- Initialization failures are cached and can leave partial binding changes and
  arbitrary user effects. Restoring a cache entry would not roll back those effects.
- Module loader stubs, runtime sections such as `id~0`, and expander metadata use
  related but distinct identities that a contract registry must associate.
- Source interpretation/import and interactive reload orchestration also involve
  expander module contexts. The policy must cover those routes as well.
- `.ssxi` is currently optimizer metadata; the runtime loader does not consult it
  as a version-matched admission manifest.

### Proposed loading integration

Coordinate admission through `load-module` and its reload path, using compiler
generated runtime contract metadata tied to the actual artifact. Validate against
existing committed requirements before publishing replacements, and enforce
conformance at individual method/binding installation paths as well.

First loading a distinct module and replacing an existing provider are different
operations. A first load may still need to satisfy outstanding consumer contracts;
a replacement must also respect committed dependencies on the previous provider.

Compatibility may involve argument/result/effect contracts, class layout and slot
policies, unchecked entry points, and specialization dependencies. Merely checking
an exported procedure's apparent arity is insufficient. Inlined old code and retained
snapshots are not updated by changing a global binding.

Start with compatibility checking and coherent contract/target publication, while
documenting nontransactional initializer effects. Do not claim atomic module reload
without a staged/versioned binding design. Failed admission must never label a
partially installed incompatible target as conforming, even if unrelated initializer
effects cannot be undone.

The exact runtime manifest, dependency registry, staging protocol, and user-facing
contract-revision/reload controls remain open. No loader changes or tests have been
performed during this discussion.

## 2026-09-21: REPL and Loading Policy Confirmed

vyzo agrees with the preceding policy: exploratory interpreter inference is
provisional; explicit hard contracts and guarantees relied upon by compiled code
remain enforced. Compilation must commit, guard, or capture the dependencies it
uses rather than trust freely mutable REPL bindings indefinitely.

Use `load-module` and its reload path as the runtime loading coordination points,
with compatible replacement checked against committed requirements and enforced
at binding installation. Preserve existing implementation snapshots rather than
assuming reload migrates all live values. The initial scope does not promise
transactional initializer effects or atomic whole-module replacement.

Runtime admission metadata, publication mechanics, and integration with expander
source loading still require detailed design and implementation.

## 2026-09-21: Live-Object Compatibility Across Hot Reload

### Required guarantee

vyzo clarifies that hot reload is not merely a question of deferring atomic
replacement. Live objects and existing code can continue to use previously loaded
implementations while other calls resolve to replacement methods. The required
guarantee is contract compatibility across that coexistence: existing code must
not become unsafe or crash merely because it calls a reloaded method.

Preserve the guarantees already relied upon by existing callers and object
instances. Replacement methods must accept the receiver representations and
states admitted by the existing contract, preserve its result/effect guarantees,
and not assume new layout or initialization invariants absent from old instances.
Existing code includes retained implementations that themselves perform live
dispatch into newly installed methods.

### Consequences for reload admission

- Reject incompatible replacements rather than assuming old instances have been
  migrated or old code has disappeared.
- Check compatibility against the live contract domain, not only against other
  artifacts in the newly loaded module.
- Keep class-layout, slot-policy, initialization, and specialization dependencies
  in the compatibility model wherever executable code relies on them.
- Retained interface/procedure snapshots remain valid under their established
  guarantees; live method lookups must receive compatible replacements.
- Publish each target with matching evidence and preserve the required guarantees
  throughout replacement, even without atomic whole-module initialization.

Atomic replacement alone would not solve this problem because old objects and
closures can outlive the update. Compatible evolution is the safety mechanism;
object migration and breaking contract changes would require a separate explicit
design. As elsewhere, deliberate unsafe bypasses and false trusted assertions
remain outside the ordinary safety guarantee.

## 2026-09-21: Fail-Closed Hot Reload

### Agreed operational policy

Make ordinary hot reloading safe through compatibility enforcement. If a live
upgrade cannot be established as safe for existing objects and code, reject it.
Restarting the server is preferable to accepting an incompatible update that may
corrupt process state.

Do not treat compatibility failures or missing required evidence as warnings and
continue installing the candidate. Perform admission checks before incompatible
bindings become visible, retaining installation-time enforcement for dynamically
registered methods and other contract-bearing bindings.

Rejection must preserve established code/object invariants. This does not claim
rollback of arbitrary initializer side effects or application-level correctness
of a contract-compatible update; those remain distinct concerns. Diagnostics
should explain which committed guarantee prevents the live upgrade and indicate
when a restart is required.

## 2026-09-21: Proposed Runtime Contract Manifest and Admission Sequence

### Next design step

Fail-closed reload requires compatibility information before candidate initialization
can publish incompatible bindings. Define a runtime contract manifest and the
loader/registration protocol that consumes it. This is a proposal, not a selected
artifact format or implementation.

### Manifest content

Generate runtime admission data and `.ssxi` optimization summaries from a common
contract representation. The runtime manifest is not simply `.ssxi` evaluated by
the loader: it needs a loadable representation available without running candidate
initializers or recursively invoking the compiler.

Candidate fields include artifact identity, provided binding and method contracts,
requirements on imported contracts, class/layout and slot-policy identities,
unchecked-entry relationships, specialization dependencies, and relevant trust
provenance. Track committed obligations and their consumers separately from
provisional interpreter inference.

Tie the manifest to the actual artifact so stale metadata cannot admit different
code. A digest or generation identifier is a consistency mechanism, not by itself
a proof of compiler correctness or protection against malicious native code.

### Proposed sequence

1. Resolve the candidate artifact and read its admission metadata without running
   its initializer.
2. Check provided guarantees and imported requirements against the current
   committed contract environment and the intended replacement domain.
3. Coordinate initialization and registration under an admission context. Validate
   dynamically created bindings against the same obligations before publishing
   them; static preflight does not authorize arbitrary later registration.
4. Publish each admitted target with matching contract evidence. Record the final
   load outcome and dependency information without treating intermediate provisional
   evidence as established.

The exact loader/native-artifact integration must be designed so known static
incompatibility is detected before entry into generated initialization code. Source
interpretation needs equivalent admission without assuming it has a prebuilt
manifest.

### Failures and coexistence

Preflight failure publishes no replacement. Initialization can nevertheless fail
after performing application side effects or installing some compatible targets.
Without transactional initialization, do not promise to restore the entire prior
process state. Each published target must remain contract-compatible, and the
failure must be reported rather than marked as a successful module replacement.

A compatible mixture of old and new targets can preserve type/control/layout
guarantees while still being unsuitable for the application's intended upgrade.
Expose that distinction operationally; restarting may be the correct recovery.

Missing admission evidence cannot justify replacing a protected compiled provider.
An initial rollout can support explicitly unsafe legacy loading separately while
requiring suitable evidence for ordinary safe replacement. Exact compatibility
with existing artifact formats remains to be planned.

### Verification scope

Test stale manifests, incompatible imports/exports, layout and slot-policy changes,
dynamic method registration, initialization failures, concurrent loading/rebinding,
retained snapshots, and old code making live calls into new targets. Tests must
assert both rejection and continued validity of existing objects and dispatch.

## 2026-09-21: Artifact Sidecars and Explicit Module Identities

### Agreed metadata placement and identity requirements

Place runtime admission metadata adjacent to the native object being loaded, using
the same serial suffix: an artifact `name.oXXX` has companion metadata `name.mXXX`.
For example, `name.o7` pairs with `name.m7`. Match the selected artifact's exact
serial, not an independently selected metadata version.

The metadata must explicitly identify the logical module provided and the
low-level Gambit module/loader name. Object filenames do not necessarily identify
the module they instantiate. A dynamic loading service may store artifacts under
content hashes, with adjacent sidecars, and load those stored paths.

### Proposed identity separation

Distinguish storage path, artifact identity/digest, logical provided module identity,
runtime section identity where relevant, Gambit module/loader name, and contract
generation. Do not reconstruct these identities from a filename convention when
the manifest supplies them explicitly.

For a hash-named artifact, resolve the artifact and its sidecar by storage path,
then use the declared provided module identity to determine first admission versus
replacement and to locate committed contracts. If the request also names an
expected logical module, validate agreement before initialization.

Use the declared Gambit loader identity to support correct low-level loading and
diagnostics. The exact Gambit identity representation, collision rules, and whether
the loader requires a symbol or another descriptor need validation against the
runtime loading mechanism before fixing the schema.

### Pairing and publication obligations

Tie the sidecar to the actual object bytes or another adequately validated artifact
identity; adjacency and matching serials alone do not prevent stale/mismatched
metadata. The mechanism must allow relocation/content-addressed storage without
treating the original filesystem path as semantic module identity.

Publish complete artifact/sidecar pairs and reject missing or mismatched required
metadata on the ordinary safe admission path. The sidecar is admission data, not
arbitrary executable initialization code. Its concrete encoding, schema versioning,
and handling of artifacts providing multiple runtime units remain open.

Logical module replacement must remain distinguishable from loading the same
artifact through another pathname; duplicate-load and cache keys must account for
the explicit identities rather than assuming every new storage path is a new
logical module.

## 2026-09-21: Gambit Logical Module Name Format

vyzo clarifies that Gambit uses logical module names in the same format as
Gerbil, including slash-separated paths and tilde-qualified components, for
example `a/b/c/d~1~2~3~foo`.

Record the exact Gambit logical module name in the sidecar, independently of the
artifact's storage filename. Do not derive it from the basename or discard tilde
components. The field identifies the low-level logical module; it is not a C
symbol name or a filesystem path.

Keep the provided Gerbil module identity separately where it differs from the
Gambit runtime unit. This clarification settles the naming model; runtime
collision/reload behavior and the precise loader API integration still need
implementation-level verification.

## 2026-09-21: Explicit Gambit Module Supply and Loader Modernization

### Required direction

vyzo proposes emitting `##supply-module` forms in compiled modules so Gambit
recognizes their intended logical module names, and modernizing Gerbil's current
legacy-style loading integration. Preserve `load-module` as Gerbil's semantic
admission and loading coordinator.

### Verified source behavior

Vendored Gambit uses a `##supply-module` form with a literal symbol. It records
compiler module-supply metadata rather than executing a runtime registration call.
The corresponding dependency declaration is `##demand-module`.

Without explicit supply, Gambit supplies a default module reference, normally
derived from the output-root basename. With explicit supplies, the last supplied
name becomes the main logical name. Compiled descriptors record supplies, demands,
metadata, initialization state flags/thunks, and native-module information.

The binary file-loading route already registers these descriptors and initializes
their supplied modules. Explicit supply can therefore be introduced without first
replacing Gerbil's artifact resolution with Gambit's logical module search.
Gambit's logical loading can invoke different search/build/install machinery, so
switching to it blindly would change Gerbil's resolution semantics.

### Emission and identity requirements

Give each generated compilation unit its intended logical identity independently
of its storage filename. Distinguish the Gerbil module wrapper, its runtime section
such as `module~0`, and generated meta sections. Do not make distinct units
accidentally supply the same name. Static copies of a runtime section should
preserve its intended identity despite a different output filename.

The sidecar's Gambit logical name must agree with the supplied compiled descriptor.
Keep generation-specific native linker identity separate from stable logical
identity: explicit supply does not remove the need for distinct native artifacts
when reloading new generations.

### Reload and integration constraints

Gambit descriptor registration can replace an existing logical-name entry and
reset its initialization stage. Merely demanding an already registered name does
not discover a new artifact. Reusing an already-set-up native linker object is
also distinct from loading a newly compiled generation.

Gerbil must perform contract admission before replacement registration makes new
code authoritative. Keep synchronization, failure handling, dependency policy,
and artifact generation tracking explicit; Gambit registration alone does not
provide the agreed safe-reload semantics or transactional initialization.

Audit compiled loading, generated Scheme loading, builtin registration, static
linking, runtime/meta sections, and expander evaluation together. Dependency
demands should be integrated with Gerbil admission rather than permitting lower
level resolution to bypass manifests and committed contracts.

A proposed first milestone is explicit logical supplies and matching sidecar
identities while retaining Gerbil-controlled resolution, followed by deeper loader
integration. This milestone is a proposal; no source emission or loader code has
been changed during the discussion.

## 2026-09-21: Proposed Dependency Admission for Logical Modules

### Next design question

Explicit Gambit supply/demand metadata introduces dependency loading as another
route that must respect Gerbil's admission policy. Validate more than the root
artifact without requiring atomic application-level initialization.

### Manifest dependency information

Distinguish a logical dependency's identity, the contract requirements imposed on
it, its phase/runtime-section role, and any implementation-specific dependency.
A dependency normally need not require an exact artifact digest if a compatible
provider suffices. Exact identities may be necessary for assumptions tied to a
particular implementation or native layout rather than a stable public contract.

Record compiler-generated transitive dependencies that are actually relied upon,
including unchecked entry points or specialization support, rather than assuming
source imports alone describe all executable requirements.

### Proposed admission plan

Resolve the statically declared dependency closure using Gerbil's policies and
available sidecars before initializing the candidate. Check requirements against
already loaded providers and proposed replacements, accounting for commitments
from existing live code. Fix the selected artifacts/identities for that admission
operation so validation and execution cannot silently select different providers.

Gambit demand resolution must use admitted providers or return through the Gerbil
admission path. It must not independently install an unvalidated replacement.
Dynamic `load-module` calls made by initializers require nested admission rather
than pretending the static closure describes all possible loads.

Already loaded compatible dependencies can remain in use. Do not require a whole
application rebuild merely because the root artifact changes. Conversely, a
mutually dependent candidate set that is compatible only with itself cannot ignore
old objects or callers still depending on the previous contracts.

### Cycles, phases, and initialization

Contract graphs may be analyzed as groups, but this does not imply that arbitrary
cyclic module initialization is supported. Preserve or explicitly define the
language's initialization order and reject unsupported initialization cycles;
do not confuse a resolvable contract cycle with executable readiness.

Keep phase-specific logical units explicit. Runtime loading should not execute
compile-time code merely to obtain admission metadata. Expander loading can have
additional phase dependencies, which must preserve existing evaluation semantics
while obeying the same relevant contract boundaries.

### Scope and failure behavior

A preflight plan can validate a set of replacements without promising atomic
initialization of that set. Installation must remain safe for old/new coexistence
at each exposed step. If correctness requires all members to change simultaneously,
ordinary sequential hot replacement is insufficient; reject it or require a
separately designed staging/quiescence mechanism.

The first implementation can restrict reloads to candidates compatible with the
current live contract environment throughout installation. Coordinated breaking
upgrades and state migration are not implied by dependency-set preflight.

## 2026-09-21: Supply-Only Integration and Phased Artifact Admission

### Agreed loader policy

Do not use Gambit's demand mechanism for Gerbil-generated dependency loading.
It would sidestep Gerbil's loader and sidecar admission. Continue routing Gerbil
dependencies through `load-module`; emit explicit supplies to make logical units
recognizable to Gambit code that wants to use them.

This supersedes the preceding proposal to integrate generated Gambit demands with
admission. Gambit supply compatibility is not permission for Gerbil-generated code
to delegate dependency resolution to Gambit's loader.

### Separate phased artifacts

Phase-specific module code resides in its own logical object file and is loaded
separately. Record phase information in that artifact's sidecar rather than treating
all phases as inseparable parts of a single runtime load.

Phased code introduces an expander dependency. A binary with neither an embedded
expander nor a suitable Gerbil environment from which it can load one must reject
a standalone phased artifact before initialization. It must not attempt to execute
it as ordinary phase-zero runtime code merely because native loading is possible.

### Proposed admission details

Represent phase and the corresponding expander requirement explicitly alongside
the artifact's logical identity and dependency contracts. Ordinary runtime loading
need not load unrelated phase artifacts or require the expander solely because
the source module also has phased code.

For phased admission, establish that compatible expander facilities are already
present or can be loaded through Gerbil's normal admission path. Also preserve the
required phase/context setup; expander availability alone is not a substitute for
the correct expansion environment. The exact division between artifact initialization
and expander-context installation still needs implementation-level design.

Reject unsatisfied support requirements with a specific diagnostic identifying the
phased artifact and missing expander dependency. The failure should precede the
candidate's native registration/initialization wherever loader integration permits
preflight, not appear as an unresolved global during execution.

### Interoperability boundary

Supply declarations let Gambit recognize Gerbil units, but do not make arbitrary
external low-level loading equivalent to Gerbil's safe admission protocol. The
contract-safe path remains `load-module`. How external Gambit callers discover and
enter that path can be documented separately; direct bypasses must not be described
as providing sidecar validation or phase-support checks.

## 2026-09-21: Single-Artifact Nonrecursive Load Admission

### Proposed policy from vyzo

Make `load-module` atomic in scope: one invocation loads at most one selected
object file. Its dependencies must already be satisfied. If any are missing or
incompatible, fail admission rather than recursively loading a dependency closure.

This replaces the earlier proposal for recursive dependency preparation inside
`load-module`. It also refines phased admission: required expander support must
already be present when admitting the phased object. Availability on disk alone
does not authorize the loader to load that support implicitly.

### Recommended interpretation and layering

Treat single-artifact admission as a leaf operation: resolve one artifact and its
exact sidecar, validate provided identities and existing dependency contracts,
then register/initialize only that artifact if admitted. Cached no-op loads may
load no new artifact. Do not silently replace incompatible dependencies.

A separate higher-level service or caller may inspect manifests and explicitly
sequence prerequisite loads. Such orchestration is not part of `load-module` and
does not turn a missing dependency into implicit recursive resolution. Whether
to provide a standard planning API is open.

Generated wrappers and initialization code currently containing prerequisite
loads provide a potential explicit orchestration layer; see the loader-shim
clarification below. Manifest declarations do not themselves execute dependency
loads. Distinguish explicit load requests in executable code from implicit
prerequisite repair by the loader.

### Meaning of atomicity

Single-artifact scope does not imply rollback of arbitrary initializer effects or
atomic installation of every binding defined by the object. Retain coherent
target/evidence publication and fail-closed compatibility checks, but do not label
effectful initialization transactional without additional machinery.

Dependency satisfaction must remain valid between admission and use: rely on
enforced stable contracts, retained compatible snapshots, or an appropriate
validation/publication protocol under concurrent reload. A one-time registry
check alone is insufficient if its supporting guarantees can change unchecked.

### Phases and diagnostics

A standalone phased artifact fails if its expander dependency is not already
available and compatible. A caller can explicitly load expander prerequisites
first, then retry. Report missing and incompatible dependencies with their logical
identities and required guarantees; do not initialize the candidate to discover
those failures.

This makes low-level admission predictable for content-addressed artifacts,
minimal executables, and externally orchestrated hot loading. The exact API and
transition from existing wrapper/dependency behavior remain to be designed.

## 2026-09-21: Loader Shims Are Explicit Orchestration

### Clarification of existing compilation architecture

vyzo emphasizes that compiling a module already emits a loader shim which
explicitly calls `load-module` for dependencies, then explicitly loads the module's
runtime section `~0`.

Preserve this architecture. The shim is the explicit orchestration layer discussed
above, not an unwanted implicit dependency mechanism. The previous suggestion to
remove generated prerequisite-loading wrappers was too broad and is withdrawn.

### Single-artifact rule

Each `load-module` request admits its selected artifact and fails if that artifact's
required dependencies are unsatisfied. It does not synthesize additional loads
from a manifest or invoke Gambit's demand resolution to repair missing dependencies.

A loader shim can nevertheless execute an explicit sequence of `load-module`
calls. Each call is separately admitted; after prerequisite calls succeed, the
runtime-section call can satisfy its own dependency checks. A shim invocation can
therefore cause multiple explicit loads without making the loader itself an
implicit dependency resolver or the sequence transactional.

### Metadata consequence

Keep shim and runtime-section identities/contracts separate. Distinguish support
needed to execute the shim itself from dependencies it explicitly prepares before
requesting `~0`. Do not require every eventual runtime prerequisite to be loaded
before admitting the shim, which would defeat its purpose.

Direct loading of `~0`, including from hash-based storage, still requires its
dependencies already to be satisfied. Missing dependencies cause rejection rather
than automatic discovery or invocation of its parent shim.

## 2026-09-21: Proposed Class Identity and Layout Compatibility

### Next design question

Method contract compatibility alone does not establish safe replacement of class
definitions. Existing instances, predicates, constructors, accessors, interface
shells, and specialized code may depend on nominal identity and concrete layout.
The following is a proposed initial class-evolution policy, not a claim about
current runtime behavior.

### Stable identity versus replacement code

Distinguish a logical class identity, its runtime descriptor/layout, and the
implementations of its constructors and methods. Equal printed class names do not
by themselves justify treating two descriptors as interchangeable.

For an admitted reload of an unchanged class schema, retain or canonically resolve
the established class identity/descriptor so old and new code agree about existing
instances. The exact mechanism must be reconciled with current class construction,
registration, and initialization before implementation.

### Conservative initial schema contract

Treat slot layout, relevant superclass/precedence relationships, slot types and
write policies, and initialization invariants as part of the compatibility domain.
Initially require unchanged schema where old compiled code relies on it, rather
than trying to prove arbitrary representation migrations safe.

Adding an instance slot can invalidate offsets or assumptions about old objects
even if source-level method signatures remain unchanged. Narrowing a slot contract
can invalidate old values; widening it can invalidate old readers' assumptions.
Changing initialization-only to mutable invalidates stability proofs, while the
reverse can invalidate existing writers. Such changes cannot be judged solely by
one-way value subtyping.

Default values and constructor algorithms may change when they continue to satisfy
the established completed-instance and callable contracts. They do not rewrite old
instances. Method bodies can change under the previously agreed dispatch rules.

### Breaking changes and explicit generations

Reject incompatible in-place class replacement. A deliberately distinct class
identity could coexist with the old one, but that is a new type, not transparent
migration. Conversion and redirection of application state would require an
explicit design and must not be inferred from matching names.

Do not assume absence of old instances merely because a module was reloaded or
the old constructor binding was overwritten. Old closures and native specialized
code may also retain dependencies on the schema.

### Admission metadata and testing

Record a class schema identity/fingerprint alongside the nominal identity and
contract dependencies, with structural details available for diagnostics. A matching
fingerprint is only useful if its definition includes every representation or
invariant property on which admitted code may rely.

Test old instances under new methods, new instances under retained old methods,
inherited layouts, cached interface views, specialized slot accesses, and changed
slot contracts/policies. Audit current descriptor construction and class registration
before choosing how identical schemas reuse established runtime identity.

## 2026-09-21: Breaking Schema Changes Require Manual Restart

### Agreed policy

Reject live replacement when a class schema change breaks compatibility. Report
that running the new schema requires restarting with the new code. Never restart
the process automatically.

Do not attempt automatic migration, versioned-class substitution, or conversion
as a fallback for a rejected reload. Keep the established class identity and
schema intact. Introducing genuinely distinct application types is not a mechanism
for silently accepting an incompatible replacement.

vyzo agrees with recording a schema fingerprint. Define it over the complete
representation/invariant contract relied upon by compiled code and pair it with
enough structural metadata to explain incompatibilities. The fingerprint encoding
and treatment of provably equivalent schema descriptions remain design details.

Compatible method and constructor implementation updates remain subject to the
previously agreed callable, dispatch, and completed-instance contracts. A schema
rejection should occur before incompatible class registration or publication.

## 2026-09-21: Proposed Callable Contract Structure

### Next design topic

Define the semantic structure of procedure/method contracts before finalizing the
type algebra or metadata encoding. Gerbil callables include optional, keyword,
rest, and multiple-arity forms, plus multiple-value results. A simple argument-list
to single-result arrow is insufficient.

### Proposed components

Represent accepted call shapes, argument type binders, dependent preconditions,
result-value shapes, normal-return postconditions, effects, generic parameters,
and trust provenance as distinct parts of a callable contract.

Keep runtime calling convention and checked/unchecked entry identities separate
from the semantic contract. Replacing an implementation may require an adapter;
semantic compatibility alone does not justify calling an incompatible low-level
entry with the old argument layout.

### Call shapes

Describe required and optional positional arguments, rest arguments, keyword names
and requiredness, and any supported extra-keyword policy. Exact acceptance rules
must follow Gerbil's language semantics rather than assumptions from another
language's function types.

Default expressions have types and effects. A guarantee for a call omitting an
argument may differ from one supplying it; an implementation-body summary alone
does not describe the entire checked entry. Dependencies between defaults and
other arguments require explicit evaluation-order treatment.

For multiple-arity/overlapping branches, preserve actual dispatch semantics.
Do not treat a collection of signatures as an unordered intersection if branch
selection or argument adaptation makes that interpretation incorrect.

### Results and multiple values

Represent a fixed tuple of returned values separately from an ordinary single
value. Zero results, one void value, one false value, an unknown result arity,
and no normal return are distinct facts. Here an actual void value is a runtime
result, not the meaning of the `:void` annotation; see the clarification below.
A result union does not automatically
describe alternatives in the number of returned values.

Use result shapes to type `let-values` and propagate element types without
pretending that multiple values form an ordinary first-class container.
Higher-order forwarding and consumers such as `call-with-values` require compatible
producer/consumer shapes and effects.

### Compatibility and contract identity

A replacement must support the call shapes permitted by the established contract,
accept the promised inputs, and provide compatible results/effects. Constructor
readiness and other refinements are additional obligations, not substitutes for
arity and keyword compatibility.

Use hygienic binder identities internally. Normalize bound-variable renaming when
comparing/exporting contracts so changing a local parameter name does not create
a false incompatibility. Keyword names remain externally significant. Dependent
predicates must reference the normalized binders, not unresolved textual names.

Start with exact, well-specified shape compatibility and conservative refinement
checking. More general subsumption must not silently erase keyword/default effects,
multiple-value arity, or branch-specific relationships.

No syntax or internal representation has been selected. This proposal identifies
the information needed for inference, strict interface binding, and safe replacement.

## 2026-09-21: Unspecified Results and Call-Site Contracts

### Result annotation clarification

vyzo clarifies that `:void` is a general unspecified/unusable result annotation.
It does not promise the runtime void atom or a particular usable result shape.
`:t` describes a generic result that is usable. Keep this distinction separate
from inference about actual returned values or multiple-value shapes.

Do not interpret `:void` as an exact singleton type or silently grant consumers
a usable value/arity guarantee from it. Its exact interaction with result-shape
subsumption must respect the intentionally unspecified result contract.

### Primary contract-placement model

For direct procedure calls, push contracts to the call site, where argument and
control-flow context can discharge them or propagate their requirements outward.
This includes justified movement out of loops, subject to the previously discussed
effect, evaluation-order, and exception constraints.

The full checked procedure entry is principally the fallback for higher-order
invocation without sufficient caller guarantees. Do not make repeated checking
inside the implementation the default model for statically resolved direct calls.
Keep checked-entry enforcement distinct from implementation-body assumptions and
any separately required result enforcement.

### Higher-order specialization objective

Higher-order procedure types should enable passing a specialized callable that
checks only residual, unproved obligations, or the unchecked procedure directly
when every relevant obligation is satisfied. vyzo's last sentence said the
entire contract was "unsatisfied"; this is read as "satisfied" because an unchecked
entry cannot safely discharge outstanding obligations without an explicit trust
assertion.

Specialization must rely on guarantees that hold for each invocation, such as a
verified consumer contract governing callback arguments, rather than assuming
facts from the point where the callback value is passed remain true forever.
Captured mutable values, escape, delayed invocation, and repeated calls require
the ordinary effect/lifetime reasoning.

The desired outcomes are: full checked entry when nothing sufficient is known;
residual-check specialization when some obligations are established; unchecked
entry when all relevant obligations are established. This does not require eagerly
generating every possible subset of contract checks. Callable identity, available
entries, and contract evidence must support the chosen specialization.

This is a primary motivation for structural higher-order procedure types, not
merely an optional consequence of recording more precise callback return types.

## 2026-09-21: Compiler-Owned Contract Elaboration

### Direction and clarification

vyzo confirms that the earlier "unsatisfied" was a typo: select the unchecked
procedure when the entire relevant contract is satisfied.

Current direct-call contract lifting uses a generated procedure macro attached
through the expander binding's `macro:` property. vyzo proposes moving that
work into the compiler, reducing macro expansion load and making the compiler
consistently responsible for optimization. This is an architectural direction;
no migration or macro removal has been implemented.

### Current mechanism and semantic responsibilities

`def/c` generates a checked procedure, an unchecked implementation, and a binding
dispatch macro. Ordinary value references still denote the checked procedure;
direct calls invoke the attached macro on unexpanded operands. `lambda/c` currently
uses a different checked-body construction rather than that generated dispatch pair.

The macro handles more than check placement: argument binding and once-only
evaluation, optional/default and keyword behavior, rest arguments, predicate
contracts, interface adaptation, and selection of the implementation entry.
Existing signature summaries are too lossy to reconstruct all those operations,
particularly predicates, defaults, and keyword calls.

### Proposed division of responsibilities

Keep source signature parsing, hygienic type resolution, and the expansion-time
type environment needed for dotted syntax in the prelude/expander. Emit a complete
contract/call description rather than duplicating the runtime contract recipe at
every direct call through a generated macro.

Give compiler facilities ownership of call-site elaboration, obligation discharge,
residual checks/adapters, outward propagation, justified hoisting, higher-order
specialization, and checked/unchecked entry selection. Preserve evaluation order
and default scope explicitly. A checked interface cast can adapt a value, so
proving a predicate alone does not always authorize passing the original value.

Separate mandatory contract lowering from optional optimization. Every execution
route, including interpreted and expansion-time evaluation, must either lower the
contract semantics correctly or call an executable checked entry. Dropping an
annotation must never drop enforcement. Runtime return enforcement remains governed
by its actual contract semantics, not a blanket rule that all results are checked.

### Identity and extension boundaries

Preserve the stable checked procedure denoted by ordinary value references. Do not
introduce fresh wrappers or expose unchecked entries merely by referencing a name.
Higher-order specialization needs its own justified handling of callable identity,
escape, and observable behavior.

Retain the general binding-macro mechanism and explicit user `macro:` extensions.
Removing automatically generated contract-dispatch macros is not a requirement to
remove user-defined syntactic call behavior or the language's macro facilities.
Audit `definline` separately because its current expansion is more than contract
lifting.

### Suggested bootstrap sequence

Introduce richer compiler contract descriptions and correct mandatory lowering
while retaining existing checked entries. Validate direct-call equivalence across
arity/default/keyword/rest cases, effectful predicates, interface adaptation,
multiple values, procedure-value uses, and all evaluation phases. Disable generated
contract-dispatch macros only after these execution paths are ready, then generate
the next bootstrap under the rolling policy.

Reduced expansion load and consistent optimization are expected benefits to
measure, not established performance results.

## 2026-09-21: Compiler and Interpreter Lowering of Rich Lambdas

### Proposed direction from vyzo

Move optional- and keyword-argument lambda lowering from macro expansion into
compiler facilities, producing substantially simpler expanded forms. The
interpreter can perform the required lowering to raw Gambit code as well.
Interpreter optimization is secondary to safety and correct semantics.

### Proposed core representation

Preserve a structured lambda signature through expansion: required/optional
positional bindings, keyword bindings and names, rest binding, default expressions,
and contracts. Use hygienically resolved bindings and expanded expressions rather
than retaining arbitrary surface syntax for later re-expansion.

The expander still establishes lexical scope for formals and defaults, expands
macros in the correct environment, resolves syntax, and supplies type information
needed for dotted access. Deferring lowering must not defer hygiene or cause
defaults/body macros to execute a second time.

The concrete choice of enriched core forms versus structured annotations is open.
Whatever the encoding, required argument semantics must not be silently dropped
by evaluators or compiler passes that do not understand it.

### Shared semantic lowering

Implement a common lowering specification, and share implementation where practical,
for call binding, argument-count/keyword validation, default evaluation, rest
construction, checks/adapters, and entry selection. Preserve current Gerbil scope
and evaluation-order behavior explicitly rather than assuming Gambit's raw lambda
semantics cover it.

Provide a conservative interpreter path that emits correct checked Gambit code
without requiring optional specialization or global optimization. The optimizing
compiler can preserve rich forms longer, use known call shapes and contracts,
then lower to executable entries and wrappers.

Safety-critical conformance/effect validation remains mandatory where required by
interfaces, constructors, unsafe-primitive policy, and committed binding contracts.
Avoiding interpreter optimization does not permit bypassing those obligations.

### Migration and validation

Stage support across core-form traversal, analysis, compiler lowering, interpreter
lowering, and expansion-time evaluation before changing the prelude's emitted
forms. Preserve a bootstrap-compatible execution path throughout the transition.

Test omitted versus supplied arguments, keyword errors and ordering, rest arguments,
default dependencies and side effects, closures over formals, multiple values,
tail calls, and interpretation at multiple phases. Require compiled/interpreted
semantic agreement, without requiring equally optimized output.

## 2026-09-21: Runtime/Interpreter Separation and Bootstrap

### Required architectural direction

vyzo calls for expander changes to support richer lambda forms directly, not
only prelude/compiler changes. vyzo also proposes moving runtime code that
performs just-in-time lowering/compilation to Gambit code into `gerbil/interpreter`.

A minimal compiled binary should not include evaluator/lowering machinery that
is unusable without the expander/interpreter. A Gerbil REPL requires those facilities
to be embedded or available from the broader Gerbil process/environment. Preserve
the raw unsafe Gambit REPL as a viable debugging facility without them.

### Refined layering requirement

Revise the earlier recommendation to retain the basic evaluator in the runtime:
its availability for bootstrapping remains necessary, but its permanent residence
in the minimal runtime is not required.

Distinguish package placement from dependency layering. The interpreter package
can contain a minimal bootstrap-capable lowering/evaluation substrate as well as
the compiler-backed interactive frontend. The substrate must not require the fully
initialized optimizing compiler in order to evaluate code needed to initialize
that compiler or the expander.

The exact module split, initialization hooks, and expander-facing interfaces need
design before moving code. Avoid creating expander -> full interpreter -> compiler
-> expander initialization cycles. Generated precompiled bootstrap artifacts and
staged installation of evaluation services are available tools under the agreed
rolling-bootstrap policy.

### Runtime and interactive modes

Keep ordinary execution support, object/contract enforcement, and admitted native
module loading in the minimal runtime as needed by compiled programs. Move Gerbil
source expansion integration and dynamic lowering/evaluation machinery into the
optional expander/interpreter stack rather than making it an unconditional binary
dependency.

Distinguish compiled runtime execution, raw unsafe Gambit evaluation, and safe
Gerbil interpretation. The raw Gambit REPL must not be advertised as enforcing
Gerbil contracts or used as an automatic fallback when safe Gerbil interpretation
is requested but unavailable.

Support availability can come from embedded modules or an explicitly prepared
environment. This does not change single-artifact `load-module` admission: a
higher-level startup/REPL service must explicitly arrange prerequisite loading.
Missing interpreter/expander support should produce an availability diagnostic.

### Bootstrap and build obligations

Audit runtime evaluator/lowering code, startup source hooks, expander evaluation
parameters, module forcing, compiler metadata evaluation, builtin/link inventories,
and raw Scheme paths before changing ownership. Preserve correct phase context,
no-expansion bypasses, and exactly-once expansion-time execution.

Introduce interfaces and replacement module implementations while the preceding
bootstrap still works, then move consumers and regenerate the bootstrap at a
validated milestone. Do not delete the only working expansion-time evaluation path
before the replacement can build and evaluate the compiler itself.

Validate a minimal binary without Gerbil evaluation support, its explicit raw
Gambit debugging path, a binary with embedded Gerbil REPL support, and one whose
support is prepared from an external environment. Check binary dependencies as
well as functionality so the separation actually removes unnecessary machinery.

No runtime/interpreter module moves or expander code changes have been made during
this design discussion.

## 2026-09-21: Expander-Owned Bootstrap Compiler

### Agreed layering approach

vyzo proposes moving the existing expand-to-raw-Gambit compilation machinery
into the expander and using it as the default bootstrap compiler. Once the
interpreter is loaded, substitute its compilation service through parameterization.

This supersedes the tentative placement of the bootstrap lowering substrate in
the interpreter package. The minimal runtime still sheds Gerbil dynamic compilation
machinery; the expander can evaluate code needed for its own operation and compiler
initialization without importing the higher-level interpreter.

### Proposed hook contract

Keep expansion/context management distinct from compilation of expanded forms.
The selected service should receive the appropriate expanded, binding-aware form
and context and produce executable Gambit code without re-expanding the source.
Preserve existing no-expansion wrapping before handing generated code to Gambit.

Use the default expander compiler during bootstrap. Install the interpreter's
service in the intended dynamic evaluation scope once its dependencies are ready.
The interpreter can retain an explicit reference to the basic lowering service
for backend lowering rather than recursively calling its own installed hook.

Route both ordinary source evaluation and `eval-syntax*` through the substitution
point. Currently the source hook calls `__compile-top` directly, so changing only
`current-expander-compile` would leave part of evaluation on the old path.

### Semantics and initialization safeguards

The bootstrap compiler must understand or correctly lower richer core forms before
the expander begins emitting them. Preserve executable checks where needed; basic
lowering cannot silently erase mandatory contracts along with optional metadata.

Parameterization controls service selection, not an implicit unsafe permission.
Safe interpreter evaluation must not fall back to unchecked bootstrap behavior
merely because compilation is reentrant. Bootstrap/trusted initialization scope
and any limitations of the default service need explicit definition.

Preserve phase/context parameters, nested expansion-time evaluation, and the
existing meaning of `current-expander-compiling?`. Decide explicitly how the
selected service applies to new evaluation threads and retained module-evaluation
thunks; dynamic scope must not accidentally mix stale services or omit checking.

Validate basic expander evaluation before interpreter loading, interpreted
evaluation after substitution, nested macro/metadata evaluation, and restoration
of the selected service after exceptional exits. No implementation changes have
been made yet.

## 2026-09-21: Bootstrap Compiler Layering Confirmed

vyzo confirms the expander-owned bootstrap compiler and parameterized
interpreter substitution. Unify the ordinary source-evaluation and expander-eval
compilation routes, preserve phase context and generated-code no-expansion handling,
and keep the basic lowering function callable without re-entering the installed
interpreter service.

The bootstrap path remains conservative rather than optimization-dependent, and
must preserve required executable semantics when richer core forms are introduced.
Implementation and validation remain pending.

## 2026-09-21: Proposed Union and Interface-Adaptation Semantics

### Next discussion question

astra proposes resolving how general unions interact with interface adaptation
before choosing type-algebra normalization rules. A checked class membership test
and an interface cast are not interchangeable operations: the latter can produce
an interface view and invoke prototype/specialization machinery.

### Separate type membership from elaboration

An unordered union describes alternative admissible types. Its normalization may
reorder or deduplicate members, so member order must not silently choose which
interface wrapper to construct. Nominal overlap and multiple interface satisfaction
mean that a value can qualify for more than one alternative.

Keep the pure type relation separate from the operational recipe for checking and
adapting a value. Do not assume arbitrary effectful predicates or prototype-building
satisfaction tests can be freely reordered or duplicated as union membership tests.

### Proposed initial rules

- Accept an already suitable value/view without rebuilding it merely because its
  contract is expressed as a union, where the contract semantics permit this.
- Use static evidence or an explicit source conversion to select a required view
  when possible. Preserve the adaptation even when an associated predicate check
  is redundant.
- If adaptation must choose between multiple admissible interface views and the
  result is observably different, do not select according to incidental normalized
  union order. Require disambiguation or define a separate explicit ordered
  conversion operation.
- A known union receiver does not inherently provide a common dotted member or
  method implementation. Require narrowing, an explicit interface view, or a
  separately verified common operation.

These are proposals, not a final choice of cast semantics. In particular, whether
the first general-union implementation performs automatic interface adaptation
only for a statically selected target remains open.

### Consequences

Type equivalence should not erase observable adapter behavior, allocate different
views based on printing order, or grant completed-instance evidence through a
union/interface cast. Callback argument/result adaptation and residual-contract
specialization need to preserve the same distinction.

Use this case to test the boundary between the declarative type algebra and
compiler-owned contract elaboration. A normalization law valid for membership
alone is not automatically a valid rewrite of effectful checking code.

## 2026-09-21: Representation-Preserving Unions and Dispatch Inference

### Agreed direction

vyzo specifies that union contracts use membership predicates such as `is-A?`
rather than interface casts that select a view. Union checking preserves the
incoming representation; it does not choose between admissible interfaces or
allocate a selected interface view. This resolves the preceding ambiguity.

Permit bodies to narrow and dispatch using predicate checks. Avoid duplicate work
when a contract check and the body's dispatch establish the same facts. A sequence
of recognized checks and dispatches with an abortive fallback can also support
inference of an accepted input union.

### Proposed inference rules

Associate recognized predicates with verified true/false refinement information.
A successful test establishes the relevant member fact for the tested value at
that point. Negative refinement must remain conservative for overlapping classes,
interfaces, or predicates without an exact complement rule.

For a dispatch whose alternatives test membership in A and B and whose unmatched
path cannot return normally, infer that normally completing paths passed a test
admitting A or B. This can contribute an inferred union precondition/accepted-input
summary, while branch-local facts support the selected operations.

Keep this conclusion distinct from claiming that every value in the union returns
successfully: branch bodies may impose additional refinements or abort. Nor does
it prove that the value satisfied the union before earlier mutations or arbitrary
effects. Use stable value identities and explicit effect invalidation.

### Check reuse and lowering

Represent contract obligations and predicate branch facts together so the compiler
can reuse an established result, eliminate repeated pure tests, or fuse boundary
validation with body dispatch when semantics permit. A successful union test alone
does not identify which alternative holds unless its branch evidence is retained.

Do not blindly emit a complete union test followed by the same member tests in the
body. Conversely, do not remove a required boundary guard solely because a later
body test exists: that test must protect every use relying on the fact, with
evaluation order, effects, and error behavior accounted for.

For direct calls, compiler-owned elaboration can expose the needed control flow
and specialize entry paths. For opaque higher-order calls, checked entries may
share dispatch validation where their contract semantics and body structure permit;
otherwise retain the necessary boundary enforcement. Unchecked entry assumptions
must match the actual point at which facts are established.

### Membership and views

Predicate success can establish membership without establishing that a raw object
is already an interface shell. Keep member evidence and runtime view representation
distinct. If the chosen branch needs an interface instance for dispatch, perform
or reuse that specific adaptation there rather than making the union choose it.

Primitive predicate descriptions must specify actual semantic facts and effects;
an arbitrary function named with a question mark does not automatically establish
a type refinement. The optimizer must not duplicate or discard effectful tests
without justification.

## 2026-09-21: Compile-Time Dispatch-Branch Specialization

### Proposed optimization from vyzo

When a procedure performs predicate dispatch with narrowing, split suitable branch
bodies into specialized parts. At a direct call site with sufficient context,
invoke the matching part rather than running both the outer contract check and
the procedure's predicate dispatcher.

Apply this to interface-based branches as well: caller knowledge can select the
appropriate specialized entry and avoid duplicate validation/dispatch. This is
compile-time specialization, complementary to existing runtime receiver-class
specialization and higher-order residual-contract specialization.

### Proposed entry model

Retain the original public checked procedure for general calls and first-class
references. Associate specialized entries with verified path preconditions,
argument/view representation requirements, residual checks, results, effects,
and implementation dependencies. They are not independent public overloads.

The compiler may select an entry only when caller evidence establishes its actual
path conditions. For ordered overlapping predicates, proving a later predicate
true is insufficient unless preceding alternatives are ruled out or an equivalent
selection is proved. Preserve the source dispatch priority.

### Transformation obligations

- Preserve argument/default evaluation, any common prefix, predicate effects,
  return enforcement, and exception behavior. Extracted branch calls must not
  silently bypass observable work performed before branch selection.
- Preserve lexical captures, shared mutable locations, tail position, and
  multiple-value results. Do not turn captured variables into copied values when
  their identity/location matters.
- Distinguish type membership from interface-view representation. A branch entry
  may still need a specific adaptation unless the caller already has that view
  or an equivalent implementation is justified.
- Keep partial-receiver readiness and constructor control requirements attached
  to specialized entries. Specialization does not grant completed-object evidence.
- Base validity on facts available at the specialized entry, with intervening
  mutation and alias effects accounted for.

### Suggested initial scope

Start with recognized pure predicate dispatch on stable arguments and a proven
abortive unmatched path. Extract or clone only profitable branches, leaving the
original dispatcher intact. Add more general common-prefix and effectful cases
only when their equivalence conditions are represented.

Use a bounded set of specialized entries rather than emitting the full Cartesian
product of union alternatives, argument types, and residual contracts. Measure
code size, compilation cost, and actual eliminated checks/dispatch.

### Metadata and reload

Local specialization can use direct implementation evidence. Cross-module selection
requires exported optimization metadata identifying the entry and its preconditions
or a body representation from which the consumer can generate it. Merely recording
the result union does not authorize choosing a branch.

Calls to implementation-specific branch entries must follow the established
snapshot/dependency policy under reload; the public procedure contract alone does
not promise stable private branch entry names or bodies. Record such dependencies
rather than accidentally converting a live dynamic call into an unjustified
permanent target.

## 2026-09-21: Cross-Module Optimization Is a Core Requirement

vyzo agrees with dispatch-branch specialization and emphasizes that cross-module
optimization is important for separate compilation. Treat it as a core design
requirement, not an optional whole-program optimization feature.

Export sufficient verified optimization information through `.ssxi` for consumers
to discharge contracts, infer types/effects, and select supported specialized or
unchecked entries without requiring provider source. Keep implementation-specific
entry/path evidence distinct from stable public dispatch contracts.

Record dependencies introduced by those optimizations in runtime admission metadata
where relevant to hot-reload safety. A separately compiled caller must not depend
on a private specialization in ways invisible to provider replacement checks.

Whether to export reusable body IR in addition to pre-generated specialized entries
remains open. Metadata size, encapsulation, artifact consistency, and dependency
precision must be evaluated alongside optimization quality.

## 2026-09-21: Ordered Union Alternatives and Overlapping Interfaces

### Correction from vyzo

Satisfaction of one interface does not prove non-satisfaction of another. Union
definition order is important and observable. Preserve that order rather than
normalizing every union into an unordered set of alternatives.

This supersedes the earlier proposal that union declaration order could always
be discarded or sorted. The agreed representation-preserving membership check
still stands: a union check does not itself choose or allocate an interface view.

### Proposed semantic distinction

Distinguish the extensional membership proposition (a value satisfies at least one
alternative) from ordered alternative selection and its evidence. Membership can
be reasoned about as a disjunction without declaring all orderings operationally
equivalent. Keep the ordered representation available for dispatch, specialization,
and contract elaboration where declaration priority applies.

For alternatives A followed by B, a value satisfying both belongs to the union,
but first-match selection chooses A. A B-specialized entry requires proof that A
does not match as well as proof that B does, unless another equivalence argument
justifies the transformation. Positive membership in B alone is insufficient.

An explicit predicate-dispatch body also has its own source order, which must be
preserved. Do not silently rewrite that body to a different order solely because
its admissible input set matches a declared union. If inferred from such a body,
retain its actual path/priority information with the specialized entries.

### Compiler and metadata consequences

- Keep ordered alternatives in the relevant type/contract representation and
  exported metadata; a sorted membership summary is not a substitute.
- Separate membership equivalence/subtyping from equivalence of dispatch behavior.
- Audit flattening, deduplication, and subsumption simplification so they do not
  change selected alternatives or erase evidence needed for branch specialization.
- Preserve negative facts about preceding alternatives on branch-entry proofs.
  Do not infer disjointness merely from distinct interface names.
- Treat order changes as potentially observable in compatibility checks where
  contracts or generated dispatch rely on that order, even if admitted values
  are unchanged.

The exact algebra for combining inferred ordered alternatives from multiple flows
still needs specification. Polarity-based simplification must respect this added
operational information rather than import commutative normalization blindly.

## 2026-09-21: Omitted Return Annotations Request Inference

### Required change

vyzo notes that procedures with argument signatures but no return annotation
currently expand with a return type of `:t`. Change this behavior: an omitted
return annotation requests inference. A programmer wanting the generic usable
result contract `:t` must declare it explicitly.

Preserve three distinct states through expansion and compiler analysis:

- Omitted return annotation: infer result type/shape and applicable guarantees.
- Explicit `:t`: declare a generic usable result contract.
- Explicit `:void`: declare an unspecified/unusable result, not the void atom.

### Proposed implementation implications

Represent omission explicitly rather than encoding it as a type that also has
source-level meaning. Recursive inference may temporarily have unresolved result
variables; that analysis state is not an explicit `:t` or `:void` declaration.

Infer results across all normal exits, accounting for multiple-value shapes,
ordered alternatives where applicable, and abortive paths. Export established
inferred results through `.ssxi` for separate compilation, while retaining the
distinction between declared contracts and implementation-specific facts.

For explicit `:t`, stronger body facts may support justified implementation-specific
optimization without silently changing the declared public result contract. For
omitted results, inferred guarantees used by compiled callers become dependencies
subject to the agreed replacement policy. Provisional REPL inference remains
revisable where no hard or compiled commitment has been established.

When inference remains imprecise, report or represent that lack of evidence according
to the execution context; do not pretend the programmer explicitly declared `:t`.
Ordinary dynamic paths can retain checks, while uses requiring an unproved hard
guarantee may require an annotation or explicit trusted premise.

Audit procedure and method signature parsers, rich-lambda representation, checked
and unchecked entries, interface-derived signatures, bootstrap lowering, and
metadata serialization for premature insertion of a default result type. No
source-level expansion change has been implemented during this discussion.

## 2026-09-21: Proposed Inferred Polymorphism and Recursive Inference

### Next design question

With omitted result annotations requesting inference, specify which inferred
variables are generalized into polymorphic procedure contracts and which remain
tied to shared state. The following is astra's proposal, not an agreed policy.

### Relational results and generalization

Preserve input/output relationships rather than widening every unannotated value
to `:t`. A procedure returning its argument may have an inferred result tied to
the argument's type variable. A genuinely generalized procedure scheme can be
instantiated independently at separate uses without monomorphizing its runtime
implementation.

Generalize only variables not fixed by the surrounding environment or shared
mutable state, and only under sound generalization rules. A procedure can safely
be polymorphic despite some effects, but effects and allocation mean that naive
unrestricted let-generalization is unsafe.

In particular, a closure over a mutable cell must not acquire independently
instantiated types for that same cell at different calls. Nor should the presence
of lambda syntax alone justify generalizing variables tied to captured state.
Explicit generic binders must be verified under corresponding abstract assumptions;
they are not an unchecked escape from these rules.

### Proposed conservative starting point

Infer relationships and permit generalization for verified eligible procedure
definitions, excluding variables connected to mutable/environment-bound state.
Use a conservative value-restriction-style policy for other bindings initially,
then refine it using variance, non-escape, and effect evidence where justified.

Separate three mechanisms: a polymorphic reusable signature, call-site inference
of a particular instantiation, and generation of a specialized executable entry.
The first two do not require the third. Annotations should express intended API
relationships or resolve genuine ambiguity, not duplicate every locally inferred
fact.

### Recursive groups

Analyze mutually recursive procedures together with provisional parameter/result
variables and effect summaries. Initially use monomorphic recursive references
within the group, then generalize eligible variables after solving the group.
Polymorphic recursion needs separate explicit checking support rather than being
assumed to follow from ordinary inference.

An unresolved recursive result is not proof of nonreturn, an explicit `:t`, or an
explicit `:void`. Nonreturn inference requires a sound control-flow argument;
recursive calls alone do not supply one. Apply convergence controls to recursive
types, unions, refinements, and effects without silently discarding distinctions
required by ordered dispatch or safety.

### Metadata and interactive behavior

Export generalized binders and constraints as schemes in `.ssxi`, preserving their
scope and input/output relationships. Do not serialize mutable inference variables
as if they were already generalized type parameters.

Retain the provisional/committed distinction at the REPL. A newly inferred scheme
may evolve during exploration; compiled consumers relying on a particular scheme
need a stable contract or implementation dependency as previously agreed.

Whether implicit generalization applies immediately to all eligible top-level and
local procedure definitions, and the exact first generalization criterion, remain
open. This should be specified before implementing unrestricted inference across
mutable bindings.

## 2026-09-21: Erased Generics and Shared Runtime Specialization

### Agreed direction and proposal

vyzo agrees with automatic generalization for eligible procedure definitions and
explicit generics where useful. vyzo rejects general compile-time monomorphization
because of code bloat and proposes runtime specialization, shared so each concrete
instantiation need not be duplicated across separately compiled callers.

Keep erased generic implementations as the default. Treat runtime specialization
as a demand-driven optimization, not a prerequisite for generic execution. This
does not by itself withdraw the earlier proposal for bounded compile-time
dispatch-branch specialization; distinguish that transformation from cloning a
whole generic implementation for every type argument combination.

### Proposed specialization identity

Cache a specialization using the generic implementation identity/generation and
the relevant normalized type arguments and assumptions. Include receiver layout,
resolved method snapshot, callable identity, or effect/representation information
where the generated specialization actually depends on them. Do not key only by
printed type names or the public procedure name.

The intended sharing guarantee is one active canonical specialization per valid
cache key, not one forever for a type tuple across incompatible implementation
generations. Concurrent requests need coordinated construction/publication, and
recursive requests need handling that does not deadlock or expose unfinished code.

Closures require separate treatment of shared code and captured environments.
Equivalent type instantiations do not justify merging distinct mutable captures.
Share a code template where valid while preserving per-instance closure state.

### Erasure and instantiation evidence

Erased values do not necessarily reveal their generic arguments at runtime. A
vector's representation alone does not identify a trustworthy element type.
Known call-site instantiations may provide compiler-generated descriptors or
witnesses to the specialization mechanism, or the generic checked path may remain
in use. This need not reify a type tag in every container.

Specialization assumptions still require valid evidence or explicit trust. Creating
a cache entry does not establish that an arbitrary dynamic value satisfies its
selected type parameters, and mutation may invalidate content facts independently
of the specialization's code identity.

### Runtime availability and code size

Distinguish runtime selection/instantiation of compiler-generated specializer
factories from runtime native compilation. The former can work in a minimal binary,
as existing method specialization does, without loading the Gerbil interpreter.
Actual runtime code generation would need an explicitly available compilation
service; it must not become an implicit dependency of erased generics.

Runtime caching prevents duplicate work for the same key but does not bound the
number of distinct instantiations. Use profitability controls and bounded or
reclaimable cache policies where appropriate, retaining a generic fallback.
Eviction can allow later regeneration, so "single specialization" should not imply
permanent retention of every instantiation ever observed.

### Separate compilation and reload

Expose generic/specializer identities and supported instantiation information
through metadata so separately compiled callers can share the runtime mechanism.
Changing an implementation or a relevant dispatch snapshot must not reuse an old
entry under a new generation accidentally. Retained old code/snapshots can retain
their compatible specialization entries according to the established reload policy.

Exact cache placement, key representation, factory interface, and policy for native
JIT compilation remain open. No runtime specialization implementation has been
added during this discussion.

## 2026-09-21: Specializer Factories and Profitability

### Agreed mechanism

vyzo specifies that runtime code generation is unnecessary. Use compiler-generated
specializers, following the existing class-specializer approach. Runtime work
instantiates/selects already compiled code and caches or retains the resulting
callable; it does not invoke a compiler to generate native code.

### Required profitability policy

Specialize only when there is a concrete expected benefit after accounting for
lookup, specialization construction, allocation, retention, and invocation costs.
Do not specialize merely because type arguments are available. A one-use trivial
operation should remain on the generic path when specialization provides no net
speedup.

Keep the generic implementation available. Compiler evidence should establish a
plausible optimization opportunity, such as removed repeated checks, eliminated
dispatch, or resolved access paths, before emitting/using a specialization factory.
Execution frequency and expected reuse determine whether that opportunity repays
the setup cost. A single sufficiently expensive invocation may still benefit;
"used once" is not an unconditional prohibition.

### Proposed cost and placement model

Compare expected savings across uses against one-time construction plus recurring
lookup/guard overhead. A specialization that saves work in the body may still lose
if every call performs a more expensive cache lookup.

Prefer preparing and retaining a specialized callable at a verified stable scope,
such as a repeated-callback consumer or an object/interface setup point, then
invoking it directly. Hoist selection only when implementation/type evidence,
effects, allocation behavior, and reload semantics justify it.

Use cheap static heuristics first, with optional profiling or hotness mechanisms
only if their own overhead is worthwhile. No universal invocation threshold is
chosen. Do not add counters or cache probes to every generic call by default.

### Validation

Measure cold construction, warm lookup, retained-callable invocation, allocation,
and code/cache size separately. Include trivial single-use calls as negative
benchmarks alongside repeated dispatch-heavy calls. Correctness tests must also
cover retained specialization lifetimes and reload-compatible dependencies.

Exact profitability heuristics and cache policies remain open. Avoid promising
that a runtime specialization is faster simply because it exists.

## 2026-09-21: Proposed Procedure Identity Rules for Specialization

### Next correctness question

astra proposes making observable procedure identity an explicit constraint on
higher-order specialization. Passing a specialized closure in place of the original
callback can change identity tests, storage/return behavior, and introspection even
when ordinary invocation results are equivalent.

### Original value versus invocation target

Preserve the original checked procedure as the semantic first-class value. Where
proved valid, select a different invocation target for particular calls without
replacing that value in every use. Compiler IR can keep invocation evidence and
specialized entries separate from the SSA value denoting the procedure.

For a consumer that only invokes a callback under verified conditions, direct
substitution of a specialized callable may be valid. A consumer that compares,
publishes, stores, or returns the callback needs more careful treatment. Absence
of mutation, or a non-escape/borrow guarantee, alone does not prove absence of
identity observation.

### Candidate implementation strategies

- Specialize known invocation sites while retaining the original procedure value
  for non-call uses.
- Generate a specialized consumer entry that receives or captures both the
  original value and a compatible optimized invocation target where profitable.
- Substitute the callable outright only when the consumer's verified uses make
  that transformation observationally valid.
- Retain the ordinary checked path when sufficient use information is unavailable.

These are alternatives, not a requirement for a new universal procedure wrapper
representation. A dual-value/target convention would be an internal specialized
entry convention, not an implicit change to every public higher-order API.

### Evidence and costs

Invocation-target selection must remain tied to the original implementation and
the preconditions holding for that invocation. Procedure or environment mutation,
callback retention, and live rebinding cannot silently redirect an optimized call
to stale unrelated code.

Closure environments remain distinct even when code is shared. Extra arguments,
closures, checks, and retention introduced to preserve identity count against
specialization profitability. Do not solve an identity problem by adding overhead
greater than the optimization removes.

### Proposed tests

Test invocation-only consumers, identity comparisons, returning the callback,
storing it for later use, aliases, captured mutable state, and retained callbacks
across reload. Expected equivalence is source-observable behavior, not just equal
results for one immediate invocation.

The exact procedure-introspection guarantees and representation of invocation
evidence remain open; no implementation strategy is selected by this proposal.

## 2026-09-21: Procedure Identity Policy Confirmed

vyzo agrees: preserve semantic procedure values and specialize invocation targets
by default. Substitute a specialized callback value outright only when verified
consumer behavior makes the substitution observationally valid. Unknown consumers
retain the checked path unless sufficient contractual evidence is available.

Account for identity-preservation overhead in profitability decisions. The concrete
IR representation and choice among call-site specialization or specialized consumer
entries remain implementation decisions.

## 2026-09-21: Selective Monomorphization

### Proposed exception from vyzo

Allow selective monomorphization when it produces a highly specialized variant
with a substantial performance benefit. This qualifies the earlier rejection of
general compile-time monomorphization; erased generic implementations remain the
default, and specialization is not automatic for every concrete instantiation.

### Proposed admission criteria

Require a concrete optimization opportunity beyond merely substituting type names:
for example, simplifying an entire loop, removing repeated representation/dispatch
decisions, propagating a known callback through a computation, or exposing profitable
backend operations. Representation-specific transformations remain subject to
Gerbil/Gambit semantics and actual backend capabilities.

Compare the variant with both the generic implementation and a compiler-generated
runtime specialization. Static cloning should justify its additional code size,
compile time, and dependency cost, not merely beat an unnecessarily weak baseline.

Use bounded growth policies per procedure/module and avoid recursively cloning
every reachable generic callee. Retain a generic fallback and share variants across
call sites where their assumptions and calling conventions match. Exact budgets,
heuristics, and optional profile guidance are undecided.

### Separate compilation and semantics

Prefer a reusable provider-emitted variant when available. Consumer-side generation
would require suitable exported body IR or templates and an implementation identity
for deduplication/dependency tracking; that metadata design remains open. Do not
assume a linker will automatically merge semantically equivalent variants.

Preserve observable representations, procedure identity, allocation/control effects,
contracts, and snapshot semantics. Compile-time monomorphization does not by itself
authorize changing public container layout or introducing unchecked assumptions.

Record implementation-specific dependencies for hot-reload admission. A variant may
be tied to an old implementation snapshot rather than the live public binding;
that choice must be explicit and consistent with the established call semantics.

### Validation

Benchmark representative hot workloads and cold/low-use counterexamples. Measure
execution benefit alongside emitted code size, compilation cost, and runtime
specialization alternatives. Static profitability estimates guide generation;
they are not proof of a speedup on every deployment.

## 2026-09-21: Explicit Monomorphization Requests

### Agreed requirement

vyzo agrees with selective monomorphization and requires explicit programmer
requests for it to be supported. Such requests are a first-class facility, not
merely a possible future optimization hint.

Keep erased generics as the default and automatic monomorphization governed by
profitability controls. An explicit request communicates programmer intent to
produce a concrete variant; its exact syntax, scope, and interaction with automatic
growth budgets remain to be specified.

Correctness obligations are unchanged. A request is not a `:-` assertion and does
not prove missing type/effect facts, permit representation changes, or waive
procedure-identity and reload-dependency requirements. Reject unsupported or
unverifiable requests with an actionable diagnostic rather than treating them as
permission for unsafe code.

Decide whether the facility names reusable variants, attaches to definitions, or
marks instantiation sites, and specify how separate compilation supplies any body
IR or templates required to honor the request. No syntax is selected yet.

## 2026-09-21: Semantics and Compiler Before Syntax

vyzo reiterates the priority: semantics and compiler capabilities first; surface
syntax is deferred and is the least important part at this stage. Working names
identify concepts, not a commitment to particular declaration or annotation forms.

Continue by specifying invariants, inference/checking rules, compiler IR and passes,
evidence/metadata, and validation requirements. Do not make syntax selection a
prerequisite for establishing those mechanisms, including explicit monomorphization
requests. Concrete source notation can follow once its semantics are implemented
and understood.

## 2026-09-21: Proposed Analysis IR and Evidence Flow

### Next compiler decision

astra proposes an intraprocedural CFG/SSA analysis representation with explicit
contract obligations and heap/control effects. This develops the earlier SSA
candidate; it is not yet a final IR specification or implementation decision.

### Representation boundaries

Expanded core retains hygienic rich lambda/call shapes and declarative contracts.
An analysis-lowering step makes evaluation order and control flow explicit without
prematurely expanding every obligation into an opaque runtime procedure call.

Use SSA identities for ordinary local values and block parameters (or equivalent
phi nodes) at joins. Model captured mutable bindings as locations unless escape
and mutation analysis proves promotion valid. Mutable object state is not made
immutable merely because its receiver has an SSA identity.

Preserve zero/single/multiple-result shapes, procedure-value identity, lexical
environment locations, tail position, and source origins. Nonlocal continuation
operations can remain operations with explicit control effects rather than forcing
arbitrary first-class continuations into a finite local CFG. Model known local
control edges where possible and invalidate conservatively elsewhere.

### Explicit obligations and operations

Keep type/refinement requirements, checked guards, trusted assumptions, interface
adaptations, rich calls, construction authority, and initialization completion
distinguishable during analysis. The exact instruction set is open.

A requirement is not automatically an established fact. A checked guard creates
evidence on its successful continuation; a `:-` assumption creates explicitly
trusted evidence; inference creates evidence only under its verified premises.
An adaptation may produce a new view with its own representation and effects.

### Evidence scope

Associate facts with value identities, reachable heap state where relevant, and
the control paths on which they hold. Facts about a stable scalar can survive
calls that invalidate facts about mutable slots. Track the necessary dependencies
instead of either forgetting everything at every call or treating all types as
timeless assertions.

At conditional joins, merge reachable normal exits. Record ordered path conditions
for dispatch specialization. Calls apply instantiated effect summaries; unknown
effects invalidate conservatively. An aborting operation has no normal successor,
but its preceding observable effects remain part of the procedure's behavior.

### Proposed analysis/transformation cycle

1. Build initial call, value, control, and obligation information from expanded core.
2. Infer value constraints and provisional interprocedural summaries in dependency
   groups, without assuming unknown behavior is harmless.
3. Propagate flow/refinement/initialization facts and solve applicable obligations.
4. Verify hard interface, constructor, and unsafe-use rules; diagnose obligations
   that require proof or explicit trust rather than a runtime value check.
5. Choose profitable entry/branch/runtime-factory or selective static specialization
   and legal check placement. Reanalyze affected regions or preserve validated
   evidence through each transformation.
6. Lower residual enforceable obligations and rich call conventions to executable
   checked code, then produce backend code and summaries/dependencies.

These are logical responsibilities, not necessarily six single passes. Refinement
and interprocedural inference may require iteration; convergence controls and
invalidation rules must be explicit.

### Interpreter and bootstrap use

The interpreter may omit optional transformations and use simpler checked lowering,
but hard-contract validation and unsafe-operation rules still apply. The expander's
bootstrap compiler remains a smaller executable lowering path, with its supported
trusted bootstrap scope and mandatory semantics specified separately.

An IR verifier should check structural validity, dominance/use consistency, branch
argument/result shapes, and the presence of required evidence at unchecked uses.
It cannot replace semantic tests, but it can catch transformations that silently
drop obligations or use facts outside their valid scope.

The first acceptance case should remain the abortive guard followed by a narrowed
use, then mutation that invalidates the fact, and cross-module calls whose verified
summaries preserve or invalidate it. These exercise the representation before
adding a large specialization engine.

## 2026-09-21: Analysis IR Direction Confirmed

vyzo agrees with the CFG/SSA analysis direction, explicit contract obligations,
scoped evidence, and separate heap/control effects. Use shared semantic analysis
for compiler and interpreter while allowing conservative checked interpretation
without optional optimization.

Begin validation with abortive-guard narrowing, mutation invalidation, and
cross-module effect summaries. Include an IR verifier early. Exact instruction
forms, block-parameter representation, pass scheduling, and convergence mechanisms
remain implementation-design details.

## 2026-09-21: Proposed Abstract State and Heap-Fact Invalidation

### Next design step

astra proposes defining the abstract state before implementing aggressive flow
optimization. Stable value facts, mutable-storage observations, and declared
contracts must not be treated as interchangeable type annotations.

### Fact categories

- Value facts: nominal membership, scalar ranges, callable identity, and result
  shape associated with SSA values or related analysis objects.
- Heap facts: observations about specific slots/elements or container contents,
  associated with abstract object identities and the relevant mutation history.
- Obligations: declared or inferred requirements not yet established at a use.
- Authority/readiness facts: initialization state, initialization-write capability,
  read-only restrictions, and move/borrow obligations where implemented.
- Control facts: normal reachability, branch/path evidence, and continuation effects
  relevant to the lifetime of other facts.

### Loads versus storage

A checked load establishes a type for the loaded value. Later mutation of its
source slot does not retroactively change that value's nominal identity/type,
although it can invalidate facts about mutable contents reachable from the value.
A subsequent load from the source slot needs current evidence or another check.

Do not equate a variable's declared container contract with permanent evidence
about every mutable element. A representation-preserving typed view retains its
required element contract even when an untyped alias has invalidated the evidence
needed to omit checks on the next read.

### Proposed invalidation strategy

Start with abstract allocation/receiver identities, conservative alias sets, and
coarse mutation versions or equivalent kill sets. A known write invalidates facts
about potentially aliased affected storage; unknown effects invalidate the heap
facts they may affect. Keep unrelated stable value facts where justified.

A precise successful write can establish a new slot/element fact if the target is
known well enough for a strong update. Otherwise use a weak update or discard the
old fact. Effects summarized relative to callee arguments are instantiated using
caller alias information.

Completed initialization-only slot bindings retain their fixed-reference/value
contract facts across ordinary calls, but mutable descendants remain subject to
invalidation. Captured mutable locals are modeled as locations unless safely
promoted; their lexical binding identity does not make their contents stable.

### Joins, loops, and concurrency

Join facts across reachable normal predecessors without retaining path-specific
heap evidence unsupported on another incoming path. Loop analysis computes a
conservative fixed point, widening where needed; it must not assume a first-iteration
check remains valid after an invalidating loop-body effect.

Inter-thread mutation is not represented adequately by a sequential local mutation
version alone. Retain per-load checking for externally mutable shared contents
unless synchronization, confinement, immutability, or other valid evidence justifies
stronger facts. Continue to use load-once/check-that-value semantics to avoid
checking one slot value and unsafely consuming a later reload.

### Initial scope

Prefer sound coarse invalidation over a mandatory full memory-SSA or region system.
Refine precision incrementally and test both eliminated checks and checks that
must remain. The exact abstract locations, version representation, alias analysis,
and concurrency evidence model are still open.

## 2026-09-21: Abstract-State Direction Accepted

vyzo accepts the proposed distinction between stable value facts, mutable-storage
facts, and persistent contract obligations. Start with conservative alias-aware
invalidation, preserve justified facts about completed initialization-only slots,
and retain checks for shared mutable contents without adequate stability evidence.

Use paired optimization and invalidation tests. More precise memory/alias analysis
can follow; it is not a prerequisite for the initial sound implementation.

## 2026-09-21: Proposed Solver Convergence and Incomplete Evidence Policy

### Next design question

astra proposes explicit convergence rules for coupled type, effect, refinement,
initialization, and dispatch-contract inference. Analysis must terminate or report
its limits without publishing provisional assumptions as verified guarantees.

### Dependency-driven inference

Construct dependencies between procedure summaries, call obligations, and relevant
flow facts. Analyze acyclic dependencies in order and recursive strongly connected
groups together, using a worklist to revisit information affected by a change.
Avoid rerunning unrelated whole-module analyses after every local refinement.

Each abstract domain needs an explicit ordering and conservative join/widening
policy. Value types, possible effects, guaranteed postconditions, and reachability
do not share one universal notion of more information. In particular, possible
effects accumulate across alternatives while guaranteed facts must hold on every
applicable normal path.

### Provisional information is not proof

Recursive solving can use provisional variables and domain-specific initial states,
but optimizations/admission must consume validated summaries rather than mistake
an initial empty effect approximation for a proved effect-free body. Unknown external
calls remain conservative even when an internal recursive group can be solved.

Likewise, lack of a discovered normal return is not automatically proof that a
procedure never returns. Nonreturn facts require a sound analysis appropriate to
the control model, including continuations and exception handlers.

### Bounded precision

Use finite representations/sharing for recursive types and explicit controls on
union growth, relational refinements, context sensitivity, and specialization.
When precision is reduced, weaken conclusions conservatively: retain fewer proved
facts or broader possible behavior, not stronger unsupported promises.

Keep ordered dispatch structure separate from any coarser membership approximation.
A widening that forgets which alternative applies cannot authorize selecting a
specialized branch based on the lost information.

### Three verification outcomes

Distinguish proved satisfaction, proved incompatibility, and insufficient evidence.
For ordinary enforceable value obligations, insufficient evidence retains runtime
checks. For hard constructor/interface/control guarantees, it requires a diagnostic
and additional annotations/evidence or explicit trusted assertions. For optional
optimization, it means retain the generic/checked path.

Analysis budget exhaustion is insufficient evidence, not proof that source code
violates a contract. Diagnostics should name the unresolved obligation and its
dependencies rather than report a fabricated type mismatch.

### Separate compilation and interpretation

Serialize established summaries and their declared/inferred/trusted status, not
unfinished inference graphs as authoritative guarantees. Revalidate or invalidate
the relevant dependency group when interactive definitions change.

The interpreter can use lower optional precision budgets than optimized compilation
while enforcing the same hard contracts. Greater analysis effort can establish more
proofs; it must not alter the meaning of explicit contracts or admit unsafe code
merely because optimization is enabled.

Concrete domains, widening thresholds, context limits, and worklist scheduling
remain open. Tests should include mutually recursive helpers, callback cycles,
growing unions/refinements, and clean failure on deliberately insufficient evidence.

## 2026-09-21: Optimization Diagnostics and Optional Strictness

### Agreed policy

vyzo accepts conservative incomplete-evidence handling and prefers merely
unoptimized code when an optional optimization cannot be established. Provide
compiler flags to report missed optimizations, plus an additional flag to make
selected failures errors within reasonable, defined bounds.

This concerns optional optimization, not the previously agreed hard admission
requirements. Interface/constructor guarantees and unsafe-use permissions retain
their semantic enforcement regardless of optimization-reporting settings.

### Proposed diagnostic model

Identify a concrete recognized optimization opportunity, the transformation not
performed, and the reason. Candidate categories include residual contract checks,
unresolved dispatch, failed bounds proofs, unavailable cross-module specialization
evidence, and analysis precision limits.

Distinguish inability to prove legality, missing metadata, an unsupported
transformation, budget exhaustion, and a deliberate profitability/code-size refusal.
Do not describe correctly declined unprofitable specialization as a type error.

Report source locations and the relevant requirement/dependency where possible.
Explain actionable remedies without encouraging false assertions or suggesting
that every retained runtime check indicates bad source code.

### Bounded strict mode

Make strictness target documented categories, scopes, or explicitly requested
optimizations. Do not require proving that an entire program is globally optimal,
eliminating every dynamic check, or specializing calls whose costs exceed savings.

Keep informational profitability decisions distinct from promotable proof failures
unless a specific explicit optimization request defines a stronger obligation.
Compilation acceptance under such opt-in strictness may depend on analysis budgets
or available metadata; diagnostics should expose those causes rather than invent
a semantic contract violation.

Flag spellings, category names, suppression controls, and machine-readable output
are deferred. The required capabilities are optional reporting and bounded opt-in
error promotion, with safe checked/generic code generation remaining the default
when only optimization is unavailable.

## 2026-09-21: Proposed Thread-Confinement Guarantee

### Proposal from vyzo

Instead of emphasizing a marker for safely shareable types, support an annotation
that a reference is not shared with other threads. Infer this property automatically
where possible. Concrete source naming and syntax remain deferred.

### Semantic distinction

Use thread confinement as the working concept: other threads cannot access the
relevant object/storage during the interval covered by the guarantee. It is a
property of access and publication, not merely of a type's implementation or the
lexical reference used to reach it.

Confinement does not require a single alias. Several aliases in the same thread
may be valid. It does not imply constness, non-escape from a procedure, or absence
of mutation through callbacks. Conversely, a locally held reference can point to
an object already shared through another alias.

Rust's Send/Sync traits concern transfer/sharing capabilities of types; the proposed
Gerbil guarantee describes the actual confinement of an object or access region.
Do not treat it as simply logical negation of either trait.

### Scope of confinement

Distinguish immediate storage from reachable mutable objects. A thread-confined
vector may contain references to shared objects. Its element locations can be
protected from concurrent writes without granting the same guarantee for mutable
descendants. Relate the assertion to the heap facts actually used by optimization.

The guarantee needs a lifetime/scope: confinement before publication does not
automatically persist after publication. Treat cross-thread publication as an
explicit effect that invalidates or is forbidden by the applicable guarantee,
rather than keeping stale confinement evidence.

### Inference and enforcement candidates

Fresh allocations not published through globals, shared containers, spawned
closures, channels, foreign code, or other cross-thread paths are natural candidates
for inferred confinement. Propagate evidence through verified helpers and internal
cycles when the graph remains confined. Local bindings alone are not proof.

Unknown calls that may publish a reference require conservative treatment. Explicit
confinement contracts need proof of caller eligibility and verification that the
callee preserves the promised confinement interval, unless supplied through the
agreed trusted assertion mechanism. An ordinary runtime type predicate cannot
generally establish that no other thread holds an alias.

Moving one binding does not establish exclusive thread transfer. Safe transfer
would require evidence that conflicting sender access ends, with synchronization
and any ownership/lifetime protocol explicitly accounted for. Such a transfer
facility is a separate design question, not implied by basic confinement.

### Optimization consequence

Confinement removes concurrent interference as a reason to discard facts about
the protected storage. Sequential writes, aliases, callbacks, continuation effects,
and publication still require their ordinary analysis. It does not by itself
justify removing bounds checks, declaring purity, or ignoring synchronization
semantics of existing operations.

Use confinement evidence to complement initialization-only slots and read-only
capabilities, not conflate them. It can make loop/check elimination substantially
more precise without requiring a Rust-style ownership system as the default.

The exact inference scope, contract lifetime, shallow/deep treatment, and interaction
with thread APIs and FFI remain open. This is a proposed capability, not an
implemented or yet fully specified concurrency type system.

## 2026-09-21: Thread Confinement Accepted

vyzo agrees with thread confinement as a distinct inferred and expressible
guarantee, separate from uniqueness and read-only capabilities. Its storage scope,
publication lifetime, and enforcement must be explicit; ordinary unknown/shared
values continue to use conservative checked behavior.

## 2026-09-21: Proposed Callback-Dependent Effect Summaries

### Next design topic

astra proposes representing dependencies on callback effects in procedure summaries.
This avoids forcing higher-order helpers to choose between an unnecessarily strict
fixed callback contract and an unconditional unknown-effect summary.

### Conditional composition

A higher-order procedure has intrinsic effects plus effects induced by invoking
its callback parameters under particular argument/alias relationships. Describe
those relationships in its summary and instantiate them at call sites when the
callback's verified or trusted summary is available.

Distinguish invocation from retention: a helper may invoke a callback immediately,
store it for later, return it, or transfer it to another thread. Latent callback
effects become effects of actual invocation, not automatically effects of merely
passing the value. Retention/publication themselves remain observable effects
and may affect confinement and evidence lifetime.

### Relative footprints and control behavior

For a traversal, a callback may receive an element rather than the container.
Instantiate argument-relative effects accordingly, but also account for captured
aliases to the container or shared state. A helper that makes no direct writes
does not necessarily preserve its input when its callback can mutate it indirectly.

Control effects compose as well. A callback may capture for diagnostics, expose a
resumable continuation, activate a continuation, or abort. The enclosing helper's
summary must preserve the distinctions relevant to constructor admission and
unwind behavior. A helper that may invoke an aborting callback is not necessarily
itself nonreturning if some normal paths do not invoke that callback.

### Checking and separate compilation

Check a generic helper under abstract callback contracts and export its conditional
summary in `.ssxi`. At an importing call, substitute actual callback guarantees,
types, and relevant alias facts before proving obligations or choosing specialization.
An unknown callback conservatively supplies unknown effects unless its declared
contract establishes tighter bounds.

An interface can expose such a relationship as part of its contract. Overrides
must satisfy the relationship for every callback admitted by that contract, not
only for the callback observed while compiling one caller. Implementation-specific
specializations may exploit stronger concrete callback evidence with the usual
dependency and identity rules.

### Bounded initial scope

Start with summaries that refer to named callback parameters and simple invocation
footprints. Infer invocation/retention behavior for direct known helpers before
attempting arbitrary higher-order effect expressions or unbounded context cloning.
Use conservative bounds when relationships cannot be represented precisely.

For optional optimization, unresolved callback effects retain generic checks.
For hard constructor/non-reentry, confinement, or interface promises, the caller
must establish the relevant bound or provide an explicit trusted premise.
No effect-parameter syntax or general effect-polymorphism solver is selected yet.

## 2026-09-21: Callback-Dependent Summary Direction Accepted

vyzo accepts continuing with callback-dependent summaries: describe intrinsic
behavior and dependencies on callback invocation/retention, instantiate known
callback evidence at callers, and preserve the relationships across separate
compilation. Begin with a bounded representation rather than unrestricted effect
expressions.

## 2026-09-21: Proposed Initial Refinement Domain for Bounds Proofs

### Next compiler capability

astra proposes a small recognized refinement domain to implement the vector-loop
check elimination described in the vision. Do not require a general theorem prover
or evaluation of arbitrary programmer predicates during compilation.

### Initial facts

Track relevant numeric representation/type facts, scalar intervals, selected
relations between SSA values, and equalities connecting shape observations such
as a length value to a particular container identity. An inequality against one
vector's length is not evidence about another vector.

At a vector access, discharge the complete primitive preconditions: vector
representation, supported integer/index representation, nonnegative index, and
index strictly below that vector's length. A fixnum annotation alone is not a
bounds proof.

### Guarded loops

For an index starting at zero, a loop guard establishing index < length supplies
the upper bound on the guarded path. Establish nonnegativity inductively and
account for the increment's actual arithmetic semantics. A proof that the next
index remains within the representable range is required before eliminating any
overflow check or changing the arithmetic operation.

Use block parameters and loop invariants to relate successive iterations. Scalar
intervals alone may lose the symbolic relationship to an unknown runtime length;
retain a small relational component or recognized induction rule where justified.

An ordinary vector's fixed length may remain stable through element writes, while
element-type facts do not necessarily survive them. Container identity changes,
captured mutable bindings, or different container kinds require their own rules.

### Predicates and abstract semantics

Describe recognized primitive tests and operations with explicit transfer rules
and safety requirements. Arbitrary predicate contracts remain executable checks
unless verified summaries or trusted assertions provide the necessary information.

Preserve arithmetic distinctions: mathematical integer, checked fixnum, wrapping,
and unsafe operations cannot share one assumed transfer rule. Preserve observable
predicate effects and evaluation order when discharging checks.

### Interaction with general type inference

Use the type solver to establish broad value categories and generic relationships;
use the refinement domain for numeric/shape relations. Exchange facts through
defined interfaces rather than embedding every integer relation into the general
union/type-constructor algebra.

Export useful relational preconditions/postconditions for primitives and procedures
through metadata. At a call, instantiate formal relationships using actual SSA
values and retain only facts supported by the relevant effects and identity evidence.

### First validation cases

Test a guarded vector traversal and nearby counterexamples: negative starting
index, length from another vector, mismatched inclusive bound, unsupported stride,
arithmetic overflow, container reassignment, and element mutation. Check both
runtime behavior and whether the correct bounds/type checks remain or disappear.

Unavailable proof leaves checked access, with the agreed optional optimization
diagnostic/error modes. The exact relational domain, induction recognition, and
widening strategy remain open.

## 2026-09-21: Arithmetic Specialization and Overflow Evidence

### Required capabilities from vyzo

Understand arithmetic operations and specialize generic arithmetic for known
fixnum/flonum arguments where semantics permit. Use unchecked fixnum operations
when no overflow is established. Support explicit programmer constraints/assertions
that operations do not overflow, with syntax deferred.

Use overflow-detecting primitives such as `##fx+?` for known-fixnum fast paths when
overflow cannot be ruled out statically. Vector and homogeneous-vector bounded
increments are an important no-overflow proof case.

### Verified primitive semantics

Vendored Gambit's `##fx+?`, `##fx-?`, and `##fx*?` return a fixnum result on success
and `#f` on overflow; they are not Boolean predicates. Zero is a successful result.
Their operands must already satisfy the primitive's fixnum requirements.

Generic exact arithmetic promotes beyond fixnums in the supported bignum runtime.
Checked `fx+`, `fx-`, and `fx*` instead signal fixnum overflow. Unchecked `##fx`
arithmetic must not be assumed to have wrapping semantics; explicit wrapping
operations are separate.

Vector and homogeneous-vector lengths are declared fixnum results by Gambit and
Gerbil metadata and constructed as fixnums by the runtime. Use this as an explicit
primitive guarantee rather than an informal assumption about available memory.

### Proposed lowering matrix

- Known fixnums and proved/trusted no overflow: unchecked fixnum operation.
- Known fixnums with unresolved overflow, generic arithmetic: detecting primitive
  followed by a semantics-preserving generic/bignum slow path on overflow.
- Known fixnums with unresolved overflow, checked fixnum arithmetic: detecting
  primitive followed by the appropriate checked-overflow failure behavior.
- Known flonums: corresponding flonum operation when it preserves the source
  operation's exact arity, evaluation, and numeric semantics.
- Unknown/mixed numeric cases: retain generic behavior unless a specific verified
  specialization rule applies.

Evaluate operands once, retain the successful detecting result rather than
recomputing the arithmetic, and prevent fallback lowering from recursively
recreating the same specialization. Preserve continuable error-handler behavior
where required by the existing checked arithmetic operation.

### Bounds proof and assertions

For fixnum n equal to a vector length and a guarded index with 0 <= i < n,
the increment satisfies 1 <= i + 1 <= n <= greatest-fixnum. This justifies an
unchecked increment on that path. It does not justify n + 1, arbitrary strides,
or an increment guarded only by i <= n.

Represent no-overflow as an operation/refinement obligation, not an implicit
consequence of fixnum operand types. Explicit trusted assertions can discharge it
under the established trust policy; checked enforcement can retain a detecting
operation. Compound expressions need evidence for relevant intermediate operations,
not merely a final mathematical result that happens to fit.

### Numeric equivalence limits

Do not replace generic division on integer operands with integer quotient merely
because both inputs are fixnums. Do not coerce mixed exact/inexact arithmetic
blindly: Gambit has exactness and rounding behavior, including exact-zero cases,
that differs from uniform flonum conversion. Preserve floating-point grouping,
signed zero, exceptional values, and evaluation order unless a separately defined
explicit policy permits otherwise.

### Existing metadata audit target

Source inspection finds `unchecked:` alternatives for checked fixnum arithmetic
and a known-call optimizer that chooses unchecked entries based on argument-type
checking. This appears able to discard overflow checks without separate range
evidence. Treat it as a priority semantic audit/regression target; no executable
reproduction has been run in this discussion.

Separate operand typing from overflow obligations in the new builtin descriptions.
Add successful/overflow-path result facts for detecting primitives. Source-level
raw primitive permissions remain governed by the agreed unsafe policy; compiler
emission relies on its explicit evidence and provenance.

Test fixnum boundaries, zero results, least-fixnum negation, multiplication overflow,
generic promotion versus checked failure, bounded vector increments, intermediate
overflow, and flonum/mixed arithmetic behavior across compiled and interpreted paths.

## 2026-09-21: Predicate Contracts as Refinement Evidence

### Question from vyzo

Generalize `:~` contracts as a basis for dependent analysis beyond vector bounds
and arithmetic. In particular, `one-of` with alternatives a, b, and c establishes
a symbol with the finite possible values 'a, 'b, and 'c.

### Current source semantics

`core/contract.ss` defines `one-of` as a predicate using `eq?` against quasiquoted
alternatives. With literal symbol alternatives it therefore admits precisely those
symbols. Do not generalize its equality behavior to arbitrary numeric or structural
values without respecting the actual `eq?` and quasiquote semantics.

The same contract-rules section defines fixnum range predicates and `list-of?`.
These provide concrete starting points for recognized refinement descriptions.

### Proposed refinement model

Separate an executable predicate from the logical information established when
its result is accepted or rejected. Describe recognized predicates using resolved
binding identity, argument relationships, effects, and relevant state dependencies.
Preserve this information through contract lowering instead of recognizing only
an incidental macro-expanded lambda shape or textual predicate name.

Useful domains include singleton values and finite enumerations; nominal membership;
nullability/truthiness; numeric intervals and relational bounds; immutable shape
relations; and guarded facts about mutable structures. Distinguish membership
evidence from view adaptation and from permission/ownership capabilities.

For a successful literal-symbol `one-of`, establish both symbol membership and
the finite alternative set. An equality branch can narrow that set; an exhaustive
dispatch can eliminate an unreachable fallback when facts remain valid. Within
the accepted set, recognized predicates may become provably true or false.

The membership summary does not reorder explicit dispatch branches or ordered
type alternatives. Different abstract domains can summarize membership while
preserving the separate operational priority information required by Gerbil.

### Positive and negative evidence

A verified implication from predicate success to a refinement is useful without
requiring a complete equivalence. But failure permits complementary narrowing only
when the predicate's semantics justify it. A function that returns false for some
symbols does not make every false result evidence of non-symbol membership.

Conditional conjunction/disjunction analysis must preserve short-circuit order and
effects. Known truth of an effectful predicate does not by itself authorize removing
its execution. An assertion or proof about its result is separate from proof that
the test has no required observable behavior.

### Dependent and stateful relationships

Contracts may refer to other arguments, returned values, container lengths, or
selected fields. Instantiate those relationships with hygienic binders and actual
value identities at calls. Keep ordinary value dependencies distinct from effects
on state or invocation permissions.

Membership in a table, element contracts of a mutable list, resource state, and
similar observations need state/lifetime dependencies. A successful check is not
a permanent theorem about mutable or externally changing data. Retain checks or
require stability evidence where mutation/concurrency can invalidate the fact.

### Extensibility and limits

Seed analysis with audited primitive/contract summaries and infer useful success,
failure, and result relationships for analyzable user predicates. Export verified
summaries through `.ssxi` with binding/implementation dependencies. Explicit
declarations require verification; `:-` remains the separate trusted escape.

An arbitrary predicate may be recursive, effectful, state-dependent, or otherwise
beyond the recognized reasoning domains. Keep it as an executable contract and
use only established consequences. Do not require a complete decision procedure
for arbitrary Scheme or assume names ending in `?` denote logical predicates.

Start with finite symbol sets, existing nominal/range predicates, and composition
through ordinary branches. Add relational and shape rules incrementally. This is
a practical refinement/dependent-contract system, not a promise of unrestricted
dependent theorem proving.

## 2026-09-21: Boolean Predicate Composition with `?`

### Required capability from vyzo

Understand Boolean combinations in predicate contracts, including the forms
provided by the existing `?` macro. This is part of predicate-contract analysis,
not merely recognition of isolated primitive predicates.

### Existing macro semantics

`core/match.ss` defines `?` with recursive `and`, `or`, and `not` composition,
direct predicate application, and a one-argument form producing a predicate lambda.
It also supports `=>` and `::` forms that invoke continuations or transform values.
Those additional forms are executable composition, not plain Boolean connectives.

Preserve Scheme truth semantics: success means non-`#f`, and `and`/`or` need not
return Boolean atoms. Analyze the actual expanded evaluation, including argument
expressions and short-circuit behavior, rather than assuming every predicate is
pure or every input expression is evaluated exactly once by all macro forms.

### Proposed transfer rules

- For conjunction, analyze each later predicate under the success facts of earlier
  predicates, after applying their effects. Success can establish all still-valid
  conjunct facts; failure joins the possible first-failure paths.
- For disjunction, analyze each later predicate under the preceding failure facts,
  where those facts are justified. Success joins the successful alternatives;
  failure establishes the supported failure facts for every evaluated alternative.
- Negation swaps success/failure continuations. It does not invent a complete type
  complement when the underlying predicate has only a one-way refinement summary.

This is logical negation and control-flow refinement, distinct from positive/negative
polarity in subtype inference. Preserve ordered execution and the path conditions
needed for ordered union/dispatch specialization.

### Higher-order and effectful composition

For `=>`/`::` forms, use the actual calls, value flow, truth result, and callback
summaries. A successful preliminary test is not necessarily the final result of
the composition, and later callbacks can invalidate mutable-state facts.

Known logical truth does not erase required effects. Do not reorder, duplicate,
or remove executable predicate components solely through Boolean identities.
Guard facts about stable values may survive effects that invalidate observations
about mutable storage.

### Implementation approach

Reuse CFG true/false edge analysis and predicate summaries. Optional annotations
on known combinators may preserve useful structure, but soundness must follow the
resolved operations and expanded control flow, not textual macro names alone.

Retain shared conditional structure or conservative summaries instead of eagerly
expanding every Boolean expression into exponential disjunctive normal form.
Precision limits retain checks or report unproved hard obligations under the agreed
analysis policy.

## 2026-09-21: Proposed Correlated Refinements and Result Relations

### Next refinement capability

astra proposes retaining selected relationships between arguments, result values,
and discriminants rather than inferring each value independently. This extends
Boolean predicate composition and addresses the correlation loss identified in
the MLsub research.

### Multiple-value and discriminated results

A procedure may return a success flag and a value, with the flag determining which
value contract holds. Export guarded postconditions relating result positions,
not merely an independent Boolean type and a broad union for the value.

On a caller branch testing the flag, propagate the corresponding refinement to
the related result binding. Preserve zero/single/multiple-result shape information;
relationships between result components do not make multiple values a first-class
container.

Similarly, a symbolic discriminant may determine the type of a payload in a
returned object or pair. Do not normalize alternatives into independent field
unions when that loses the relationship needed for narrowing.

### Conditions and lifetimes

Represent guarded facts with references to hygienic argument/result identities.
Distinguish a result that is itself false from a separate false success flag;
a generic lookup may legitimately return `#f` as stored data.

Correlations among stable SSA results can survive unrelated heap mutation. A
relationship obtained by reading mutable tag/payload fields needs evidence that
those observations remain valid and correspond to the same relevant object state.
Thread confinement alone does not prevent same-thread mutation invalidating it.

Predicate summaries can contribute such guarded relationships on success or
failure, but only with the implications actually established. They are not
automatically logical equivalences or permanent object invariants.

### Proposed bounded representation

Start with simple guarded postconditions: literal/finite-value tests, nominal
membership, equalities to input/result identities, and recognized shape/range
relationships. Reuse shared CFG/formula structure rather than enumerate all
Cartesian products of alternatives.

When joining paths, preserve affordable correlations or conservatively forget
them while retaining valid marginal types. Losing correlation may leave a check;
it must not manufacture an unconditional refinement. Preserve any ordered
selection information separately where dispatch semantics depend on it.

### Separate compilation and call-site use

Serialize verified guarded postconditions in `.ssxi` using normalized binders and
result positions. Instantiate them at direct calls and verified higher-order calls,
then use local branch evidence to discharge checks or select specialized paths.

Contract compatibility must preserve published guarded guarantees relied upon by
compiled callers. An implementation returning the same independent result types
but changing their promised relationship is not necessarily a compatible replacement.

### Initial tests

Use success-flag/value results, finite-symbol/payload alternatives, and dependent
length/result relationships. Include false-valued payloads, overlapping predicate
cases, branch joins that lose precision, and mutable-field invalidation. No general
dependent record or theorem-proving system is required for the initial subset.

## 2026-09-21: Correlated Refinement Direction Accepted

vyzo accepts retaining guarded relationships between inputs, result components,
and discriminants, with state-dependent validity and bounded precision. Preserve
useful correlations through separate compilation and enforce committed relational
guarantees across replacement.

## 2026-09-21: Proposed Shared Refinement Semantics for Pattern Matching

### Next integration point

astra proposes feeding pattern matching into the same CFG/refinement and obligation
machinery as predicate contracts and explicit Boolean dispatch. Avoid separate,
inconsistent rules for facts discovered by a matcher versus an ordinary conditional.

### Pattern evidence

Recognized successful patterns can establish nominal/structural membership,
literal values, shape requirements, and relationships between a scrutinee and
destructured bindings. These facts can justify accesses and refine clause bodies.

Failed patterns contribute only the negative information justified by their
semantics. Preserve clause order and conjunction/disjunction short-circuit behavior.
For overlapping interfaces/classes, failure of one test does not imply arbitrary
disjointness, and success of a later alternative does not bypass earlier clauses.

Nested accesses require the appropriate receiver/shape proof before unchecked
lowering. Bind extracted values once where source semantics require it, and do not
substitute a later mutable-field reload for a previously tested value.

### Guards and extensibility

Guards and user-defined matching operations may have effects, invoke callbacks,
or mutate the scrutinee. Apply their summaries and invalidate affected heap facts
before entering a clause or trying a later alternative. Logical failure does not
undo preceding effects or restore an earlier heap state.

Use resolved operations and verified matching descriptions or analyze expanded
control flow. Do not trust arbitrary pattern macros solely because their surface
syntax resembles a builtin pattern. Preserve expansion extensibility and source
locations for diagnostics.

### Exhaustiveness and reachability

Use finite-value and shape information to identify unreachable clauses and prove
exhaustiveness where possible. A proved impossible failure path may be eliminated;
an unknown case retains normal runtime match failure behavior.

Open nominal hierarchies and dynamic interfaces are not closed enumerations merely
because only some implementations are currently visible. Exhaustiveness must rely
on actual input refinements or a valid closed-world guarantee.

An abortive unmatched path can contribute accepted-input requirements, as in
explicit predicate dispatch. Clause reachability proofs must preserve side effects
that occur before an impossible selection, rather than deleting whole regions
solely from the final branch result.

### Optimization integration

Reuse proved shape/predicate facts to remove redundant contract checks, merge
compatible tests, and support branch-specialized entries. Preserve ordered selection
and contract/adaptation effects. Existing match-specific optimization machinery
should be audited and connected to shared evidence rather than discarded blindly.

Start with builtin literal, nominal, and straightforward destructuring cases, then
extend guard/custom-pattern precision. Test side-effectful failed guards, mutable
scrutinees, correlated payloads, overlapping alternatives, and higher-order matcher
operations alongside simple successful eliminations.

## 2026-09-21: Proposed Closed-Hierarchy Guarantees

### Proposal from vyzo

Support a contract establishing that a class has no subclasses beyond those
visible in a specified scope. This would permit exhaustive checks and use of
struct subtyping as an alternative to algebraic data types. Surface syntax is
deferred; define the closure guarantee and its enforcement first.

### Semantic choices to distinguish

A closed nominal hierarchy restricts which classes may derive from a root, whereas
a scope-local input refinement restricts which concrete alternatives may occur in
that scope. The latter does not prohibit other subclasses elsewhere and cannot
make ordinary root membership sufficient proof of membership in the listed set.

A final class with no subclasses is a special case, not the entire facility.
Closed families can admit a finite set of variants. Decide whether the root itself
is instantiable and whether descendants of listed variants are admitted; direct
subclass closure alone does not automatically enumerate all concrete descendants.

### Proposed checked enforcement

Close the family at an explicit module/declaration-group/scope boundary after
collecting and validating its admitted classes. Persist the family identity,
admitted nominal identities, and closure obligations for separate compilation.
Source visibility alone must not be confused with proof that no other class exists.

Enforce the restriction during subclass/type registration and runtime loading,
including dynamically constructed classes. This is a class-construction obligation,
not merely a check on method binding. Existing descendants must also satisfy the
closure before code can rely on it.

If a local finite-alternative contract is used instead, enforce membership at that
boundary and narrow values there, without globally closing the class hierarchy.
Explicit trusted assertions can supply closure premises under the established
unsafe trust model, but should not be confused with enforced nominal closure.

### Exhaustiveness and overlap

Exhaustiveness covers all values admitted by the closed family, including concrete
root instances if allowed. Ordered matching still applies when class alternatives
overlap through multiple inheritance. Closure does not by itself establish pairwise
disjointness or permit reordering branches.

For algebraic-style variants, closed hierarchies with suitably restricted variant
inheritance can provide the necessary finite universe while retaining Gerbil's
nominal representation and method machinery. A separate tagged runtime encoding
is not required merely to enable exhaustive matching.

### Reload implications

Compiled exhaustiveness and dispatch proofs depend on the admitted family. Adding
or changing variants can invalidate those proofs even without changing any slot
offset. Include closure identity/membership in compatibility metadata and reject
incompatible live changes under the restart policy.

The exact scope of closure, descendant policy, abstract-root support, and relation
to existing class flags require further design. No new syntax or class-registration
implementation has been selected.

## 2026-09-21: Abstract Hierarchy Nodes

### Required capability from vyzo

Allow a base struct, or an intermediate node in a hierarchy, to be declared
abstract: it cannot be directly instantiated. Define the semantic property first;
the declaration syntax remains deferred under the compiler-first policy.

### Proposed semantics

Abstractness is independent of hierarchy closure. An abstract class can have open
or closed descendants; a closed hierarchy may contain both abstract and concrete
nodes. Abstract nodes still provide nominal membership, inherited slots, methods,
and contracts for concrete descendants.

Reject construction whose actual target descriptor is abstract. Invoking a base
initialization helper on an admitted concrete descendant is not direct instantiation
of the abstract base and remains permissible under constructor requirements.

Do not equate non-instantiability with mandatory abstract methods or missing method
implementations. An abstract node may provide complete implementations while still
forbidding direct instances. Abstract-method declarations, if desired, are a separate
feature.

### Enforcement and analysis

Carry abstractness in class/compiler metadata. Safe allocation paths, generated
constructors, reflective construction, and other instance-producing operations
must not bypass it. Report statically known violations at compilation; dynamically
selected abstract targets fail before creating an ordinary usable instance.

Instance predicates for an abstract base still accept appropriate concrete
descendants. Abstractness removes the possibility of a direct base instance, not
the base's role as a supertype or a branch covering descendants.

Exhaustiveness analysis may exclude direct instances of abstract roots/intermediate
nodes, then reason about admitted concrete descendants under the separate closure
guarantee. Abstractness alone does not enumerate an open descendant set.

### Compatibility

Include abstractness in the schema/instantiation contract metadata used by reload
admission. Changing it can invalidate old allocation behavior or exhaustiveness
proofs, even without a layout change. Apply the agreed breaking-change rejection
policy rather than silently changing live class semantics.

Explicit unsafe allocation remains outside the ordinary safety model. Exact
constructor emission and runtime descriptor representation still require design.

## 2026-09-21: Proposed Recursive Type-Constructor Semantics

### Next type-algebra question

astra proposes specifying recursive parametric type constructors, including the
vision's List/Pair relationship, before implementing general type normalization.
Distinguish recursion in the type representation from cycles in runtime object
graphs and from recursive procedure inference.

### Finite type representation

Represent recursive constructors with explicit binders/references or an equivalent
finite shared graph. Instantiation substitutes type arguments without indefinitely
unfolding recursive aliases. Track binder identity hygienically and preserve it
through exported metadata.

Simple alias cycles with no meaningful structural progress must not cause expansion
or inference to diverge. Define admissible recursive forms and guardedness rules;
do not inherit a recursion rule from another calculus without checking its fit for
Gerbil's nominal types, mutable containers, and ordered alternatives.

### Inductive versus cyclic values

The equation List[T] = null-or-Pair[T, List[T]] does not by itself settle whether
the interpretation admits cyclic pair graphs. The intended initial List meaning
should retain ordinary finite proper-list semantics, rather than silently accept
cycles because a recursive type checker revisits the same object/type pair.

Recursive nominal classes can legitimately represent cyclic graphs, as with the
already required cached-interface/self pattern. Do not impose proper-list acyclicity
on every recursively typed object graph. Choose semantics appropriate to each
constructor rather than treating all recursive types as interchangeable.

### Checking and mutation

Separate proving subtype/type-expression relationships from checking an actual
runtime object graph. Cycle detection or memoization appropriate for one task is
not automatically correct for the other.

A successful proper-list/element contract check is not a permanent invariant of
mutable pairs reachable through untyped aliases. Mutation can change an element,
make a tail improper, or introduce a cycle. Use existing effect/confinement evidence
and checked-use rules rather than assume recursive type annotations freeze graphs.

Do not eagerly traverse an entire recursive structure merely to establish a fact
about one safe access when the contract's chosen semantics and available evidence
allow local enforcement. Conversely, a local pair check does not prove that its
tail is a finite proper list.

### Subtyping and normalization

Use guarded recursive comparison with shared obligations and explicit cycle rules.
Respect declared/inferred variance and mutation restrictions; a recursive equation
alone does not make a writable element parameter covariant.

Preserve ordered union selection information where relevant. Avoid repeated
unfolding into exponentially larger syntax, and fall back conservatively when an
optional relation cannot be established within the analysis budget.

### Initial scope

Start with common regular recursive constructors and aliases used for proper lists
and user-defined nominal structures. More general recursive applications that grow
their type arguments, and arbitrary negative recursive equations, require separate
admissibility and termination decisions.

Test empty/proper/improper/cyclic lists, mutually recursive constructors, alias
cycles, parametric instantiation, cross-module binder identity, and mutation that
invalidates a previously established shape. No concrete recursive-type algebra or
runtime checking strategy is selected yet.

## 2026-09-21: Explicit Recursive Edges and Finite List Semantics

### Clarification and candidate notation from vyzo

vyzo proposes a `rec` annotation if explicit recursive edges simplify analysis,
illustrated by this candidate definition for a generalized cycle-admitting list:

`(deftype (List ?t) (U :null (Pair ?t (rec (List ?t)))))`

This is discussion notation, not implemented or syntax-validated source. vyzo
clarifies that the actual name `List` must mean an ordinary finite acyclic proper
list; the generalized cycle-admitting type must have a different name. That name
and final notation remain deferred.

### Agreed semantic distinction

Finite List requires the cdr chain to terminate at the empty list. The generalized
type can also admit cyclic cdr chains while preserving the specified element type
and the pair-or-null structure. Allowing cycles does not automatically admit an
arbitrary non-pair, non-null improper tail.

Finite proper lists are contained in the generalized shape under corresponding
element/capability constraints; the reverse does not hold without additional
acyclicity/termination evidence. Do not silently infer finite-list evidence from
a generalized recursive-shape annotation.

### Proposed interpretation of recursion metadata

An explicit recursive-edge marker can let expansion construct a finite recursive
type graph without eagerly unfolding aliases. Decide separately how the type
declaration specifies inductive finite structure versus cycle-admitting recursive
structure. The presence of a syntactic back-reference alone need not settle that
semantic choice unless the language deliberately defines it to do so.

Productivity/guardedness remains required for supported recursive equations.
For runtime checking, a finite-list contract needs termination/acyclicity evidence;
a cycle-admitting contract can use an appropriately guarded cyclic proof, while
still validating encountered element contracts and respecting predicate effects.

Mutation, concurrency, and contract-check lifetime rules remain unchanged. Explicit
recursive structure is not an ownership or immutability guarantee. The exact
recursive binding rules, admissibility checks, and interpretation of `rec` are
still compiler/type-algebra design questions rather than settled syntax.

## 2026-09-21: Inductive Recursion by Default, Explicit Cyclic Edges

### Agreed general semantics

vyzo extends the distinction beyond lists to arbitrary typed graph structures.
Type recursion implies finite induction by default. `rec` is the semantic marker
distinguishing recursion that permits cycles, not merely an expansion hint.

This settles the preceding question about whether explicit recursive references
carry cyclic meaning: `rec` does. Final surface details remain deferred, but the
distinction must be present in the type algebra and compiler metadata.

### Consequences

Ordinary recursive components must be well-founded. Explicitly cyclic components
may admit finite or cyclic values satisfying their shape and element/slot contracts;
the marker permits cycles rather than requiring every value to contain one.

Sharing is not itself a cycle. Finite acyclic graphs with shared substructures
should remain admissible without `rec` where other contracts permit them. Do not
confuse acyclicity with uniqueness or duplicate a shared object to enforce an
inductive type.

The distinction applies to recursive pair/container constructors and user-defined
typed structures, not only List. A nominal membership predicate alone establishes
the declared structural invariant only where construction/mutation enforcement
or other valid evidence supports that invariant.

### Mixed recursive structure

A type may contain inductive relationships alongside explicitly cyclic ones, such
as forward structure and parent/back references. Preserve which obligations admit
cyclic reasoning rather than treating the entire reachable graph as cyclic merely
because one `rec` marker appears.

Define the scope of cyclic permission and its interaction with mutually recursive
binders before implementing the checker. Least-fixed-point reasoning for inductive
structure and appropriately guarded cyclic/coinductive reasoning are a useful
semantic model, but mixed recursion requires explicit rules; a global visited-set
shortcut is not a sufficient specification.

### Analysis and enforcement

Preserve recursion mode through constructor instantiation, subtype reasoning,
refinements, `.ssxi` serialization, and relevant schema contracts. Do not erase the
distinction when simplifying structurally similar recursive equations.

Mutation that introduces a cycle can invalidate an inductive invariant even while
preserving nominal slot types. Construction and checked-use rules must account for
that, including internal cycles already required for cached interface views.
Such views must not accidentally impose a blanket acyclicity constraint on every
runtime reference; the declared structural relationships determine the obligation.

Validate acyclic sharing, permitted back references, forbidden inductive cycles,
mutually recursive families, and mutation invalidation. Exact mixed-recursion rules
and proof algorithms remain to be specified.

## 2026-09-21: Proposed Read-Only Type Definitions and Builder Publication

### Proposal from vyzo

Allow read-only qualifiers within type definitions so ordinary proper-list types
can carry the access restriction rather than require annotations at every use.
Support builders that mutate private list structure during construction and release
a read-only result. This may reduce the burden imposed by mutable-by-default
representations.

### Access versus stability

Keep the previously agreed distinction: a read-only qualifier restricts access
through the qualified type; it does not alone eliminate pre-existing writable
aliases or make storage globally immutable. Merely wrapping or retyping an arbitrary
mutable list cannot establish lasting acyclicity or element invariants in the face
of external mutation.

Builder-produced results can support stronger evidence when analysis establishes
that the builder-owned structure was not externally published and no usable writer
remains after publication. The result can retain its identity/representation without
a runtime wrapper. Record this stability evidence separately from the consumer's
read-only access contract.

### Recursive qualifier scope

Distinguish a read-only list spine from a transitively read-only reachable graph.
For a proper list, preventing pair-link mutation protects its topology; preventing
car replacement also fixes the element references. The element objects may still
be mutable unless the declared qualifier propagates to them as well.

The already proposed `readonly` means transitive read-only access. Do not silently
weaken it when used on lists. A recursive type can instead qualify the pair nodes
while retaining the intended element permissions, subject to the eventual algebra
for qualifier placement. Syntax and the default List policy remain open.

### Builder ownership and release

A builder may have several internal aliases, such as head and tail pointers, and
still control all writes to its fresh spine. The important guarantee is absence
of surviving writable aliases, not a single-reference representation.

Analyze builder captures, helper calls, publication, failure paths, and continuation
retention. Releasing a result must not leave a callable append closure or saved
continuation able to mutate the published spine. A persistent builder needs an
explicit consumed/sealed generation or another verified protocol; lexical scope
exit alone does not prove all aliases are gone.

Existing shared elements can remain externally mutable when only the spine is
published as stable. Deep stability of all reachable objects requires correspondingly
stronger evidence and must not be inferred from private allocation of the spine.

### Optimization and ordinary dynamic inputs

For a validated finite spine with verified stable publication, retain topology
facts across ordinary calls without repeatedly proving proper-list structure.
Use any additional element-reference/content evidence at its actual scope.

For arbitrary dynamic list inputs, a read-only type can restrict subsequent typed
operations while retaining checks where external aliases may invalidate facts.
Do not require copying every list or changing pair representation merely to provide
a read-only view. If stronger stability is required but unproved, retain enforcement,
require an appropriate boundary protocol, or use an explicit trusted assertion.

This proposal extends read-only access into reusable type constructors. It does
not yet decide whether the default List exposes read-only spine access or deep
read-only element access, nor select the builder release protocol.

## 2026-09-21: Accumulation, Destructive Reversal, and Read-Only Use Regions

### Additional pattern from vyzo

Support list accumulation in a loop followed by `reverse!`. After the completed
list leaves the loop/construction region, an appropriate read-only declaration
can restrict its uses. The compiler should also infer invariance over a use scope
where no relevant mutations occur, rather than requiring a dedicated builder API.

### Proposed flow-sensitive interpretation

Analyze a mutable construction phase, including destructive reversal, followed by
a read-only use region. The last relevant mutation can establish the beginning
of a stable interval; it need not establish permanent global immutability.

Use alias/publication and effect information to establish that no relevant writes
can occur in the interval, not merely absence of syntactically direct mutator calls.
Unknown callbacks, captured aliases, and other-thread access remain subject to the
previously agreed conservative rules. A read-only declaration restricts the
declared view; stronger assumptions use the explicit trust mechanism if unproved.

### Construction and reversal evidence

Recognize fresh-spine accumulation and its invariant: a new pair linked to an
established finite proper tail can preserve finite proper-list shape. Account for
any escaping aliases or intervening mutations before using this as a proof.

Describe `reverse!` by verified requirements, mutation effects, result relationships,
and normal-return guarantees. For supported proper-list use, it reverses spine
links while preserving element references; its returned head must be tracked rather
than assuming the old accumulator head still names the whole list.

Destructive reversal invalidates prior cdr/link observations and any relationships
depending on them. Establish post-reversal shape and alias facts from its summary.
Internal head/tail aliases do not inherently prevent stable later use, but any
surviving write-capable use of them must be accounted for.

### Optimization scope

Infer the stable use interval from liveness, alias, effect, and confinement evidence.
Permit later known mutation to end the interval rather than requiring every object
to become permanently frozen once first used read-only.

Within the justified interval, reuse shape/element-reference facts and eliminate
redundant checks. Mutable contents of element objects remain distinct from the
stability of the list spine. Export stronger postconditions only when the evidence
supports their promised lifetime; a local stable interval is not automatically a
permanent public guarantee.

No runtime wrapper, copying pass, or mandatory builder object is required by this
pattern. The exact inference rules and `reverse!` summary need implementation and
tests, including retained aliases, callbacks, old-head uses, and later mutation.

## 2026-09-21: Stable Read-Only Use Regions Accepted

vyzo agrees with inferring stable read-only intervals after mutable construction,
including accumulation followed by `reverse!`. Infer from actual alias/effect and
control-flow evidence; no dedicated builder object or permanent global freeze is
required. Preserve the distinction between spine stability and mutable descendants.

## 2026-09-21: Proposed Qualifier-Aware Variance

### Next type-algebra question

astra proposes defining variance from the operations permitted by a type/capability,
not from runtime container representation alone. Read-only access can expose a
covariant view of storage whose writable interface remains invariant.

### Read and write requirements

A read-only element interface produces values of its element type, supporting
covariance where the rest of its contract permits it. A write-only operation
consumes values and induces contravariant requirements. An interface that both
reads and writes the same element type generally requires invariance.

For instance, permitting a writable container of a subtype to stand in for a
writable container of a supertype could allow storing a different subtype that
the original reader does not accept. Read-only widening avoids that particular
write path, but does not establish global immutability or eliminate checks needed
because of external aliases.

### Access weakening and evidence

A writable capability can be restricted to read-only access without copying the
underlying object, when the qualifier semantics permit that conversion. Do not
permit ordinary recovery of writable access from the restricted capability.
Explicit trusted assertions remain the separate escape.

Track stable-publication/region evidence separately from the qualified type. A
read-only conversion does not itself prove that a writable alias cannot change
contents. Loss of stability may require checks on reads without changing the
declared read-only access restriction.

### Nested types and recursion

Covariance of a read-only list spine does not make every nested mutable element
type covariant. A list of writable boxes still respects the boxes' own invariant
element parameters. Apply variance composition and qualifier scope consistently
through recursive constructors, interfaces, and procedure signatures.

Infer generic-parameter variance from permitted public operations and verified
constraints where possible. User declarations of variance, if supported, require
validation rather than becoming unchecked assumptions automatically.

### Initialization-only storage

A completed initialization-only field can support covariant read access when no
operation available through that capability can replace it. Retained setter
definitions do not invalidate that reasoning if their use requires distinct
construction authority that completed-instance views do not possess.

Keep under-construction write capabilities separate; widening a read-only completed
view must not manufacture initialization authority or permit later incompatible
stores. Constructor input types and instance-view subtyping are related but not
identical questions.

### Effects and dispatch contracts

Nominal method compatibility must include argument/result variance and effect
requirements. A read-only view cannot simply call a method that requires writable
access without proof that the actual exposed operation is compatible with the
restriction. Inferred method summaries can establish that compatibility where
declarations alone are coarse.

Exact qualifier conversion, variance inference, and recursive-subtyping rules remain
open. Begin conservatively with invariant writable containers and verified read-only
views, testing aliasing and construction-state cases before generalizing further.

## 2026-09-21: Proposed Dynamic-Extent Stability Guarantee

### Question from vyzo

Consider an annotation that not only restricts mutation through a reference during
a dynamic extent, but also establishes that external aliases cannot mutate the
relevant storage during that extent. Would thread confinement suffice?

### Distinction

Thread confinement alone is insufficient. It rules out access by other threads
under its defined scope, but same-thread aliases, callbacks, exception handlers,
or resumed continuations may still write the object. A read-only parameter likewise
restricts that capability, not every alias available to the callee.

The needed guarantee is region/extent stability of a specified heap footprint:
throughout the interval relied upon, no permitted writer can invalidate the stated
facts. Strict nonmutation is one sufficient guarantee; preservation of a specified
invariant can permit compatible writes and is a weaker, distinct guarantee.

### Possible evidence

- Thread confinement combined with a verified no-write effect bound over the
  complete relevant execution, including aliases, callbacks, and handlers.
- Verified exclusive ownership with appropriately restricted temporary access.
- A synchronization protocol that actually excludes relevant writers; merely
  holding an arbitrary lock is not proof that all writers obey it.
- Established immutable storage or stable publication, at the relevant depth.
- An explicit trusted assertion accepting programmer responsibility.

Multiple read aliases can coexist with stability. The property does not require
one physical reference, and shallow storage stability does not imply stability of
all reachable mutable descendants.

### Contract interpretation

A checked/verified extent contract requires the caller to establish protection from
external interference and the callee to respect it across its full effects. Treat
these as obligations to prove or enforce, not something an ordinary object predicate
can certify by inspecting current contents.

An annotation that is explicitly a `:-` trust assertion can supply the premise
directly. Ordinary safe annotation must not silently become such an assertion when
alias or synchronization evidence is missing.

### Control and optimization

Define when the stable interval begins and ends. Continuation escape/re-entry or
cross-thread transfer cannot automatically resurrect a guarantee whose protecting
ownership/lock/confinement conditions have ended. Re-establish the conditions or
reject unsupported control behavior.

Within the established interval, retain the relevant heap facts and eliminate
redundant loads/checks only as their particular conditions permit. Outside it,
discard the stability evidence while retaining any independently valid value or
contract facts.

The semantic guarantee is distinct from `readonly` and thread confinement. Its name,
surface form, footprint specification, and enforcement protocols remain open.

## 2026-09-21: Proposed `exclusive` Dynamic-Extent Capability

### Proposal from vyzo

Use `exclusive` for a contract, including an interface method contract, granting
the callee exclusive ownership/access authority during the call's dynamic extent.
Combine it with read-only access to express a borrow that cannot mutate and cannot
be affected by mutation through outside aliases during that extent.

### Proposed meaning

`exclusive` describes temporary authority over a specified object/storage footprint.
Other aliases may physically exist, but they must not remain independently usable
for conflicting access while that authority is active. It is not a claim that only
one reference exists or a permanent transfer of ownership.

The precise allowance for outside read aliases must be defined. A conservative
initial interpretation excludes outside access to the protected footprint; a more
permissive shared-read protocol can be considered separately rather than silently
weakening the word exclusive.

Read-only restrictions govern what the callee may do with its authority. With
matching footprints, exclusive plus readonly rules out mutation both through the
callee's capabilities and through external aliases. Borrow/non-escape rules govern
retention. Temporary exclusive authority itself must never remain usable after
the extent ends, regardless of whether an ordinary reference can be retained under
some separately specified contract.

### Relation to other capabilities

Distinguish `unique` ownership evidence, `move` transfer, `borrow` retention/lifetime
rules, `readonly` access restrictions, and `exclusive` scoped access authority.
An owner may grant temporary exclusive access without moving the object permanently.
Thread confinement can help establish exclusivity but is not sufficient alone.

Multiple aliases used under the callee's controlled authority need not be forbidden.
Verify their combined effects rather than assuming syntactically distinct parameters
are distinct objects. Footprints for exclusivity and readonly must align before
inferring transitive stability of reachable mutable state.

### Verification obligations

At the call, establish that the caller can grant the promised authority, through
ownership/confinement/effect evidence, an enforced protocol, or explicit trust.
Verify that the implementation respects access and lifetime restrictions throughout
callbacks, handlers, publication, and continuation activity. Interface binding
checks the implementation under these preconditions; it does not prove them for
arbitrary callers.

Unknown aliasing cannot be converted into exclusivity by an ordinary object-type
check. If a hard exclusive contract cannot be established, require additional
evidence/annotation or an explicit `:-` assertion rather than silently accepting it.

Normal and exceptional exit end the scoped authority. Unsupported continuation
capture/re-entry must not reactivate an expired grant. A runtime enforcement design,
if added, must account for those paths rather than merely track normal returns.

### Optimization consequence

A verified exclusive read-only interval permits retaining relevant heap facts
without interference invalidation inside that interval. Predicate effects outside
the protected footprint, allocation, exceptions, and other effects still matter;
the entire call does not become pure merely because one argument is stable.

Exact composition rules, footprint depth, shared-read variants, and syntax remain
open. `exclusive` is the proposed name and semantic capability, not implemented
source syntax.

## 2026-09-21: Proposed Capability Delegation and Alias Compatibility

### Next semantic question

astra proposes explicit rules for delegating scoped capabilities to helper calls
and interface views. Exclusive/readonly/borrow contracts must compose without
requiring inlining every helper or accidentally increasing authority through casts.

### Temporary delegation

A callee holding scoped authority may delegate compatible access to a nested call,
provided the nested lifetime is contained in the original extent. It must not use
conflicting access while that delegated authority is active. The nested call's
return/escape behavior determines whether the delegation can safely end.

Read-only authority cannot become writable, and scoped authority cannot become
permanent merely by passing it through a generic procedure or interface cast.
The ordinary explicit trust escape remains available but must retain its provenance.

Construction authority is likewise object-specific and scoped; delegating a setter
helper does not grant that helper authority to initialize unrelated completed objects.

### Alias compatibility at calls

Check argument relationships as well as each argument's individual contract.
Passing one object through both a protected read-only argument and a separately
writable alias may violate the required stability guarantee even if both nominal
types match. Captured aliases in callback environments can create the same conflict.

Multiple read-only aliases may be compatible within the delegated authority.
Multiple mutable views require either compatible controlled use or a proof of
disjoint affected storage; do not infer disjointness from distinct formal names.

Immediate object identity tests can sometimes establish a needed distinction, but
different roots may share mutable descendants. General deep disjointness cannot
be implemented by a single `eq?` check. Retain conservative proof requirements for
hard guarantees when overlap cannot be established or excluded.

### Views preserve authority and readiness

Interface shells are alternate views of their underlying receivers. Casting to a
second interface must not hide an alias relationship, remove read-only restrictions,
extend a borrow lifetime, or establish completed-instance readiness.

Keep capability/alias evidence attached to the represented receiver and call context,
not merely to a wrapper object's nominal type. A wrapper can outlive a particular
grant only if doing so does not retain the scoped authority or violate a declared
non-escape obligation.

### Summary composition

Export sufficient invocation/retention/alias relationships to verify nested calls
without provider source. Instantiate summaries with actual receiver identities,
footprints, and active authority scopes. Conditional alias requirements may be
useful; exact representation is open.

For unknown helpers, require a suitable verified contract or explicit trusted
premise when scoped hard guarantees are involved. In ordinary code without such
guarantees, fall back to checked operations and conservative effects rather than
imposing an ownership discipline universally.

### Initial scope

Begin with synchronous non-escaping helper calls and clearly identified object
footprints. Defer general lifetime inference, arbitrary shared-read protocols, and
fine-grained region splitting until justified by concrete cases. Test callbacks
that re-enter callers, aliased parameters, interface-view aliases, exceptional
exits, and attempts to retain scoped authority.

## 2026-09-21: Gradual Adoption Is a Governing Requirement

### Agreed programming model

vyzo accepts capability delegation while emphasizing that Gerbil remains gradually
typed. A normal workflow begins with untyped code that compiles and works, then
adds types and stronger constraints incrementally to enable safe, tight optimization.

The design must not impose universal static ownership, effect, or proof obligations
on ordinary unannotated programs. Missing static information normally means checked
dynamic execution, conservative effects, and fewer optimizations, not rejection.

### Boundary with hard guarantees

Require proof/enforcement or explicit trusted premises where code opts into a hard
contract, including strict interface admission, construction restrictions, scoped
exclusive/borrow guarantees, and replacement of bindings with committed compiled
dependencies. The absence of annotations elsewhere must not silently create those
same obligations.

Known source errors remain errors under the language's established semantics, but
failure to infer a precise type/effect for a dynamic operation is not itself a
static contract violation. Optional strict optimization flags remain opt-in and do
not define ordinary compilation acceptance.

### Dynamic dispatch and inference clarification

Visible dynamic calls still contribute constraints for analysis. A call that retains
checked dynamic behavior need not establish strong global effect/ownership guarantees
merely to compile. Commit only guarantees actually required by a declared contract
or relied upon by optimized execution, under the agreed publication policy.

Do not turn provisional inference into accidental mandatory source annotations.
Where enforcement is possible, insert or retain checks/adapters. Where a requested
hard guarantee cannot be enforced by ordinary checks, diagnose that particular
opt-in obligation rather than declaring general untyped programming unsupported.

### Validation requirement

Include an untyped baseline for representative programs and incrementally annotated
variants. Verify preserved successful behavior for truthful compatible annotations,
controlled failures for violated checked contracts, and progressively eliminated
checks as evidence strengthens. Explicit false trusted assertions remain outside
the safe guarantee.

This is a practical gradual-adoption requirement, not yet a claim of a formal
gradual-guarantee theorem for every proposed type/effect feature. In particular,
stricter declared contracts can intentionally reject values previously accepted
by unconstrained dynamic code.

## 2026-09-21: Proven Type Errors in Untyped Code

### Clarification from vyzo

Untyped code is not exempt from static error detection. If the compiler establishes
a type error, reject the code even without explicit type annotations. This revises
any earlier statement suggesting that untyped programs must always be accepted.

Preserve the three-way distinction:

- Proven valid: compile and optimize as justified.
- Insufficient information: retain checked dynamic behavior unless an explicit hard
  guarantee requires stronger evidence.
- Proven type error: reject, regardless of whether the source is annotated.

Do not confuse analysis limits, unknown dynamic values, or failure to discharge an
optional optimization with a proven error. Rejection must follow established type
and control-flow facts, not an assumption that every unknown value violates the
expected contract.

The precise diagnostic policy for errors in unreachable code and deliberately
error-testing expressions remains to be specified. The principle is static
rejection of proved errors, not mandatory proof of every ordinary dynamic operation.

## 2026-09-21: `-strict` Applies to Dynamic Code

### Required compiler policy from vyzo

Provide a `-strict` compiler flag that promotes selected warnings to errors.
Apply it to untyped/dynamic code as well as annotated code, allowing programmers
to require stricter provenance/evidence without first annotating the whole program.

This names the previously discussed bounded strict mode. The set of promoted
warning categories remains to be specified; do not interpret it as rejecting every
unknown type or requiring every optional optimization to succeed.

### Relationship to ordinary compilation

Proven type errors are rejected in every mode. Ordinary insufficient evidence
normally retains checked dynamic execution; under `-strict`, insufficient evidence
in a selected diagnostic category becomes a compilation error. Hard interface,
constructor, unsafe-operation, and committed-replacement guarantees remain enforced
independently of the flag.

Diagnostics should identify the specific warning promoted, its source location,
and the missing evidence or provenance. Distinguish these opt-in failures from
proved semantic incompatibilities and from deliberate profitability decisions.

Strict mode does not manufacture proofs or erase trust provenance. Previously
agreed explicit `:-` assertions and unsafe annotations remain intentional escape
mechanisms; any additional policy for reporting their use must be stated explicitly
rather than silently changing their semantics under `-strict`.

Compiler implementation, category selection, and tests for the flag remain pending.

## 2026-09-21: Proposed Primitive Semantic Catalogue

### Next compiler foundation

astra proposes a shared description of primitive semantics, extending beyond
argument/result types. The compiler, safe interpreter, bootstrap lowering where
applicable, and diagnostics need consistent knowledge of safety obligations,
effects, refinements, and valid unchecked transformations.

### Proposed descriptor contents

Identify a primitive by its resolved binding/backend operation, with applicable
backend/configuration information where semantics differ. Candidate descriptor
components include:

- Accepted call shapes and argument/result types or result shapes.
- Preconditions such as representation, bounds, layout, and no-overflow obligations.
- Effects relative to arguments/state, including callback and continuation behavior.
- Success/failure or normal-return refinements and alias/result relationships.
- Checked, detecting, and unchecked alternatives with their exact selection rules.
- Raw-call safety classification and the provenance of the semantic description.

Descriptors may use operation-specific transfer rules where declarative information
is insufficient, but these rules belong to the audited compiler trust base rather
than arbitrary user code executed during inference.

### Obligations are not optional type refinements

Selecting an unchecked operation requires all relevant primitive obligations,
not merely a subtype match on operands. Arithmetic overflow, vector bounds,
construction-write authority, and valid receiver layout remain explicit.

An alternative may change failure behavior or adapt representation, so relationships
between entries must describe semantic correspondence rather than just name another
symbol. Preserve refinements/effects when moving from checked to detecting or
unchecked forms; do not lose control effects through metadata generation.

### Trust and extensibility

Seed the catalogue with audited Gambit/Gerbil primitive descriptions. Infer ordinary
procedure summaries separately; known summaries do not automatically authorize new
backend intrinsics or raw unsafe operations.

User predicates can supply verified summaries or explicit trusted assertions under
the agreed policy. A name or imported `.ssxi` declaration alone must not silently
elevate an arbitrary operation to a harmless primitive. Compiler-produced metadata
must retain the origin/assumptions relevant to its guarantees.

Unknown raw primitives require the agreed unsafe annotation. Unknown ordinary
procedures remain dynamically callable where checks suffice, with conservative
effects. Distinguish these cases in default and `-strict` diagnostics.

### Bootstrap and minimal-runtime boundaries

Keep the catalogue in compiler/analysis support rather than unconditionally linking
all inference machinery into the minimal runtime. Emit only runtime admission or
enforcement information needed by compiled artifacts and the loader.

The expander's basic lowering path needs enough shared or generated information to
preserve mandatory semantics without depending on the full optimizer. Avoid two
hand-maintained, diverging definitions of which operations are safe or abortive.

### Validation and first scope

Begin with the primitives needed for predicate narrowing, finite symbol sets,
arithmetic/overflow, vector and homogeneous-vector access, mutation, and continuation
effects. Validate descriptors against supported backend semantics and boundary tests.

Test that lowering preserves each operation's failure behavior, result shape,
effects, and source evaluation order. Include cases where operand types are known
but another safety obligation is unresolved. Exact storage format and transfer-rule
interfaces remain open.

## 2026-09-21: Unsafe Form and `not safe` Declaration

### Agreed authorization mechanisms

vyzo accepts the primitive-catalogue direction and requires two ways to authorize
unsafe operations: an explicit scoped form, tentatively named `unsafe!`, and the
existing `(not safe)` declaration within `declare`, granting equivalent permission
throughout its scope.

The form's exact name and grammar remain provisional. The declaration's role as
source-level unsafe authorization is agreed, resolving the earlier question of
whether it should remain merely a backend compilation setting.

### Semantic requirements

Normalize both mechanisms to the same unsafe-permission information for analysis
and lowering. Respect declaration scoping and precedence, including interaction
with `safe` declarations; define the correspondence explicitly across the expander,
compiler, interpreter, and generated Gambit declarations.

Unsafe permission authorizes dangerous or unclassified raw operations. It does not
establish a type, prove an effect bound, or make unknown operations pure,
noncapturing, nonmutating, or nonreturning. Those facts require separate evidence
or explicit trusted assertions.

The permission has lexical/declaration scope, not ambient dynamic authority granted
to arbitrary callees. A safe wrapper may contain an authorized unsafe implementation
without giving its callers permission for unrelated raw operations. Preserve
appropriate provenance through macro expansion and compiler-generated operations.

`-strict` does not silently revoke these explicit escape hatches. Any diagnostic
category auditing their use must be separately specified. The policy for ordinary
checked API calls inside unsafe scope must preserve established declaration semantics
and be audited rather than inferred solely from the new raw-primitive permission.

### Validation

Test nested scopes, declaration precedence, interpreted and expansion-time code,
macro-introduced operations, and safe wrappers containing unsafe internals. Confirm
that permission ends at the intended boundary and that unknown effects remain
conservative. No syntax or compiler implementation has been added yet.

## 2026-09-21: Proposed Macro and Phase Trust Boundaries

### Next semantic issue

astra proposes explicit treatment of trust through macro expansion. Gerbil's
extensible syntax must remain usable without treating all generated code as
compiler-proven or letting expansion-time permission become ambient runtime trust.

### Transformer execution versus emitted code

Separate the authority used to execute a transformer at its phase from the
authority expressed in the runtime or later-phase code it produces. An unsafe
declaration around the transformer's implementation permits its own operations;
it does not automatically authorize every raw primitive appearing in its output.

Analyze expanded output under the relevant use-site and explicitly emitted scope
semantics. A macro can produce an explicit unsafe region or trusted assertion;
those are intentional trust constructs with source provenance, not inferred proofs.
Alternatively it can emit ordinary checked operations and let the compiler prove
and lower them safely.

Trusted library macros may encapsulate unsafe internals just as procedures can.
Their clients need not acquire ambient permission for unrelated operations. Preserve
the expansion chain so diagnostics can identify both the macro source and call site.

### Compiler transformations are a different source

Distinguish programmer/macro-supplied assertions and unsafe regions from unchecked
operations introduced by verified compiler transformations. A syntactic annotation
claiming a proof must not become validated evidence merely because it was emitted
by a macro. Explicit assertions remain accepted under their documented trust
semantics, with that origin retained.

This is semantic provenance, not a sandbox claim against arbitrary malicious or
explicitly unsafe macro code. The system already permits deliberate trust escapes;
the goal is avoiding accidental authority and false claims of independent proof.

### Phase-aware checking

Apply the same distinction to `begin-syntax`, transformer definitions, nested eval,
and compiler metadata execution. An operation's phase determines its binding and
execution context, not whether its safety obligations disappear.

The expander-owned bootstrap compiler and interpreter substitution must preserve
unsafe scopes, assertion origins, and generated-code boundaries. Recursive analysis
or no-expansion wrappers must not silently convert user-generated code into trusted
compiler output.

### Separate compilation and diagnostics

Export enough origin/dependency information for trusted premises that affect public
contracts or optimization summaries. Do not require serializing every source-level
expansion detail, but do not relabel an assumed guarantee as proved when crossing
a module boundary.

In `-strict` and optimization diagnostics, report where evidence is missing or
explicitly trusted rather than blaming only the final expanded primitive. The
default remains the agreed explicit escape policy; auditing trust is not automatic
rejection of all macro-generated or untyped code.

Exact syntax-property representation, scope propagation, and bootstrap support
remain open. Validate safe and unsafe library macros, nested phases, renamed
primitive bindings, and compiler-generated unchecked lowering.

## 2026-09-21: Match Generates Guarded Unchecked Destructuring

### Observation from vyzo and source confirmation

vyzo recalls that match expansion emits raw operators for destructuring after
safety guards. Source inspection confirms this in `core/match.ss`:

- Pair patterns test `pair?` before using `##car` and `##cdr` on the same target.
- Fixed vector patterns test `vector?` and the length before constant-index
  `##vector-ref` accesses.
- Struct patterns test the class predicate before invoking unchecked accessors
  selected from class metadata, rather than directly spelling structure primitives.
- The outer match forms bind scrutinees to fresh identifiers, avoiding repeated
  evaluation of the original expression for these tests and accesses.

Existing `@match` annotations guide match-specific control-flow optimization;
they are not currently a general unsafe permission or proof certificate. The
optimizer records identifier-specific predicate/count facts and simplifies match
blocks. It is not a general verifier of every emitted unchecked operation.

### Required design treatment

Ordinary use of the safe match abstraction must not require callers to opt into
unsafe execution merely because its implementation emits raw operations. Preserve
encapsulation while distinguishing trusted generator authority from actual proof
of the emitted operations' preconditions.

The generated guards provide useful proof structure for the new shared analysis:
verify dominance, operand identity, representation, and bounds at each access.
Do not infer safety merely from a `@match` annotation or the origin in a macro.

### Migration options

One bootstrap-compatible option is explicit internal unsafe authorization in the
audited core implementation, without granting ambient authority to the match body
or unrelated caller expressions. Another long-term option is emitting checked/core
destructuring operations or explicit obligations that the compiler discharges
before choosing unchecked primitives.

The latter aligns with compiler-owned optimization, but no wholesale matcher rewrite
is selected here. Existing guarded generation can be audited and connected to
the shared evidence model incrementally. Do not silently change the agreed policy
for arbitrary programmer-written dangerous raw calls.

### Scope of the proved facts

A pair/vector shape guard proves safe structural access, not arbitrary declared
types for the extracted contents. A class/layout guard likewise must not grant
completed-instance slot invariants to a partial constructor receiver. Nested
destructuring and typed uses need their own supported facts.

Retain tests for same-target guard dominance, vector length/index relationships,
effectful guards, partial receivers, and macro provenance. No match expansion or
optimizer implementation has been changed or executed during this inspection.

## 2026-09-21: Safe Match and Dotted-Access Expansion

### Proposed direction from vyzo

Change match expansion so it emits no unsafe destructuring code by default.
The optimizer should recognize guards and lower safe accesses to unchecked
primitives when justified. Apply the same principle to dotted notation, which
currently selects unchecked accessors according to declaration information.

Move selection/generation of unchecked struct/class accessors and mutators into
compiler lowering, using explicit semantic operations and type/contract evidence
where ordinary checked calls do not retain enough information.

### Recommended representation

The expander resolves patterns and dotted member names hygienically, preserving
member/layout identity, source locations, declared contracts, nullable behavior,
and any explicit programmer trust assumptions. It emits safe operations or rich
core operations with mandatory checked semantics, not raw unchecked access merely
because nominal type information is present.

The compiler proves receiver representation/layout, index/slot validity, and any
value/write-policy requirements before selecting unchecked primitives. A known
slot offset alone is insufficient for an unchecked write to an initialization-only
or typed slot.

### Checked and trusted paths

Preserve explicit `:-` and related established declaration semantics. An asserted
receiver fact can be represented as trusted evidence consumed by the compiler;
moving lowering does not turn an unchecked assertion into a checked cast.
Do not broaden receiver trust into unrelated slot-value, mutation-policy, or effect
guarantees that the assertion does not express.

Keep distinctions such as assumed receiver membership with checked subsequent
operations intact. The exact lowering must reflect the existing contract sigils
and the new capability semantics rather than collapse them into one unsafe bit.

### Interpreter and bootstrap behavior

Without optional optimization, safe expansions retain necessary checks. The
interpreter and expander bootstrap compiler must correctly lower any new core
access operations before the prelude begins emitting them. Neither may erase
mandatory access semantics because it ignores optimization annotations.

Direct use of checked procedures is attractive where it preserves the required
information and semantics. Where richer operations are needed, all lowerers must
understand their enforcement obligations; an ignorable annotation is not sufficient.

### Runtime specialization

Compiler-generated class specializers should use the same access-lowering rules
and evidence model. Runtime layout resolution can satisfy offset/layout obligations,
but must not bypass typed-value checks, construction authority, capability rules,
or partial-receiver readiness requirements.

### Benefits and validation

This reduces unsafe authority embedded in source expansion and centralizes check
elimination in the compiler. Preserve single evaluation, guards and clause order,
nullable handling, interface adaptation, slot contracts, and observable effects.

Compare compiled and interpreted behavior for safe match destructuring, dotted
reads/writes, trusted receivers, invalid receivers/values, initialization-only slots,
partial construction, and specialized access. Optimization diagnostics can identify
remaining checks without making safe unoptimized expansion invalid.

No expander, accessor, or optimizer code has been changed yet. Exact core-operation
design remains open; safe-by-default expansion and compiler-owned unchecked
lowering are the proposed architecture.

## 2026-09-21: Proposed Write-Enforced Invariants Versus View Contracts

### Next semantic distinction

astra proposes distinguishing globally enforced storage invariants from contracts
of particular typed views. This determines which mutable-field type facts can
survive unknown writes and which require checked reads.

### Uniformly enforced slot contracts

For a completed object whose concrete slot contract is established by construction
and preserved by every safe write path, a reader can rely on that contract even
when another permitted operation changes the slot value. It cannot reuse the old
value merely because the new value has the same type.

The guarantee requires enforcement by generated setters, generic/reflective writes,
specialized operations, and relevant loading/construction paths. Explicit unsafe
bypasses and false trusted assertions remain outside the safety model. Class
membership alone cannot grant this completed-instance invariant to a partial object.

Distinguish invalidation of exact-value/alias observations from preservation of
the declared slot type. Unknown writes may discard the former without discarding
the latter when the storage contract genuinely constrains all admitted writes.

### View-specific container contracts

An ordinary pair/vector viewed through a parameterized type does not necessarily
carry a universally enforced runtime element contract. An untyped alias may write
another Scheme value while staying within the underlying container's ordinary
semantics. Its typed view must retain checks or obtain stronger stability evidence.

Do not assume a type annotation has retroactively installed a write barrier on every
alias. Conversely, do not require repeated type checks on globally guarded slots
merely because they are mutable. Represent the origin/enforcement of each invariant.

### Erased generic slots

A generic class slot whose contract depends on an erased type argument is a harder
case than a fixed concrete slot contract. A generic runtime setter cannot enforce
an unknown per-instance argument merely from the shared nominal class descriptor.

Possible designs include instance-associated contract witnesses, retained boundary
or read checks, or verified ownership/use restrictions that establish preservation.
No strategy is selected here. Preserve identity and avoid silently assuming that
erasure supplies runtime knowledge it intentionally omits.

Specialization can exploit a known instantiation, but its code cache does not prove
that every external writer respects that instance's element contract.

### Relational and state-dependent invariants

Independent slot checks do not automatically preserve an invariant relating several
fields or mutable descendants. Updating a length and backing store separately may
expose an inconsistent intermediate state. Such guarantees require an appropriate
update/publication/synchronization protocol or checks at use.

Likewise, a predicate depending on external mutable state is not permanently true
merely because it was checked when a value was stored. Record the actual stability
conditions rather than classify every slot predicate as a timeless invariant.

### Compiler representation and tests

Annotate facts with whether they derive from stable storage policy, a temporary
checked observation, a scoped capability, or an explicit trusted premise. Effects
then invalidate the relevant observations without indiscriminately erasing all
declared type guarantees.

Test type-preserving writes with changed identities, untyped writes through container
aliases, generic-slot writes, reflective setters, partial constructors, and multi-slot
updates. The intended result is precise enforcement, not uniformly moving every
contract to either reads or writes.

## 2026-09-21: Retain Unchecked Slot Procedures Behind Unsafe Authorization

### Revised direction from vyzo

vyzo first considers removing generated unchecked slot accessors/mutators and their
class-type-info fields, then revises that proposal: retain them to preserve systems
programmer control, but require an explicit `unsafe!` wrapper for their use. The
previously agreed whole-scope `(not safe)` declaration supplies equivalent unsafe
authorization.

Retain the relevant metadata needed to identify these procedures; do not proceed
with removal under the earlier suggestion. Audit their generation and uses under
the new policy. No removal or source migration has been performed.

### Ordinary versus explicitly unsafe access

Keep match expansion and ordinary dotted access on the proposed safe semantic
path. The compiler may lower them to unchecked slot operations when it establishes
the required evidence, without requiring a programmer unsafe wrapper.

Explicit source use of generated unchecked procedures is an unsafe interface,
distinct from compiler-proved lowering. Permission and relevant preconditions/effects
must survive renaming, imports, aliases, and higher-order use. Do not let an unsafe
procedure silently become an ordinary checked callable by storing it in a variable.

An explicitly unsafe wrapper can encapsulate low-level operations for callers, but
any claimed safe public contract still depends on its implementation and trusted
premises. Authorization does not establish that the receiver, slot value, lifetime,
or write policy is valid.

### Audit scope

Review generated accessor/mutator metadata and exports, prelude/match/dotted uses,
runtime helpers, specializer generation, compiler optimization metadata, and source
tree clients. Classify each use as safely lowerable from a checked operation,
compiler-generated with evidence, or intentionally unsafe and requiring explicit
authorization.

Verify actual unchecked behavior, especially which receiver/value checks are absent,
and ensure metadata does not imply a checked guarantee that these procedures do
not enforce. Initialization-only policies and partial receivers deserve targeted
tests. The exact policy for taking an unsafe procedure as a first-class value
versus invoking it needs to be specified so authorization cannot be laundered.

Preserving these slot-level escape hatches is separate from retaining unchecked
generic procedure entries used by contract specialization; both have their own
documented obligations and provenance.

## 2026-09-21: Proposed First-Class Unsafe Callable Semantics

### Next design question

astra proposes retaining unsafe-callable information through aliases and higher-order
use. Source authorization cannot be implemented solely by checking the name at a
direct call. The policy for exposing a raw callable remains to be finalized.

### Callable preconditions and authorization

Keep a callable's semantic preconditions, the checks its entry actually performs,
and its source-level unsafe-use status distinct. A generated unchecked accessor
may require a particular receiver layout without validating it. A checked wrapper
can establish that requirement before invoking the accessor.

Renaming or storing the accessor does not change its obligations. Preserve known
unsafe entry identity and requirements in value-flow/callable metadata; an unqualified
`:procedure` fact must not be interpreted as proof that all inputs can be used
without checks.

### Safe higher-order boundaries

A verified consumer can invoke a suitable internal unchecked target when its
callback contract and actual arguments establish the required obligations, under
the previously agreed compiler-generated specialization model.

Explicitly supplying a raw unsafe callback is a programmer trust operation, not
the same as the compiler selecting an unchecked implementation of a checked callback.
Do not silently rewrite the public callback value or erase that distinction.

Where a checked procedure boundary has a complete callable contract, an adapter
may enforce enforceable argument/result obligations while preserving required
identity and effect semantics. It cannot enforce arbitrary nonmutation, nonescape,
or exclusivity merely by wrapping argument/result checks.

### Unsafe exposure and limits

An explicitly unsafe region can deliberately expose an unchecked callable to
dynamic code. The design must document the responsibility for its later use; it
must not claim a soundness guarantee against arbitrary misuse of such exposed
values. Avoid implying that static provenance tracking is a runtime security sandbox.

Ordinary library authors can instead expose a checked wrapper with unsafe internals.
Verify its declared contract under the explicit trusted premises and retain relevant
provenance. Clients then use that public contract without acquiring ambient unsafe
permission for unrelated code.

### Proposed first enforcement scope

Track known unsafe entries through local aliases, imported bindings, and typed
higher-order signatures. Diagnose unauthorized known unsafe use consistently with
the raw primitive policy. Preserve conservative effects for opaque dynamic values
and report missing required evidence where hard guarantees are requested.

Decide explicitly whether obtaining an unsafe callable requires authorization,
whether invoking a known unsafe callable independently requires it, and how this
interacts with an intentionally exported unsafe API. Do not leave these choices
as accidental consequences of optimizer inlining or devirtualization.

Test direct and aliased accesses, callback passing, raw callable return, checked
wrappers, procedure identity, separate compilation, and interpreted code. No
universal runtime taint mechanism or new callable representation is proposed here.

## 2026-09-21: First-Class Unsafe Callable Direction Accepted

vyzo accepts the direction of preserving unsafe entry identity, preconditions, and
enforcement/provenance through first-class use. Keep explicit raw exposure and
known unsafe invocation distinguishable from compiler-proved entry selection,
and support checked public wrappers around authorized unsafe internals.

Detailed authorization rules remain to be specified, including intentionally
exported unsafe APIs; do not infer a universal runtime taint or sandbox requirement.

## 2026-09-21: Proposed Foreign-Code Contract Boundary

### Next trust boundary

astra proposes applying explicit contract/provenance rules to FFI and other opaque
native operations. Gerbil cannot generally infer a foreign implementation's memory,
retention, callback, or control behavior from a C signature alone.

### Foreign descriptions

Separate machine-level calling convention from semantic preconditions, results,
effects, and lifetime obligations. Useful facts include buffer sizes, pointer
validity/ownership, reads/writes, retained arguments, invoked/stored callbacks,
thread interaction, and result relationships.

These descriptions are trusted foreign specifications unless verified by an
additional mechanism. Do not export them as independently proved implementation
facts merely because the FFI declaration compiled successfully. Explicit trust
is permitted under the existing model, with provenance retained.

### Checked wrappers and opaque operations

A safe wrapper can establish enforceable preconditions before entering an authorized
foreign operation and validate results afterward. This can include representation,
range, size, and null checks where the wrapper has enough information.

Such checks cannot establish arbitrary foreign nonmutation, nonretention, or pointer
liveness. Pointer non-nullness alone is not evidence that it designates accessible
storage. Strong guarantees require a known protocol or trusted foreign specification.

For ordinary opaque calls, preserve conservative effects instead of assuming the
function only touches the memory explicitly named by its signature. Unknown foreign
behavior cannot silently satisfy a hard constructor/exclusive/nonreentry contract.

### Callbacks and dynamic extent

A foreign function may invoke a callback synchronously, retain it, or invoke it on
another thread. Those cases impose different lifetime, confinement, reentrancy,
and exception/continuation requirements. Borrowed buffers or scoped authority must
not be treated as live for asynchronous retained callbacks without a separate
ownership/lifetime protocol.

Continuation transfer or exception propagation across native frames must respect
the actual Gambit FFI rules. Do not infer that arbitrary foreign frames support
Gerbil nonlocal control simply because Scheme code can express it.

### Runtime and reload evidence

Include relevant ABI and trusted-contract dependencies when foreign bindings support
compiled optimizations or runtime specialization. Native code replacement must not
silently invalidate those dependencies. Gerbil contract-safe loading is not a claim
that arbitrary native binaries are sandboxed or that their declarations prove their
behavior.

Start with precise trusted descriptions for the runtime primitives and common FFI
patterns actually needed, plus checked wrappers. A universal foreign ownership or
verification system is not a prerequisite for the initial implementation.

No FFI syntax, signature format, or implementation change is selected here; this
proposal defines the evidence boundary needed by the broader safety model.

## 2026-09-21: Practical and Selective FFI Effect Handling

### Correction from vyzo

Do not make FFI code impractical to write or treat every foreign call as destroying
all compiler evidence. Foreign-effect handling requires a selective model and
practical defaults, with additional specifications available where useful.

This qualifies the preceding discussion of conservative opaque calls. Conservative
must mean sound with respect to actual exposure/effect knowledge, not unconditional
loss of every type, value, or heap fact in the caller.

### Proposed evidence preservation

Preserve stable SSA value facts and independent representation/layout guarantees
under the ordinary trusted-runtime assumptions. Invalidate mutable-storage facts
only where argument reachability, previous foreign publication, globals, callbacks,
thread interaction, or unknown capabilities make interference possible.

Account for retained pointers and registered callbacks from earlier calls, not only
the current argument list. A scalar-only foreign signature does not prove purity
or absence of access to previously exposed state. Conversely, unrelated confined
and unexposed storage should not automatically lose evidence when its inaccessibility
to the call is established.

Keep different effect dimensions separate. External I/O or allocation need not
imply mutation of arbitrary Scheme objects; buffer writes need not imply continuation
capture; a known callback can contribute its specific effects rather than forcing
a blanket unknown summary.

### Practical annotation burden

Ordinary FFI declarations and checked wrappers must remain compilable without a
complete manual effect proof. Infer what binding/wrapper structure and established
exposure information justify; use conservative fallback for the rest. Additional
trusted summaries should be concise, reusable across bindings where appropriate,
and required only when the programmer requests guarantees not otherwise available.

Do not require repetitive per-call declarations for a property that belongs to a
foreign binding's established contract. Propagate that contract through aliases,
wrappers, `.ssxi`, and specializations with its trust provenance intact.

For genuinely unconstrained foreign behavior, wider invalidation may be necessary,
especially when arbitrary Scheme callbacks or runtime access are possible. That is
a property of the available capabilities and missing evidence, not of the label
"FFI" alone. Deliberate arbitrary memory corruption remains outside the safety
claim, just as for other explicit unsafe operations.

### Open design work

Define practical default summaries, foreign exposure tracking, callback composition,
and the minimum optional annotation vocabulary using representative bindings.
Test both sound invalidation and preservation of unaffected facts. No claim is
made that C signatures alone determine all effects, or that every foreign call
must be pure to permit surrounding optimization.

## 2026-09-21: Proposed Legality Rules for Contract Motion

### Next optimization question

astra proposes explicit conditions for moving or sharing contract checks, especially
hoisting out of loops. Stable inputs alone do not establish equivalence when a
check may fail, have effects, observe state, or execute only conditionally.

### Separate transformations

Eliminating a proved-redundant check, reusing a prior successful check, and moving
an unresolved check earlier require different evidence. Do not treat all three as
one generic check-elimination rule.

A proved truth result does not justify deleting effects of an arbitrary predicate.
Reusing a prior result requires its observation dependencies to remain valid.
Moving a check requires preserving the conditions under which it executes and
its relevant evaluation/failure context.

### Conditional execution and loops

A body check in a loop that can execute zero times cannot generally be moved
unconditionally before the loop. It would introduce a failure on a path that
previously never performed the operation. A guarded preheader or another proven
equivalent placement may still permit sharing the check across actual iterations.

Distinguish obligations already imposed by an explicit procedure-entry contract
from requirements inferred only for conditional internal uses. The former may
legitimately be checked at entry; the latter must retain their path conditions
unless a stronger public contract is explicitly established.

Within a loop, stable receiver identity does not guarantee stable mutable contents.
Combine loop invariants with effect/alias/confinement or exclusive-region evidence
for the exact facts supporting the check.

### Failure and dynamic context

Preserve ordering relative to observable work and relevant exception handlers,
cleanup regions, dynamic parameters, and continuation boundaries. Moving a failing
check can change which handler sees it or which finalizers execute.

Preserve argument/default evaluation and adapters that allocate or change the
representation. Removing a receiver predicate does not automatically authorize
removing or reordering its associated interface adaptation.

### Read dependencies

Effect descriptions need relevant observations as well as writes. A predicate may
read mutable arguments, native/global state, a dynamic parameter, or other external
state without itself mutating anything. Read-only is not enough to establish that
repeated calls produce the same result.

Record the dependencies needed to reuse a result; invalidate it when those
observations may change. Nonmutation, determinism under fixed dependencies, and
absence of required observable effects are separate properties. Avoid using a
single broad purity label before its exact semantics are defined.

### Proposed initial optimizer scope

Start with recognized effect-free type tests and numeric/shape checks whose inputs,
execution conditions, and supporting evidence are explicit. Add guarded hoisting
and more general predicate summaries incrementally. Retain checks and optionally
report the blocking condition when motion is not established.

Test zero-iteration loops, writes between iterations, effectful predicates, changing
dynamic/native state, nested handlers/finalizers, and representation adapters.
Do not silently change observable failure behavior to obtain an optimization.

## 2026-09-21: Loop Peeling for Conditional Contract Checks

### Proposal from vyzo

Peel or partially unroll a loop, potentially only its first iteration, to expose
a check before the remaining steady-state iterations. This can avoid an invalid
unconditional pre-loop check when the original loop might execute zero times.

### Proposed transformation conditions

Preserve the original entry test. If the loop does not enter, execute neither the
peeled body nor its check. If it enters, perform the first iteration with the
original argument evaluation, check ordering, and relevant dynamic context.

On the normal successor of that iteration, carry established facts into a residual
loop whose redundant checks may be removed. Prove that the tail of the peeled
iteration and each remaining iteration preserve those facts. Peeling does not
make changing operands or mutable contents invariant.

If the first check is itself reached only conditionally, distinguish the residual
paths on which it succeeded from those on which it never ran. Specialize only the
former or retain the check until its obligation is established.

### Semantic obligations

Preserve loop-carried values, mutation and alias relationships, exit behavior,
tail position, multiple values, and handler/finalizer/continuation semantics.
Repeated predicate effects cannot be discarded merely because the first invocation
succeeded; eliminate only enforcement work whose repetition is proven redundant
and observationally removable.

No continuation resumed into the residual loop may inherit evidence that was not
actually established on its path or that has expired through effects/publication.
Use the existing control/evidence model rather than assuming peeling removes
nonlocal-control concerns.

### Profitability

One-iteration peeling is a useful initial candidate, not a blanket requirement.
Estimate savings against duplicated body size, additional control flow, and expected
trip count. Integrate with specialization budgets and retain the unpeeled checked
loop when there is no clear benefit.

Test zero/one/many iterations, first-iteration failure, conditionally reached checks,
mutation after the initial check, early exits, and nonlocal-control paths. No
unrolling implementation or heuristic is selected yet.

## 2026-09-21: Proposed Guarded Loop Versioning

### Complement to peeling

astra proposes guarded loop versioning: emit a specialized loop plus the original
checked/generic loop, selecting the specialized path when a cheap runtime guard
establishes its requirements. This can optimize unannotated dynamic code without
making lack of static proof a compilation failure.

### Guard versus contract failure

An optimization eligibility guard is not necessarily a source contract check.
Guard failure selects ordinary execution; it must not introduce a new exception
where the original code would have succeeded or performed no operation.

Prefer total, effect-free tests with valid operand ordering. Do not run an unsafe
length/access operation before establishing its receiver shape, or use an allocating/
effectful interface adaptation as if it were a freely speculatable predicate.

If the loop may execute zero times, preserve original entry behavior. A pure total
guard may sometimes be harmless before the entry test, but a check capable of
failure or effects requires the previously agreed conditional placement or peeling.

### Evidence on the fast path

The successful guard establishes facts for the specialized loop. Prove that its
body, callbacks, aliases, and concurrent access conditions preserve the required
evidence, or retain individual checks that remain necessary. One initial guard
does not freeze mutable contents.

Guarding scalar representations, fixed shape, or a stable callable identity is
different from validating an entire mutable aggregate. Avoid speculative whole-graph
checks whose cost or stability requirements defeat the optimization.

### Structured fallback

The first implementation need not support general deoptimization or reconstruction
of arbitrary stacks. Choose a version at a safe entry point and keep generic code
available. If a later detecting operation requires fallback, transfer the actual
current loop-carried state without replaying already executed side effects.

Preserve multiple-value exits, tail behavior, exceptions, and continuation semantics.
Do not use an optimization guard as an assertion that justifies unchecked code on
the failure path.

### Profitability and code growth

Compare guard and duplicated-loop costs against expected savings, sharing common
regions where useful. Combine with peeling or branch specialization only when
the resulting code remains within bounded growth policies. Do not version every
generic loop by default.

Both versions are compiled ahead of time; runtime selection does not require code
generation. The interpreter may retain the original checked implementation.
Test dynamic inputs that select each path, zero-length work, overflow fallback,
alias mutation, and correct resumption from any supported mid-loop fallback.

## 2026-09-21: Inference-First Optimization and Minimal Annotations

### Governing goal reaffirmed by vyzo

Inference should make optimized Gerbil practical with minimal, and where possible
no, programmer annotations. Programmers cannot reasonably describe every fact the
compiler can derive from implementation, control flow, and known callees.

Treat annotations as tools for intentional contracts, ambiguity resolution,
otherwise unavailable guarantees, and explicit trust, not as mandatory repetition
of locally inferable information. Infer through helpers and module boundaries,
preserving useful relationships rather than widening them away prematurely.

Combine static inference with profitable guarded specialization, loop peeling,
and versioning when dynamic checks can establish the missing evidence safely.
If the opportunity is unavailable or unprofitable, retain correct generic/checked
code rather than demand annotations merely to satisfy optimization heuristics.

Validate annotation burden as part of the design: compare unannotated programs,
lightly annotated public boundaries, and stronger explicit contracts. Measure the
resulting code and diagnostics, not only whether fully annotated examples optimize.
Do not weaken hard guarantees or confuse lack of annotations with permission for
unsafe assumptions in pursuit of this goal.

## 2026-09-21: Proposed Deferred Member Resolution

### Frontend implication of inference-first design

astra proposes examining whether type-dependent member resolution can be deferred
when expansion lacks a receiver type. Limited expander inference remains useful,
but requiring a complete nominal receiver type before emitting any member operation
could force annotations solely because the richer compiler analysis runs later.

### Separate binding from type-dependent lowering

Resolve the receiver's lexical binding and the source operation's syntactic meaning
during expansion. Preserve member identity/name, access kind, source location,
contracts, and any available type evidence in a rich core operation.

Resolve known cases early if useful. For an operation whose member-access intent is
already established but whose receiver type is unknown, allow compiler inference
to determine the member contract/layout or dispatch path later, without re-expanding
arbitrary source syntax or changing hygiene.

Do not reinterpret arbitrary dotted identifiers as object access merely because
late inference finds a plausible receiver. Existing binding/name-resolution rules
and explicit syntactic intent must be specified and preserved. The handling of
ambiguous identifiers remains a frontend design question.

### Compiler cases

- A known nominal receiver can resolve directly to safe slot/method operations and
  then lower further as evidence permits.
- An ordered union may require narrowing or verified guarded dispatch, preserving
  alternative priority and member contract compatibility.
- An unknown receiver can use a checked dynamic operation only when the language
  defines an unambiguous meaning for that access kind. Unknown type is not permission
  to invent structural field/method semantics.
- A proved invalid member access is an error; unresolved hard requirements may
  need an annotation, while ordinary dynamic operations retain checked behavior.

### Shared lowering and boundaries

The interpreter can lower supported unresolved operations to checked dynamic
behavior; the compiler can use stronger inference for static resolution. The
expander bootstrap path must understand the selected core forms before they are
emitted. Do not leave a rich operation as ignorable metadata.

Interface adaptation, partial-receiver readiness, read-only/exclusive permissions,
slot write policies, and explicit trust remain distinct obligations regardless of
when member resolution occurs. Deferred resolution must not bypass them.

### Evaluation target

Use locals inferred from known constructors, procedure returns, multiple values,
and branch narrowing to measure how many annotations are needed purely to unlock
dotted notation. Compare limited expander inference with deferred compiler resolution
before choosing the final division of work. This is an architectural proposal,
not a change to current source-name interpretation or an agreed dynamic fallback.

## 2026-09-21: Expander Inference Limited to Recorded Types

### Agreed boundary from vyzo

The expander should perform only basic inference based on recorded binding types.
It needs the type of a reference and the result type of a call from the known
callable signature. This is metadata lookup/propagation, not duplication of the
compiler's richer inference work.

Propagate available results into local bindings and preserve hygienic identities.
When the needed metadata is absent, retain an unknown/unresolved state rather than
analyzing arbitrary procedure bodies, running a flow/effect solver, or synthesizing
an explicit `:t` declaration.

Keep recursive constraint solving, branch refinement, effect/alias analysis,
contract verification, specialization, and optimization in compiler facilities.
Imported and compiler-established signatures can supply richer recorded results
without requiring the expander to rediscover them.

This fixes the intended expander/compiler division. The preceding deferred-member
proposal remains a possible representation question, not a requirement to add
complex expander inference or new dynamic dotted-access semantics.

## 2026-09-21: Explicit Fallback for Expansion-Time Type Information

vyzo specifies the fallback when recorded binding/signature information is
insufficient for expansion-time member access: the programmer supplies a type
annotation or a `using` form.

Do not require deferred member resolution or invent dynamic dotted-access semantics
to eliminate this annotation need. The preceding deferred-resolution proposal is
not part of the agreed initial design. Keep expander inference deliberately simple;
compiler inference remains responsible for richer reasoning and optimization.

Diagnostics should identify the receiver whose expansion-time type is unavailable
and suggest an annotation or `using`, rather than imply a proved runtime type error.

## 2026-09-21: Binding Types in `.ssi` and Full Knowledge in `.ssxi`

### Metadata direction from vyzo

`.ssi` can record types for bindings, but that facility is not currently used for
this purpose; the existing generated information focuses on macros. Extend `.ssi`
generation to record typed binding information for the expander's basic lookup
and call-result propagation.

`.ssxi` should record everything known and needed by compiler consumers, including
the richer inferred types, contracts, effects, refinements, relationships, entry
information, and specialization/dependency evidence developed in this discussion.

### Layered consumption

The expander reads the `.ssi` binding-type view without importing the optimizer
or evaluating `.ssxi` merely to determine a reference or call result type. Keep
the type representation needed for this view available at the expander layer.

The compiler consumes `.ssxi` for full separate-compilation analysis and optimization.
Generate both from consistent established information rather than maintain two
independent interpretations of a signature. Preserve phase-specific binding identity,
generic binders, declared-versus-inferred information, and omitted-result semantics.

### Evidence scope and completeness

Full compiler metadata may include conditional facts and implementation-specific
guarantees, but must retain their conditions, validity scope, and proof/trust origin.
Do not export a local path observation as an unconditional public promise merely
to maximize recorded information.

Keep stable public dispatch contracts distinct from stronger implementation facts
and available optimization entries. Existing source visibility/export rules still
govern how consumers can refer to runtime entries; metadata does not grant access
to an otherwise unavailable callable automatically.

### Compilation and artifact consistency

Arrange emission so compiler-established binding/result types can reach `.ssi`
after inference, while macro and phase metadata needed during compilation remains
available at the appropriate time. Audit current emission ordering rather than
assuming a new early inference pass in the expander.

Associate `.ssi`, `.ssxi`, native artifacts, and runtime admission metadata with
compatible compilation generations. Stale binding types must not guide expansion
against a different implementation unnoticed. Exact generation validation and
serialization formats remain to be designed.

An inferred result not yet available while expanding the current source does not
justify recursive compiler invocation from the expander. The agreed annotation or
`using` fallback still applies. Imported compiled modules can expose the established
result directly through their `.ssi` bindings.

No metadata generator has been changed yet; this records the required architecture.

## 2026-09-21: Proposed Shared Type Descriptions and Stable Identity

### Next representation question

astra proposes a common semantic type-description layer used by metadata producers
and consumers, without exposing compiler inference state to the expander or loading
the full optimizer into the minimal runtime.

### Description versus solver state

Represent established nominal types, generic binders/applications, ordered unions,
qualifiers, recursive modes, callable contracts, and result shapes independently
of mutable solver variables, worklists, CFG nodes, and temporary proof caches.

The expander consumes enough of this representation for binding/reference and call
result lookup. Compiler analyses attach richer constraints/evidence and perform
subtyping/refinement solving. Runtime admission consumes the relevant serialized
contracts and identities, not arbitrary optimizer objects.

Share representation semantics and encoding rules rather than require every
consumer to implement every inference operation. Layer modules to avoid an
expander-to-compiler dependency or unnecessary runtime linkage.

### Identity and binders

Nominal type identity must not be reduced to a printed class name. Use stable
module/type identities with the relevant phase and generation/schema relationships.
Keep class identity distinct from artifact path and implementation identity under
the already agreed reload model.

Generic and recursive binders need scope-preserving serialization. Normalize alpha
renaming so changing a local type-variable or formal-argument spelling does not
create a false contract change. Preserve externally meaningful keyword names and
ordered alternatives.

References in dependent predicates and postconditions must resolve to the intended
formal/result identities. Arbitrary predicate bindings also carry implementation
or stable-contract dependencies; printing the same predicate name is not evidence
of identical behavior after redefinition.

### Normalization and comparison

Use only established Gerbil algebraic equivalences. Preserve ordered union priority,
inductive-versus-`rec` distinctions, qualifier scope, result arity, and conditional
relationships. Do not flatten these distinctions merely to obtain smaller hashes.

Canonicalization can handle obvious representational differences, but complete
semantic equivalence is not assumed decidable. A matching digest can identify a
known canonical description; a mismatch may require structured comparison, and
insufficient compatibility proof must follow the agreed fail-closed policy for
protected reloads.

### Metadata structure and diagnostics

Use finite shared descriptions for recursive types and repeated subcontracts.
Retain source/contract origins sufficient to explain failed checks without making
absolute source paths part of semantic type identity.

Version the encoding and validate required fields/features. Missing or unsupported
guarantee information must not be interpreted as absence of obligations or harmless
effects. Define conservative handling or rejection according to the consumer's
role rather than silently misreading another schema version.

### Initial implementation target

Specify round-trip behavior and equality for representative descriptors before
building elaborate solvers: nominal references, a generic procedure with correlated
results, ordered interface unions, inductive/cyclic recursive structures, and
qualified container views. Test cross-module imports, alpha renaming, redefinition,
and stale artifact detection.

Exact package names, record layouts, binary/text encoding, and hashing algorithms
remain open. The goal is one consistent semantic vocabulary, not one monolithic
component required by every runtime binary.

## 2026-09-21: Shared Vocabulary and Compiler-Independent Foundations

### Agreed architecture

vyzo concurs that a shared semantic vocabulary is the right solution. Neither the
runtime nor the expander may depend on compiler code; such dependencies would
create initialization and bootstrap cycles.

Place the descriptions and required encoding/identity facilities in
compiler-independent modules. Layer compiler inference, proof construction, and
optimization above that vocabulary. The expander performs its agreed basic recorded
type lookup without importing the compiler, and runtime admission consumes the
necessary contracts without loading optimizer machinery.

The expander-owned bootstrap lowering service remains distinct from the higher-level
compiler package. The interpreter can depend on compiler facilities and install
its service through parameterization, without introducing reverse imports into
the runtime or expander.

Audit static imports and dynamic initialization paths alike. Moving records into
a shared module is insufficient if decoding or comparing them recursively loads
compiler modules. Exact foundational module boundaries remain to be specified.

## 2026-09-21: Proposed Runtime Conformance Without Inference

### Next architectural consequence

astra proposes separating compiler proof/inference from runtime checking of
established contracts. Safe binding and loader admission must not require invoking
the compiler or analyzing procedure bodies in a minimal runtime binary.

### Shared checking layer

Provide compiler-independent operations over the shared vocabulary for identities,
schema fingerprints, call shapes, and supported structural contract compatibility.
The runtime checks candidate guarantees against committed requirements using these
operations and compiler-produced or explicitly trusted evidence.

This layer implements defined contract relations, not recursive body inference,
CFG construction, optimizer passes, or arbitrary predicate execution. It must not
load compiler modules as a fallback when comparison becomes difficult.

### Established conformance evidence

Compilation can record that a particular implementation satisfies a particular
normalized interface/dispatch contract, with artifact identity and relevant
dependencies. Runtime installation verifies that those identities, dependencies,
and contract generations match the actual target being installed.

Such evidence is not a proof that arbitrary native bytes behave correctly merely
because a sidecar claims it. It is part of the trusted compiler/artifact model,
with explicit programmer assumptions preserved. No mandatory cryptographic proof
certificate or bytecode-verification system is implied.

### Compatibility cases

An implementation already established against the same contract can use its
matching conformance record. Straightforward compatible differences may be checked
using shared structural relations. More complex refinement/effect entailments
need suitable established evidence rather than ad hoc runtime theorem proving.

If the runtime lacks enough evidence to admit a protected replacement, fail closed.
Recompiling with the required contract or preparing compatible metadata is a
legitimate remedy; a minimal runtime need not bootstrap an inference engine to
repair missing information.

Ordinary dynamic execution with no such hard admission requirement retains its
checked behavior. Keep runtime argument checks distinct from implementation
conformance checks: a guard on one invocation does not certify nonmutation or
non-escape of an arbitrary procedure body.

### Dynamic and interpreted definitions

When available, the interpreter/compiler can analyze a new definition and produce
the evidence consumed by the same binding interface. A compiled artifact supplies
equivalent established metadata ahead of time. Explicit trusted installation
remains possible under the agreed unsafe policy, with its trust origin recorded.

This gives one runtime admission protocol without requiring one runtime inference
engine. The exact evidence record, supported relation subset, and dependency
validation mechanism remain open.

## 2026-09-21: Fast Runtime Loader Verification

### Required performance constraint from vyzo

Runtime loader verification must be fast and must not make module loading slow.
Keep inference, expensive normalization, and complex entailment out of the loading
critical path. Preserve fail-closed semantics rather than skipping checks for speed.

### Proposed fast path

Generate normalized contract/schema identities and pre-established conformance
records at compilation. At load time, use compact manifest data and indexed
lookups to match the candidate against committed requirements and dependency
generations. Reuse validated immutable descriptions instead of rebuilding type
graphs or scanning every loaded module on each admission.

Distinguish artifact integrity/pairing validation from contract compatibility so
unchanged work can be reused under a sound cache policy. Do not assume a matching
name or unchecked hash alone establishes artifact correspondence or conformance.

Cache compatibility results using all relevant contract, schema, implementation,
and dependency identities. Rebinding or contract-generation changes must invalidate
affected entries or produce different keys. Avoid broad cache flushing when precise
dependency tracking suffices.

### Slow cases and diagnostics

Allow bounded structured comparison where necessary, but prefer producer-generated
evidence for complex relationships. Missing adequate evidence can fail admission
with a recompile/restart diagnostic rather than invoke compiler analysis at runtime.
Do not make diagnostics eagerly reconstruct detailed source/type histories on the
successful fast path.

### Measurement

Benchmark cold loads, cached loads, compatible replacements, rejection paths,
large manifests, and many already loaded modules. Measure metadata I/O/decoding,
artifact validation, registry lookup, compatibility work, and initialization
separately. Set concrete budgets after measurement; no latency target or algorithmic
complexity guarantee has been established yet.

## 2026-09-21: Proposed First End-to-End Compiler Milestone

### Purpose

astra proposes validating the shared vocabulary, analysis IR, evidence propagation,
and executable lowering together on a narrow subset before implementing the full
type algebra or specialization system. This is an implementation-outline proposal,
not authorization to begin source changes during the discussion.

### Initial behavior

Compile ordinary and annotated procedures containing recognized type predicates,
conditionals, sequences, local bindings, and direct primitive calls. A proved
abortive failure branch should establish the surviving predicate facts for later
operations. Emit unchecked access only when its obligations hold; otherwise retain
the checked operation or reject a proved type error as appropriate.

Use explicit nonreturn evidence rather than assuming every `raise` is abortive.
Preserve evaluation order, multiple-value shapes, tail position, and source origins
through the initial IR, even if early optimizations target only simple cases.

### Foundation scope

- A compiler-independent descriptor subset with nominal types, callable/result
  information, primitive obligations, and proof/trust origin.
- An intraprocedural CFG/SSA subset with explicit guards, calls, and normal successors.
- Scoped fact propagation and conservative handling of mutable locations/effects.
- An IR verifier for structural validity and required evidence at unchecked uses.
- Lowering that preserves executable checked behavior without optional optimization.
- `.ssi` binding-type and `.ssxi` summary round trips for the supported subset.

The first slice does not require general recursive-type solving, arbitrary dependent
predicates, ownership inference, or aggressive cloning. Do not silently claim those
features are supported because their descriptor tags already exist.

### Validation matrix

Test the same behavior with and without source annotations, and with optional
optimization disabled/enabled. Compare behavior and separately inspect generated
code for the intended check removal; successful execution alone does not prove
the optimization occurred.

Include guarded valid access, unknown input retaining checks, proved incompatible
input rejection, mutable-binding changes invalidating prior facts, recognized
predicate composition, and effectful predicates whose execution must remain.

Repeat relevant cases across a module boundary using emitted metadata rather than
provider source. Test absent/stale metadata and explicit trusted assumptions without
misclassifying them as independent proofs.

### Bootstrap and rollout gate

Implement this slice using capabilities available in the current accepted bootstrap.
Preserve the expander's working default lowering and expansion-time evaluation.
Validate the newly built compiler and a self-hosted rebuild before generating the
next bootstrap for subsequent phases.

Keep source-tree annotation migration out of this milestone. Add narrowly scoped
tests and necessary compiler/prelude integration, not broad application rewrites.

### Follow-on expansion

Once the slice is established, add richer lambda lowering, finite-value/ordered-union
refinements, arithmetic overflow/bounds reasoning, inferred interprocedural effects,
and interface conformance in dependency-driven increments. Runtime admission and
loader integration should consume established descriptors/evidence rather than
require every optimizer feature to be complete first.

Exact pass interfaces, file boundaries, supported first primitives, and baseline
test commands require a concrete implementation plan and repository inspection
before coding.

## 2026-09-21: Stepwise Revalidation and Abortive-Raise Evidence

### Agreed implementation discipline

vyzo agrees with stepwise implementation and architecture revalidation at every
step. Use the abort annotation emitted for abortive raises as the nonreturn
evidence in the initial flow-analysis milestone; ordinary continuable `raise`
must not be classified the same way.

vyzo notes an intended termination fallback if an abortive handler returns.
Source inspection of this checkout found a discrepancy that must be resolved
before treating the current expansion as runtime-enforced nonreturn.

### Current checkout findings

- `core/contract.ss:373-379` defines `abort!` as an `@abort` annotation around the
  expression followed by `(void)`, not thread termination.
- `std/error.ss` contextual raisers use that macro around `raise`.
- `runtime/error.ss:37-47` ultimately invokes Gambit's ordinary `##raise`, whose
  handler can return.
- Gambit's `macro-abort` uses a noncontinuable-exception/re-abort path if its handler
  returns, distinct from the Gerbil annotation and from direct thread termination.
- Handler-return termination fallbacks do exist in `runtime/thread.ss` lock handling
  and `std/sync/rwlock.ss`, but those paths are not the raising macro above.

These are source-inspection findings; no executable reproduction or fix was
performed. The intended design and current emitted fallback must not be conflated.

### Milestone implication

Preserve the distinction between an explicit trusted nonreturn assertion and a
runtime-enforced abortive operation. Before relying on abortive-raise expansion
as independently enforced evidence, ensure its implementation cannot fall through
when a handler returns. Include that case in interpreted and compiled validation,
alongside ordinary handler escape and continuable exceptions.

Verify the chosen termination/noncontinuation mechanism's cleanup and thread
semantics rather than assuming every nonreturning operation unwinds identically.
The existing annotation is a useful IR signal; its runtime foundation requires
this audit item to be addressed during implementation.

## 2026-09-21: Proposed Exception-Aware Refinement Boundaries

### Next control-flow obligation

astra proposes explicitly distinguishing nonreturn at a particular call from normal
completion of an enclosing exception/catcher construct. An abortive operation may
have no normal successor while a handler transfers to an enclosing catcher that
returns a fallback value.

### Guard facts and handlers

A successful guard establishes facts on its success continuation. If a failed
guard escapes to a handler that rejoins outside the guarded region, that handler
path does not inherit the success facts. Join the actual returning paths at the
enclosing continuation rather than carrying facts through an exception boundary
merely because the original raising call was marked abortive.

Handler effects may mutate locations relevant to prior observations. Apply the
same alias/effect invalidation as for ordinary callbacks, including when a
continuable handler resumes execution. Stable value facts and mutable-storage
facts remain distinct.

### Summary information

Describe possible exception signaling and relevant handler/catcher behavior
separately from normal-return information. A helper that calls a nonreturning
operation need not itself be nonreturning if it catches the transfer and completes.

Normal-return postconditions apply only after the invocation completes through
paths for which they were established. Cleanup/lifetime obligations on exceptional
exit may require separate information; do not infer them from ordinary result
postconditions.

### Initial IR treatment

Recognize common runtime control combinators and represent their known handler
effects/joins, or conservatively retain the appropriate uncertainty. Arbitrary
first-class continuation targets need not be enumerated as local CFG edges, but
their possible re-entry and state effects cannot be ignored.

Begin with correct conservative handling rather than requiring full exception
effect polymorphism. Do not optimize across an unsupported control boundary by
pretending it is an ordinary call with no relevant effects.

### Contract failure integrity

Checked contracts must not grant their success assumptions after a failure path
merely because an exception handler returned. Abortive contract-failure operations
need the agreed enforced nonreturn behavior, or an explicit alternative recovery
protocol that re-establishes the required invariant before resuming.

Do not change ordinary continuable exception semantics globally to solve contract
enforcement. Maintain the distinction between checked contract failure and APIs
whose documented behavior permits handler resumption.

### Validation cases

Test a guard followed by narrowed use, the same guard inside a catcher returning
a fallback, handlers mutating captured bindings/storage, continuable handlers,
cleanup effects, and constructor authority on exceptional exit. Validate compiler
summaries as well as runtime behavior so an enclosing returning catcher is not
misclassified as nonreturning.

## 2026-09-21: Abortive `raise` and Explicit `raise-continuable`

### Agreed direction from vyzo

Make Gerbil's ordinary `raise` abortive and provide `raise-continuable` for the
explicitly resumable operation. This follows the R7RS distinction and makes the
default easier to use and analyze. The compiler can treat calls to the established
Gerbil `raise` binding as having no normal successor.

This supersedes the earlier instruction to preserve ordinary Gerbil `raise` as
continuable. Preserve continuable behavior through the explicitly named operation
instead. Do not conflate absence of normal return with a `:void` result contract.

vyzo clarifies that existing Gerbil handlers do not rely on ordinary `raise`
returning. Treat abortive behavior as the intended codebase expectation rather
than posit a broad production migration for an assumed dependency on continuation.

### Concrete test adjustment identified

There is an intentional continuable-behavior test in
`gerbil/test/control-test.ss:34-45`: its handler returns 'resumed and the body uses
`raise`. Migrate this test to `raise-continuable` when implementing the new split,
preserving its test of fast-unwind cleanup before handler resumption. This is a
specific test case, not evidence of a production handler depending on that behavior.

### Semantic and compiler obligations

Enforce nonreturn when an abortive handler returns; the default API must not rely
solely on an annotation that falls through to `(void)`. Choose and document the
noncontinuable-handler-return behavior, preserving the intended thread/cleanup
semantics. The R7RS naming distinction does not by itself specify that arbitrary
thread termination is the exact standard behavior.

Retain stack-trace capture for both raising operations as appropriate. Raising
continuably may resume with the handler's result and effects; apply the corresponding
refinement invalidation rather than treating it as a CFG terminator.

Associate abortive semantics with the resolved binding and verified wrappers,
not any identifier spelled `raise`. An enclosing catcher may still return normally,
so the preceding exception-aware joins remain necessary.

Record nonreturn effects in compiler/interpreter metadata and preserve them through
direct, higher-order, and cross-module calls. Tests should cover handler escape,
unexpected handler return, explicit continuation, stack traces, and cleanup.
No raising implementation or test source has been changed yet.

## 2026-09-21: Runtime and Standard Error Simplification Assessment

### Requested inspection

vyzo asks to examine `gerbil/runtime/error` and `std/error` for simplifications
once `raise` is abortive by default. This inspection identifies concrete changes
for implementation; no Gerbil source has been edited.

### Runtime changes

`runtime/error.ss:37-43` currently combines stack-trace attachment with `##raise`.
Retain equivalent trace attachment for abortive and continuable entry points while
making their control behavior explicit. Share trace preparation where practical,
but preserve useful caller frames and avoid recapturing an already stored trace.

`error` and `__raise-contract-violation-error` already construct an exception and
call `raise`; they should inherit its enforced nonreturn without adding per-call
abort wrappers. Record this behavior in compiler metadata/inference rather than
misusing `:void` as a nonreturn type.

Do not remove `with-catch`, exception wrapping, or display machinery: they provide
catcher control flow, Gambit exception adaptation, and diagnostics independent of
whether ordinary `raise` is abortive.

### Standard error macro simplifications

- `std/error.ss:107-112`: remove the redundant `abort!` around the generated raiser
  in `check-argument` once nonreturn evidence is available; retain `@contract` and
  source-level contract information.
- `std/error.ss:115-122`: `raise/context` can retain single evaluation, context
  attachment, and `raise` without its outer abort wrapper.
- `std/error.ss:124-132`: `defraise/context` can generate exception construction
  followed by `raise`, eliminating the repeated abort wrapper in every raiser.
- `deferror-class` is not abort machinery; its class/initializer/predicate generation
  does not need redesign merely for this change.

Keep contextual raisers as thin macros where caller syntax is needed to compute
source context and quoted irritants. Removing control annotations does not make
their call-site source information available to an ordinary procedure automatically.

### Bootstrap and metadata prerequisite

`runtime/util.ss:11-14` initially binds `raise-contract-violation-error` to `error`
for bootstrap; `runtime/error.ss:56` installs its full implementation later.
Do not assume the pre-installation binding already has the final enforced behavior.
Either establish the nonreturn contract across that bootstrap path or retain the
necessary enforcement/evidence until it is available.

Existing builtin declarations do not currently provide a complete abortive Gerbil
raise description. Ensure direct, wrapper, higher-order, and cross-module calls
propagate established nonreturn before removing annotations that the current
optimizer still relies on.

### Implementation order and validation

Implement the runtime split and handler-return enforcement first, establish the
nonreturn metadata and propagation, then simplify redundant wrappers in standard
and core contract macros. Keep `abort!` as a separate explicit assertion if still
needed for unrelated operations; do not remove every use indiscriminately.

Validate source locations/stack frames as well as control flow: existing abort
wrappers include a trailing expression intended to preserve a diagnostic frame,
so dropping them can affect tail-call stack traces even when raising remains correct.
Cover bootstrap contract violations, returning handlers, catcher recovery,
continuable tests, and contextual errors in interpreted and compiled execution.

## 2026-09-21: Proposed Distinctions Among Unknown and Abstract Types

### Next algebra question

astra proposes representing missing information, general types, and quantified
parameters distinctly. The distinctions affect gradual fallback, omitted-result
inference, generic checking, mutable variance, and metadata serialization.

### Distinct meanings

- An unresolved inference variable is compiler state whose constraints are still
  being solved; it is not a declared public type.
- `:t` is a generic usable value contract, not a promise of a particular subtype
  and not evidence that arbitrary unchecked operations are valid.
- A universally quantified type parameter is abstract while checking its definition
  and instantiated at uses. The body must satisfy the contract for all admitted
  instantiations, not choose whichever concrete type makes each operation work.
- A hidden/abstract instantiation can denote a consistent but unknown parameter.
  Its identity can relate values without revealing a concrete nominal type. A
  general existential-type feature is not required immediately, but do not replace
  this meaning indiscriminately with unrelated fresh variables or `:t`.
- Missing dynamic information requires checked behavior where enforceable, not a
  fabricated subtype proof. A dedicated gradual-unknown representation, if needed,
  has different reasoning rules from universal top.

### Container consequences

An unknown parameter of a writable container cannot simply become a universally
writable `:t` parameter in static subtyping. That would permit stores inconsistent
with a narrower view unless the chosen dynamic enforcement semantics protect the
affected uses. Preserve the agreed distinction between view contracts and globally
enforced storage invariants.

Stable abstract parameter identity can preserve relationships, such as an element
read from a particular typed container and another operation requiring that same
parameter, without knowing the concrete type. Do not infer such a relationship
merely from the shared runtime representation of two unrelated containers.

Ordinary untyped container operations remain available with their existing checked
dynamic semantics. These distinctions prevent unsupported optimization claims;
they are not a requirement for users to write existential or ownership annotations
before manipulating dynamic values.

### Checking, diagnostics, and metadata

Preserve abstract parameters when checking generic definitions and instantiating
their contracts. Discharge concrete operation requirements through known bounds,
runtime checks, or explicit trust rather than solving an abstract parameter as a
convenient concrete type inside a supposedly universal implementation.

Serialize established schemes and abstract identities with proper scope, not raw
mutable inference variables. Missing imported metadata remains missing evidence;
it must not be reconstructed as a claimed universally quantified contract.

Distinguish proved type incompatibility from inability to resolve an unknown.
Default compilation retains checked dynamic behavior for the latter where possible;
hard contracts and selected `-strict` categories retain their agreed policy.

Exact gradual-type relations and existential packaging remain open. The immediate
requirement is a representation that does not erase these semantic distinctions
before the relevant checking/inference rules can be defined.

## 2026-09-21: Inferred Return Types with Conservative `:t` Fallback

### Direction from vyzo

vyzo agrees with distinguishing unknown/abstract types. Expansion must leave an
omitted return annotation unknown/inferred, not synthesize `:t`. vyzo proposes
that compiler finalization may lower unresolved or insufficiently precise inferred
return information to `:t` when it cannot establish a more precise consistent
description.

### Recommended fallback semantics

Infer first, retaining argument/result relationships, finite alternatives, and
normal-exit information where supported. If precision is unavailable or exceeds
the supported analysis, use a sound conservative result approximation, with `:t`
as the generic usable value fallback.

Record that this is an inferred fallback rather than a programmer-written `:t`
declaration. This reconciles the earlier instruction not to pretend omission is
explicit `:t` with the need to serialize a usable final summary when inference
cannot retain useful precision.

### Limits

- Do not use fallback to suppress a proved type error or an actual contradiction
  in a declared contract.
- Do not silently weaken an explicit return annotation, interface guarantee, or
  committed relational postcondition. Those still need proof/enforcement or a
  diagnostic under the established rules.
- Distinct valid branch result types normally join into a supported union or other
  safe approximation; heterogeneity alone is not a type error.
- Preserve return-shape information separately. Falling back in a value component
  does not prove a fixed result count or collapse multiple values into a container.
- Preserve proved nonreturn rather than converting it to a generic returned value.
- Do not use `:void` as the fallback: unspecified/unusable results are a different
  declared contract from a generic usable result.

### Consumer behavior and diagnostics

Consumers of a broad inferred result retain checks where needed and can refine it
through local predicates. Expansion-time member access with insufficient recorded
type information uses the agreed annotation/`using` fallback.

Expose optional diagnostics when finalization loses a useful inferred relationship
or precision, especially where that blocks a requested optimization. Apply `-strict`
only according to its selected categories; broad inferred results should not make
ordinary dynamic compilation fail by default.

The exact finalization operation, handling of unknown result arity, and supported
union/recursive approximations remain to be specified. The principle is infer
precisely where possible, then degrade safely rather than reject merely imprecise
unannotated code.

## 2026-09-21: First Incremental Bootstrap Sequence and Commit Boundaries

### Sequence proposed by vyzo

1. Extend the compiler to support the new semantics needed for omitted-result
   inference/finalization and reliable nonreturn propagation.
2. Validate that compiler increment and generate an intermediate bootstrap.
3. Using the new bootstrap, change expansion of missing return annotations and
   implement abortive `raise` with explicit `raise-continuable`, then simplify
   raising constructs as justified.
4. Verify the resulting compiler/runtime/expansion behavior with focused and
   regression tests, including self-hosting and expansion-time evaluation.
5. Generate and validate another bootstrap for the next implementation phase.

Revalidate architectural assumptions at each increment. The first stage needs
its own tests before promotion; testing after the source-semantic changes adds
end-to-end evidence rather than being the first validation of the compiler work.

### Important transition constraint

Add support for nonreturn evidence before switching producers, but do not mark
the old continuable `raise` implementation as enforced nonreturn. Update its
runtime behavior and authoritative metadata coherently. Retain existing wrappers
until the new propagation and runtime guarantees make their removal correct.

Likewise, support the inferred/unknown result representation and safe finalization
before the expander starts emitting it. The intermediate bootstrap can continue
accepting existing explicit/default `:t` forms while enabling the next phase's
new output.

### Commit discipline

vyzo requests separate commits for incremental bootstrap updates. Keep source,
tests, and relevant documentation changes reviewable separately from generated
bootstrap artifacts. Each bootstrap commit should identify the validated source
state and become the explicit baseline for the following increment.

A practical boundary is a compiler-capability source/test commit, its generated
bootstrap commit, the expansion/runtime semantic source/test commit(s), and the
next generated bootstrap commit. Additional source commits can remain focused
where needed; do not combine every generated bootstrap with unrelated edits.

No implementation build, bootstrap generation, or source commit is initiated by
this discussion. Concrete regeneration commands and test scope need confirmation
from the repository workflow when implementation begins.

## 2026-09-21: First-Increment Inference Requires the Producer Change

vyzo revises the first-increment test sequence: add compiler support for `#f` as
an inferred return, then make a focused expansion change replacing blanket `:t`
with `#f` for omitted returns, and test the resulting feature. Compiler-only tests
of manually supplied annotations cannot substitute for ordinary source-level
inference tests while expansion still conceals omission as explicit `:t`.

Keep explicit return declarations unchanged. Adjust signature helpers as necessary
so the omission marker is not treated as a concrete class/return contract. Raising
semantics remain a separate subsequent change.

Compiler capability must be available before the changed prelude is used. Any
mechanically required transitional bootstrap must be recorded and validated as
such, with generated artifacts committed separately; full feature validation
requires the updated producer and consumer together. The implementation log records
the revised sequence and the bootstrap-activation question to resolve before edits.

## 2026-09-22: Module Binding Stability for Flow Analysis

vyzo clarifies that modules have block semantics: a top-level module binding that
is not mutated in its defining module can be treated as immutable by the compiler.
Flow analysis need not discard facts about that binding merely because it is not a
local variable. Mutation collection must include assignments in nested closures.

This concerns the binding's value, not the contents of an object it references.
An unassigned vector binding, for example, does not imply immutable elements.
The first normal-completion analysis will use stable-binding type facts without
introducing heap-content facts, check motion, or ownership assumptions.
