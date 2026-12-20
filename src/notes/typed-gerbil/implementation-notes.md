# Typed Gerbil Implementation Notes

Running implementation log maintained by vyzo and astra.
The [design notes](design-notes.md) record the discussion and decisions;
this file records implementation scope, evidence, failures, bootstrap transitions,
and remaining work. Planned commands are not evidence of successful execution.

## Initial Checkpoint

- Branch: `v0.19-typed-gerbil`.
- Starting source revision before this checkpoint: `83535aa3`.
- Accumulated design discussion committed as `988d65d3`.
- Approved build parallelism: `GERBIL_BUILD_CORES=8`.
- The checkout is already configured and has local build/bootstrap artifacts.
- At this initial checkpoint no implementation changes or builds had run; see the
  execution record below for subsequent work and validation.
- Keep source/test commits separate from generated bootstrap commits.
- Do not change the default meaning of `raise` in the first increment. Introduce
  omitted-return expansion only after the new compiler machinery can consume it,
  then validate inference end to end before promoting the completed increment.

## Increment 1: Compiler Support

Status: compiler and producer changes implemented; clean bootstrap round trip,
stdlib/tools rebuild, and all seven focused return-inference tests passed.
Broader regression validation is deferred; libgerbil has not been built.

Establish support for omitted/inferred returns and known nonreturning procedures,
then make the focused prelude change that emits an inferred return instead of
blanket explicit `:t`. Keep runtime raising semantics unchanged in this increment.

Candidate changes identified during inspection:

- An existing signature with an absent/false return field should permit body-result
  inference while preserving argument, effect, unchecked-entry, and origin metadata.
- Preserve explicit `t::t` declarations rather than treating all broad signatures
  as requests for inference. Final imprecise summaries may conservatively use the
  agreed generic-result fallback without confusing it with an explicit annotation.
- Round-trip abort/nonreturn result information through compiler type expressions
  and `.ssxi` metadata.
- Use established abort effects in call-result inference, including relevant
  case-lambda paths, without labeling ordinary current `raise` as abortive.
- Preserve supplied effects in checked and unchecked builtin signature generation;
  current `compiler/ssxi.ss` has paths that drop them.
- Check refinement convergence when procedure/clause summaries change.
- Once compiler support is available, change omitted-return expansion to emit `#f`
  and test inference through ordinary typed procedure definitions. Preserve explicit
  `:t`, `:void`, and concrete return declarations.

Primary files to inspect/edit as needed:

- `src/gerbil/compiler/optimize-base.ss`
- `src/gerbil/compiler/optimize-top.ss`
- `src/gerbil/compiler/optimize-call.ss`
- `src/gerbil/compiler/optimize.ss`
- `src/gerbil/compiler/ssxi.ss`
- The minimal signature/return handling in `src/gerbil/core/contract.ss` needed to
  emit and carry omitted `#f` returns without treating them as declared classes.
- Focused compiler tests and fixtures under `src/gerbil/test/`.

This is a narrow compiler increment, not implementation of the full proposed
CFG/SSA, type algebra, effect system, or loader redesign.

### Plan Review

vyzo authorizes adding focused compiler modules for new passes; do not keep growing
existing modules merely to avoid updating module inventories. Reuse the existing
inference/refinement machinery for this increment where sufficient, and isolate
substantial new analysis/finalization code when justified. Any new module must be
included in compiler aggregation, staged builds, and bootstrap generation as needed.

The first increment has four bounded responsibilities:

1. Accept an absent/false result in compiler signatures as an inference request,
   preserving all other signature fields and explicit return declarations.
2. Preserve and resolve nonreturn evidence through procedure calls, branch joins,
   case-lambda clauses, and `.ssxi` round trips.
3. Repair loss of effects in builtin checked/unchecked signature construction.
4. Ensure refinement convergence and conservative result finalization, with tests
   distinguishing unresolved information from nonreturn and explicit `:t`.

Unknown results must remain distinguishable while refinement is still running.
Do not permanently insert the generic fallback at the first unresolved forward
reference and thereby prevent later inference. Finalization may widen unresolved
usable result information once the supported refinement has stabilized. Preserve
the source annotation's omission rather than mutate it into an explicit declaration.

`type-expression->datum` currently assumes identifier-like leaves, even though
the resolver already accepts `#f`; the annotation parsing path needs explicit
handling for the inference marker. The existing `!abort` value also needs an
unambiguous serializable representation rather than class-name lookup.

The current convergence snapshot tracks procedure returns but not all effect or
case-lambda clause changes. Include the information relevant to this increment
so a stable aggregate return does not hide a changed clause used by callers.

Do not infer general nonmutation/effect properties, introduce the full new type
algebra, or implement block-level guard propagation/SSA in this patch. Existing
`@abort` evidence and known `(abort)` effects are the initial nonreturn sources.
Do not label current Gerbil `raise` nonreturning until its runtime implementation
changes in increment 2.

### Acceptance Matrix

| Case | Required outcome |
| --- | --- |
| Missing/false return marker with known body | Infer result; preserve argument/effect/entry metadata |
| Ordinary typed definition without a return annotation | Expansion requests inference and compiled/imported results reflect the body |
| Explicit `t::t` with a precise body | Preserve explicit result contract |
| Unknown result or forward dependency | Remain conservative; refine when evidence appears |
| Unresolved result after supported refinement | Safe generic final summary, not fabricated nonreturn |
| Annotated aborting body or known abortive callee | Preserve nonreturn through calls and export/import |
| Returning branch plus aborting branch | Keep the returning branch's result type |
| Returning branch plus unknown branch | Do not discard the unknown possibility |
| Mixed case-lambda clauses | Preserve per-arity behavior; do not mark every clause abortive |
| Checked/unchecked builtin variants | Preserve supplied effects for each valid entry |
| Declared concrete result around a nonreturn call | Accept; still reject genuinely incompatible returning bodies |
| Fresh-process metadata consumer | Reconstruct the same facts without provider optimizer state |

Prefer isolated tests of metadata generation and inference plus a small number of
provider/consumer fixtures. Existing nullable, arity, specializer, and compiler-error
coverage remains part of the regression gate.

### Revised Producer/Consumer Sequence

vyzo points out that compiler-only annotation tests cannot validate the intended
user-facing feature while the prelude still inserts explicit `:t`. Revise the
first increment as follows:

1. Add compiler support for `#f` as an inferred-return request, preserving explicit
   return contracts and conservative finalization.
2. Build that compiler using the accepted bootstrap.
3. Make the smallest coherent expansion change to emit `#f` for an omitted return,
   including helpers that otherwise attempt to resolve or check it as a class.
4. Test normal source definitions, explicit-return controls, call-site inference,
   and fresh-process `.ssxi` consumers through the updated prelude/compiler pair.
5. Promote the validated source state and generated bootstrap in separate commits.

Low-level marker/serialization tests remain useful but are not substitutes for
the integrated source-level tests. Do not call the feature complete while its
normal producer still emits `:t`.

Confirm how to activate the changed prelude without having an older bootstrap
compiler consume unsupported annotations. If a compiler-capability-only bootstrap
is mechanically necessary, validate and record it as a transitional bootstrap,
not as proof that omitted-return inference works end to end. Keep each generated
bootstrap update in its own commit. Do not bypass staged-build constraints by
assuming every stage1 compiler invocation uses the newly built compiler.

### Verification Targets

Cover inferred versus explicit returns, conservative unknown results, abort result
serialization, effect preservation, mixed returning/nonreturning branches and
case-lambda clauses, and cross-module reconstruction in fresh optimizer state.
Existing type-error and nullable regressions must continue to pass.

Run balance checks before and immediately after every Gerbil source edit, followed
by syntax validation as required by `AGENTS.md`. If the MCP runtime cannot check
checkout source, report the incompatibility and use checkout-local expansion in
the actual module context. Do not proceed from a failed source verifier.

Initial compiler build (completed; defer stdlib/tools until the final test gate):

```sh
GERBIL_BUILD_CORES=8 make stage1
```

Check for builders in this checkout before starting a build. Run dependent builds
sequentially, including after any timeout; never overlap builders in the same tree.
Additional focused and broader tests will be recorded when selected and executed.

## Intermediate Bootstrap

Status: capability and omitted-return bootstrap round trips completed; see the
execution record. Full regression validation remains deferred.

vyzo supplied the process: build stage1, regenerate the bootstrap, clean the working
bootstrap/build libraries, then rebuild from stage0 upwards. The Makefile target
is spelled `rebootstrap`.

Planned compiler-capability transition:

```sh
GERBIL_BUILD_CORES=8 make rebootstrap
make boot-clean
GERBIL_BUILD_CORES=8 make stage0
GERBIL_BUILD_CORES=8 make stage1
```

Execute stages individually or with success-dependent sequencing, not as parallel
independent make goals. `stage0`/`stage1`/`stdlib`/`tools` do not automatically build
each other's prerequisites.

`src/bootstrap/` contains tracked generated bootstrap sources. The top-level
`bootstrap/` contains disposable compiled bootstrap artifacts. `boot-clean` also
removes stage1 core/stdlib/tool libraries, so dependent builds are required before
testing. It does not require reconfiguring or rebuilding Gambit.

The stage0/stage1 round trip validates that the regenerated bootstrap can build
the source compiler. It is not automatically a byte-for-byte fixed-point test.
Keep generated bootstrap changes in separate commits and distinguish intermediate
build/smoke validation from the deferred complete regression gate.

### Revised Build Schedule: Avoid Repeated Stdlib Builds

vyzo directs that stdlib/tools should be rebuilt only after the compiler and
omitted-return expansion bootstrap transitions, saving repeated wall-clock work.

1. Build the compiler-capability changes with `make stage1` (completed).
2. Run `make rebootstrap`, `make boot-clean`, `make stage0`, then `make stage1`.
3. Change omitted-return expansion and run `make stage1` using the capable bootstrap.
4. Run `make rebootstrap` again, then `make boot-clean`, `make stage0`, and
   `make stage1`.
5. Build `make stdlib`, then `make tools`, and run the focused/regression tests.

Use `GERBIL_BUILD_CORES=8` for build stages, and run dependent stages sequentially.
Keep lightweight compiler checks between transitions without requiring stdlib.
Do not report the feature as fully validated until the final source-level tests
run against the new producer/compiler pair.

The abortive-raise change remains a follow-on semantic increment, separate from
the first omitted-return inference acceptance gate.

### Stage1 Repair Option for Incomplete Primitive Signatures

vyzo notes that many primitives currently lack return signatures. After removing
the forced `:t` expansion default, stage1 must still compile despite that incomplete
metadata. Allow targeted explicit `:t` return declarations as a repair where the
intended public result is generic and inference cannot establish a useful result.

Distinguish missing primitive evidence from actual type errors or broken inference.
First inspect the failing call/return path and verify conservative fallback behavior.
Do not weaken an existing concrete contract or conceal an incompatible returning
body by indiscriminately inserting `:t`.

Prefer the smallest justified repair. A trustworthy primitive result declaration
may be appropriate when its semantics are established; an explicit generic result
on the affected procedure is also an accepted option. Do not expand this increment
into a wholesale primitive catalogue or source-tree annotation migration.

Record every required stage1 annotation/metadata repair and its reason in this log,
and include it in the source commit rather than the generated-bootstrap commit.

## Increment 2: Raising Semantics

Status: runtime split, inferred nonreturn metadata, standard-error simplification,
and focused control/compiler/diagnostic tests implemented and verified through a
clean bootstrap round trip. Post-rebuild focused suites and compiled control tests
passed. Core bootstrap wrappers are deliberately retained; broader regression
validation remains deferred.

- Omitted-return expansion and its end-to-end tests now belong to increment 1,
  following vyzo's plan correction above.
- Make ordinary Gerbil `raise` enforce nonreturn and add `raise-continuable` for
  intentional handler resumption, retaining diagnostic stack traces.
- Update authoritative metadata coherently with runtime behavior.
- Simplify redundant abort wrappers in core contract macros and `std/error` only
  when compiler propagation and bootstrap error paths support their removal.
- Change the intentional continuable test in `gerbil/test/control-test.ss` to use
  the new explicitly continuable operation.

Important source-inspection findings:

- `core/contract.ss` currently implements `abort!` as an annotation followed by
  `(void)`, not a thread-termination fallback.
- `runtime/error.ss` currently attaches traces and calls continuable `##raise`.
- `runtime/util.ss` initially binds the contract-error hook before the full runtime
  error implementation replaces it. Preserve safety throughout that bootstrap path.
- Existing abort wrappers intentionally preserve a stack frame. Check diagnostic
  context and traces when simplifying them, not just whether an exception occurs.

Validate default abortive raising, unexpected handler return, explicit continuation,
catcher recovery, cleanup, source context/stack traces, omitted-result inference,
separate compilation, and expansion-time evaluation. Select concrete tests before
editing and record actual results below.

After source/test commits, repeat the regeneration and clean stage0-up validation
sequence and make another separate generated-bootstrap commit.

## Execution Record

### Preparation

- Inspected repository status, compiler metadata paths, raising implementations,
  Makefile targets, bootstrap generation, and existing local artifacts.
- Confirmed `rebootstrap` uses the stage1 compiler to regenerate tracked sources;
  rebuilding stage0 then stage1 exercises the new bootstrap.
- Committed the design notes before implementation, as requested by vyzo.
- Created this log. Build and behavioral validation results remain pending.

### Initial Compiler Changes and Checks

- Baseline `./build.sh test -v 4 gerbil/test/compiler-test.ss
  gerbil/test/nullable-type-test.ss` passed before source changes.
- Updated four compiler files: abort result encoding/resolution, signature-aware
  result inference, effect/clause-sensitive convergence snapshots, exported unknown
  result fallback, and checked/unchecked builtin effect preservation.
- All four files passed MCP balance baselines and immediate post-edit balance checks.
- MCP import-based syntax checking lacked the compilation target required by runtime
  source expansion. The first checkout-local attempt used the wrong target symbol;
  corrected it to `C`, matching `compile-module`'s default. Full source-module
  expansion then passed with checkout-local `gxi` for each modified module.
- MCP `verify_changes` passed for all four files. The security scanner reported only
  two existing low-severity technology-name findings in optimizer module-path strings;
  these are not introduced vulnerabilities or reasons to obscure compiler paths.
- `GERBIL_BUILD_CORES=8 make stage1` completed successfully using the accepted
  bootstrap. This builds the capability changes without changing the prelude.
- `make stdlib` was started, then interrupted at vyzo's request to defer it until
  after bootstrap transitions. No source failure was reported. A subsequent build
  conflict check found no remaining builder in this checkout.
- New regression tests, integrated omitted-return tests, and bootstrap regeneration
  have not yet been run. No compiler-source or bootstrap commit has been made yet.

### Compiler-Capability Gate

- Checkout-local probes passed for inferred `#f` results, preservation of explicit
  `t::t`, retained signature effects, abort result round trips, checked/unchecked
  continuation-capture effects, and abortive call-result inference.
- Added `gerbil/test/return-type-test.ss` with six focused cases. The first test
  invocation exposed a missing explicit import of runtime `syntax-error?`; fixed
  that test import rather than weakening the negative assertion.
- `./build.sh test -v 5 gerbil/test/return-type-test.ss` then passed all six cases
  using the already available test harness, without another stdlib/tools build.
- The new test and modified compiler modules passed balance and checkout-local
  expansion checks. An initial delimiter error in the new test was repaired before
  expansion or execution; no unbalanced source was built.
- Finalization is currently at `.ssxi` emission: unresolved signature returns stay
  `#f` during inference and export conservatively as `t::t`. The source annotation
  remains unchanged. No new compiler pass/module is necessary for this narrow step.
- Full ordinary-source omitted-return inference is still untested until the
  prelude producer changes. Raising semantics remain unchanged.

### Compiler-Capability Bootstrap

- Source increment committed as `b7fd2d88`.
- `GERBIL_BUILD_CORES=8 make rebootstrap` completed.
- `make boot-clean`, `GERBIL_BUILD_CORES=8 make stage0`, and
  `GERBIL_BUILD_CORES=8 make stage1` completed sequentially using the regenerated
  bootstrap. Stdlib and tools remain deferred.
- The original compiler capability probes passed again after this round trip.
  A shortened ad hoc probe had malformed expression grouping and failed outside
  its initialized optimizer scope; rerunning the complete previously passing probe
  confirmed the rebuilt compiler behavior without a source repair.
- Generated changes include the new signature helper and abort serialization
  metadata, expected generated identifier churn, and unordered method-table output
  differences. `git diff --check` passed.
- This is a validated capability transition, not yet the source-level omitted-return
  feature gate. Commit its generated sources separately before changing expansion.

### Omitted-Return Producer Change

- Capability bootstrap committed separately as `e13bbf9c`.
- Changed typed `def`, `lambda`, case-lambda clauses, `definline`, typed named let,
  and interface extension methods to emit `#f` when the return is omitted.
- The return descriptor/adapter helpers accept omission, and typed definition
  generation does not emit `@type #f` or `@type.return #f` assertions that would
  hide body information or be mistaken for declared classes. Explicit returns
  retain their previous annotations and behavior.
- Corrected a macro-context error introduced by changing parallel `with-syntax`
  bindings to sequential `with-syntax*`: later uses now refer to syntax bindings
  with syntax quotation. Balance and full checkout-local expansion then passed.
- `GERBIL_BUILD_CORES=8 make stage1` passed with the new producer. No targeted
  explicit `:t` repairs were needed for stage1 at this point.
- Added provider/consumer fixtures covering inferred constants and arguments,
  explicit `:t`/`:void`, unknown callbacks, aborts, typed lambdas/case-lambdas,
  optional/keyword/rest arguments, inline functions, named let, Maybe inference,
  forward definitions, and higher-order invocation.
- Compiled the provider to `/tmp/opencode/typed-gerbil-return.4XiihK` in one fresh
  process, then compiled and executed the consumer in another. Concrete consumer
  return declarations passed using the provider's emitted metadata.
- A separate negative consumer requiring a fixnum from an explicitly `:t` result
  was correctly rejected with an unspecific-return diagnostic.
- Full regression tests remain deferred until the next clean bootstrap round trip
  and stdlib/tools rebuild. The fixtures still need wiring into the automated suite.

### Deferred Keyword Syntax Follow-up

The initial keyword fixture used `(x 11 : :fixnum)`, which current keyword signature
parsing rejects. It now uses the supported `(x : :fixnum := 11)` form.
vyzo requests accepting the alternate keyword form in a subsequent change, after
validating this compiler increment. Do not combine that parser extension with the
omitted-return work.

### Resumed Producer Bootstrap and Focused Acceptance

- Confirmed producer source commit `a10b8ac8`; generated bootstrap changes were
  already present but their completed build transition was not recorded.
- Reran `GERBIL_BUILD_CORES=8 make rebootstrap` successfully, then ran
  `make boot-clean`, `make stage0`, and `make stage1` sequentially (eight cores
  for compilation). The clean bootstrap round trip passed.
- The first stdlib build exposed incorrect concrete return declarations on
  `__string-escape` and `__symbol-escape` in `std/format/ioutil.ss`. Both can
  return `#f`, as their caller's documented escape protocol expects. With vyzo's
  approval, corrected both declarations to `(Maybe :fixnum)`; this is not a
  generic fallback for missing inference information.
- The failed stdlib build left 188 `.ssi` outputs and 527 generated Scheme units,
  but no native stdlib objects: pending native compilation had not run. Removed
  those incomplete `.ssi` outputs before retrying so timestamp checks could not
  incorrectly skip unfinished modules. Preserved stage1 and other build outputs.
- `GERBIL_BUILD_CORES=8 make stdlib`, followed by `make tools` with eight cores,
  completed successfully. No libgerbil build was performed.
- Wired the ordinary-source fixtures into `return-type-test.ss`. Provider and
  consumer compilation use separate gxi processes, followed by consumer execution
  and a separate negative compilation requiring fixnum from explicit `:t`.
- Both edited Gerbil files passed immediate balance checks. MCP syntax checks
  were blocked by incomplete stdlib imports. Checkout-local checking initially
  used a nonexistent compiler parameter, then encountered incomplete generated
  dependencies; a source-only fallback encountered noninterpretable FFI. After
  the approved build recovery, full checkout-local module expansion passed using
  `current-compilation-target` set to `C` for both edited files.
- Two combined compiler/nullable/return test attempts were interrupted; neither
  counts as a completed regression gate. At vyzo's direction, narrowed validation
  to the functionality under development, without executable-linking tests that
  require libgerbil.
- `./build.sh test -v 5 gerbil/test/return-type-test.ss` passed all seven cases
  with exit status zero. This includes fresh-process source-level inference,
  explicit-return controls, unknown-result finalization, abort serialization and
  branch joins, per-arity nonreturn, and builtin effect preservation.
- Generated bootstrap changes remain separate from the test, stdlib contract,
  and log changes. Runtime raising semantics and alternate keyword syntax remain
  unchanged and deferred.

### Abortive Raise: OOM Recovery and Runtime Gate

- Kernel logs recorded two gxi OOM kills on September 22 at 16:47 and 16:54,
  each using roughly 22 GiB resident memory; the corresponding tmux-spawn scopes
  failed. These were not terminal escape-sequence failures.
- The inherited uncommitted runtime split used `##abort`. Gambit's implementation
  invokes the handler and, if it returns, wraps the exception and re-aborts. A
  handler that keeps returning therefore permits unbounded exception-chain growth.
  This is a concrete hazard, not proof of the exact commands in the killed sessions.
- At vyzo's direction, ordinary `raise` now calls `##raise` once, then
  `##thread-end-with-uncaught-exception!` with the original exception if the
  handler returns. `raise-continuable` retains the old resumable behavior; both
  entry points retain stack-trace attachment.
- Added `raise-continuable` to the core runtime prelude. The initial focused test
  exposed this missing declaration after the runtime-only stage1 build. The harness
  reported a module error despite returning exit status zero; output was checked.
- Migrated the intentionally resumable control test and added a bounded worker
  regression asserting one handler invocation, an uncaught-exception join result
  containing the original signal, and no execution after the abortive raise.
- All modified Gerbil files passed baseline and immediate post-edit MCP balance
  checks. Changed forms passed MCP syntax checks; the complete core runtime prelude
  also passed checkout-local expansion. Full error-module expansion hit a 2 GiB
  virtual-memory limit before rebuilding; plain gxi startup under that limit passed.
  An earlier ad hoc probe had a recursive handler instead of a valid escape and
  hit its memory cap; it is not behavioral evidence.
- The first stage1 invocation was interrupted by a command timeout. Confirmed it
  had stopped, restarted detached, and completed successfully. A subsequent stage1
  build including the prelude declaration also passed, using eight cores.
- With a 2 GiB virtual-memory cap and external timeout,
  `./build.sh test -v 5 gerbil/test/control-test.ss` passed all nine cases and
  `./build.sh test -v 5 gerbil/test/return-type-test.ss` passed all seven cases.
  Logs are in `/tmp/typed-gerbil-resume/control-raise-tests.log` and
  `/tmp/typed-gerbil-resume/return-raise-tests.log`.
- No stdlib/tools rebuild, bootstrap regeneration, or promotion commit was made
  for this runtime gate. Nonreturn metadata, redundant wrapper removal, additional
  compiled/diagnostic coverage, and clean-bootstrap validation remain pending.

### Abortive Raise: Compiler Metadata Gate

- Added an `abort!` assertion specifically around the enforced thread-termination
  fallback in `runtime/error.ss`. The runtime mechanism already ensures nonreturn;
  this assertion exposes that fact to the existing inference machinery rather than
  declaring a misleading `:void` result or changing Gambit's `##raise` metadata.
- `GERBIL_BUILD_CORES=8 make stage1` passed. Inspected generated runtime `.ssxi`:
  `raise`, `error`, and `__raise-contract-violation-error__%` export `(abort)` returns,
  while `raise-continuable` exports `t::t`. No builtin primitive declaration change
  was needed; the authoritative summaries are generated from runtime source.
- Extended the separate-compilation fixtures with ordinary raise/error wrappers,
  direct raises, returning/aborting branch joins, explicit handler resumption, and
  a locally shadowed `raise` that returns a fixnum. Provider and consumer compile
  in separate fresh processes; the compiled consumer executes the recovery and
  resumption cases. Concrete consumer return declarations validate that imported
  abort summaries are not silently widened to `:t`.
- Added an isolated metadata test asserting abortive call inference for Gerbil
  `raise`/`error`, generic returning metadata for `raise-continuable`, and no abortive
  inference for raw Gambit `##raise`.
- Every edited Gerbil file passed baseline/post-edit balance and changed-form MCP
  syntax checks. The bounded combined test invocation passed all nine control and
  eight return-inference cases, including the compiled fixtures. Log:
  `/tmp/typed-gerbil-resume/raise-metadata-tests.log`.
- Source inspection confirmed `optimizer-load-builtin-ssxi` deliberately excludes
  runtime metadata when compiling `gerbil/core` and `gerbil/runtime`. In addition,
  the bootstrap contract-error hook is mutable and initially bound before the full
  error runtime loads. Retained core abort wrappers: this metadata gate alone does
  not justify removing their bootstrap enforcement/evidence.
- Standard error wrapper simplification and source-context/stack-frame acceptance
  are still pending. No stdlib/tools rebuild, bootstrap regeneration, or commit was
  performed in this gate.

### Standard Error Simplification and Diagnostic Gate

- Removed redundant `abort!` wrappers from `std/error.ss`'s `check-argument`,
  `raise/context`, and `defraise/context`. Retained the contract annotation,
  single evaluation of the supplied exception, caller source context, and quoted
  irritants. Core/bootstrap wrappers remain unchanged for the reasons above.
- Added shared diagnostic checks to the source provider fixture and invoked them
  both by source interpretation in a fresh process and from the separately compiled
  consumer. Concrete return declarations on contextual raisers also validate
  nonreturn inference without the removed macro annotations.
- Checks cover contextual error class/irritants, source filename, continuation
  capture, formatted source/message/irritants/backtrace output, exception identity,
  single evaluation, preservation of an existing trace through re-raising and
  explicit resumption, and successful/failed `check-argument` paths. Exact frame
  lists are not pinned: removing the trailing abort wrapper allows tail calls to
  omit frames, while explicit diagnostic source locations and captured traces
  remain available.
- All edited Gerbil files passed pre/post-edit balance checks and syntax checks.
  Full checkout-local expansion passed for `std/error.ss` and the provider fixture.
  A diagnostic fixture initially imported nonexistent `:std/srfi/13`; the local
  checker confirmed this was a source mistake, not an MCP runtime limitation.
  Removed that import because `string-contains` is already in the core prelude.
- Sequential `GERBIL_BUILD_CORES=8 make stdlib` and `make tools` passed. Logs:
  `/tmp/typed-gerbil-resume/stdlib-raise.log` and `tools-raise.log`.
- The combined bounded control/return-inference invocation passed all 17 cases,
  including interpreted and compiled diagnostic checks. Output was inspected, not
  merely its exit status. Log: `/tmp/typed-gerbil-resume/raise-context-tests.log`.
- Bootstrap regeneration/clean round trip, broader regressions, and commits had
  not yet been performed at this gate; see the bootstrap acceptance record below.

### Abortive Raise Bootstrap Acceptance

- With vyzo's authorization, ran `make rebootstrap`, `make boot-clean`,
  `make stage0`, `make stage1`, `make stdlib`, and `make tools` sequentially,
  using `GERBIL_BUILD_CORES=8`. All six commands completed with exit status zero.
  Per-stage logs/status files are `/tmp/typed-gerbil-resume/raise-bootstrap-*`.
- The producing tree was based on `5c07c15a` plus the increment-2 source changes
  recorded above, using the accepted omitted-return bootstrap from `59a331af`.
  The source/test/log commit is to precede the generated-bootstrap commit; the
  latter's commit message records its exact source commit for provenance.
- Regeneration changed 97 tracked bootstrap files. Inspected the generated error
  implementation and metadata for thread-termination fallback, `raise-continuable`,
  and `(abort)` returns. Other generated differences include identifier churn and
  unordered method-table output. `git diff --check` passed.
- After the clean rebuild, the memory/time-bounded combined control, return-type,
  and nullable-type test invocation passed all 21 cases. This includes fresh-process
  provider/consumer compilation and interpreted/compiled diagnostic checks. Log:
  `/tmp/typed-gerbil-resume/raise-bootstrap-tests.log`.
- Additionally compiled `gerbil/test/control-test.ss` with optimization/native
  compilation into `/tmp/typed-gerbil-resume/compiled-control`, then imported and
  ran its nine-case suite in a separate process. Checked `test-result-ok?`, rather
  than relying only on the process status; the compiled suite passed. Both commands
  used a 2 GiB virtual-memory cap and external timeout. Logs:
  `compiled-control-build.log` and `compiled-control-tests.log` in the same log dir.
- This validates the regenerated bootstrap's clean stage0-up build and focused
  semantic acceptance, not a byte-for-byte bootstrap fixed point or a full-suite
  regression gate. No libgerbil build was performed. The alternate keyword syntax
  follow-up remained deferred at this checkpoint. Source and bootstrap were then
  committed separately as `1352ed39` and `d40593f8`.

## Increment 3: Alternate Typed Keyword Defaults

Status: implemented and verified through the clean bootstrap round trip. All 32
focused cases and the separately compiled sugar/interface suites passed.

- Resumed the explicitly requested keyword follow-up after increment 2's accepted
  bootstrap. Accept `x: (x 11 : :fixnum)` alongside `x: (x : :fixnum := 11)`,
  without changing the meaning of omitted returns or raising semantics.
- Several signature visitors already supported the alternate spelling. Added the
  missing validation, outgoing-argument, lambda-metadata, and interface-contract
  extraction cases. Validation reuses the canonical-default path after rejecting
  duplicate defaults, preserving keyword/identifier/type checks.
- Interface regression expansion exposed another missing path: method implementation
  rewriting treated the default as a contract sigil. Updated argument-type extraction
  to distinguish a contract from a default followed by a contract. Reverted the test
  to passing syntax before repairing the parser, then restored the alternate spelling
  after rebuilding. The interface suite then passed.
- Negative tests exposed that typed `lambda` did not invoke the signature validator
  used by `def`; added that validation. The newly exercised required-positional-after-
  keyword diagnostic omitted the syntax argument to `raise-syntax-error`, producing
  an arity exception; repaired that specific diagnostic rather than weakening the test.
- Added sugar coverage for both spellings, checked/predicate/asserted/nullable
  contracts, lexical default scope, default evaluation order and suppression when
  supplied, invalid default values, duplicate defaults/keywords/identifiers, unknown
  types, positional ordering, and keyword rejection in case-lambda clauses.
- Added an alternate-spelling provider and concretely typed consumer for fresh-process
  compilation/metadata testing, and exercised alternate defaults and contract rejection
  through interface dispatch.
- Baseline and immediate post-edit balance checks passed for every edited Gerbil file;
  syntax checks passed, including checkout-local full expansion of the contract module
  and sugar suite. Two intermediate stage1 builds passed. Initial focused test runs
  exposed the validation issues described above; they are not complete acceptance gates.
- The final sequential stage1/stdlib/tools rebuild with eight cores passed.
  Logs/status files use `/tmp/typed-gerbil-resume/keyword-final-*`. The bounded
  combined sugar/interface/return-type/control/nullable test invocation passed all
  32 cases; inspected `/tmp/typed-gerbil-resume/keyword-final-tests.log`.
- Compiled the sugar and interface test modules with optimization/native compilation
  into `/tmp/typed-gerbil-resume/compiled-keyword`, then imported them in a fresh
  process and required `test-result-ok?` for both suites. All eleven cases passed;
  logs are `compiled-keyword-build.log` and `compiled-keyword-tests.log`.

### Alternate Keyword Defaults Bootstrap Acceptance

- Produced a new bootstrap from the `d40593f8` baseline plus the increment-3 changes,
  using that baseline's accepted bootstrap. Ran rebootstrap, boot-clean, stage0,
  stage1, stdlib, and tools sequentially with eight cores; all completed successfully.
  Per-stage logs/status files use `/tmp/typed-gerbil-resume/keyword-bootstrap-*`.
- Regeneration changed 90 tracked bootstrap files, including the signature visitor
  changes and generated identifier churn. `git diff --check` passed. Source/test/log
  changes and generated bootstrap are to be committed separately, with the exact
  source revision recorded in the bootstrap commit message.
- After the clean rebuild, reran all 32 focused cases and recompiled/executed the
  eleven-case sugar/interface suites in fresh processes. All passed. Verification
  used 2 GiB virtual-memory caps and external timeouts; output/results were inspected
  rather than trusting the harness exit code. Logs: `keyword-bootstrap-tests.log`,
  `compiled-keyword-bootstrap-build.log`, and `compiled-keyword-bootstrap-tests.log`
  under `/tmp/typed-gerbil-resume/`.
- The alternate keyword syntax follow-up is complete. Broader full-suite regression
  testing and libgerbil remain outside this acceptance gate; no new flow-analysis,
  type-algebra, or SSA implementation was introduced in this increment.

## Increment 4: Stable-Binding Normal-Completion Flow

Status: implemented and verified through a clean bootstrap round trip. All 36
focused cases and 27 compiler regression cases passed after rebuilding.
Starting source/bootstrap baseline: `f38c48bd` / `15c8aa3f`.

- Start on the existing structured AST: a sequence's successor inherits facts from
  its normally completing prefix; a conditional joins only normally returning arms.
  A known aborting prefix makes the sequence nonreturning even if later syntax has
  a returning type. Unknown calls are not assumed abortive.
- Use existing stable-binding predicate/nullable facts. Per vyzo's module block
  semantics clarification, unmutated module bindings qualify alongside unmutated
  locals. Exclude bindings assigned anywhere in the defining module, including
  captured assignments; binding stability is not heap immutability.
- Keep facts scoped to analysis/optimization visits, not installed as unconditional
  global type declarations. Preserve all source evaluation and side effects; this
  increment does not move checks, introduce SSA, or propagate heap-content facts.
- Integrate sequence flow with type collection/refinement, expression result
  inference, return validation, and call/check optimization. Initially propagate
  outgoing facts only through explicit sequences, conditionals, and transparent
  annotations; unsupported forms conservatively retain incoming facts.
- Acceptance: positive and negated abortive guards; both-arm nonreturn; equal versus
  differing returning-arm facts; unknown and continuable calls; path-environment
  isolation; stable module bindings; mutable/captured binding exclusions; retained
  versus eliminated checks; concrete return validation; and fresh-process metadata
  consumers. Include a catcher that returns to ensure abort inside a thunk does not
  make its enclosing handler call nonreturning.
- Keep this bounded extension near the existing path/type machinery unless its
  implementation grows enough to justify a separately inventoried analysis module.
  Validate incrementally with bounded tests, then repeat the clean bootstrap gate
  before separate source and generated-bootstrap commits.

### Crash Recovery and Audit

- Recovered uncommitted sequence/path analysis, optimizer integration, and tests.
  Logs and temporary scripts for this recovery use `/tmp/typed-gerbil`.
- The recovered compiler modules passed balance checks and checkout-local module
  expansion. An initial bounded return/nullable test run passed all 15 cases;
  the initial stage1 rebuild then completed successfully. These are preliminary
  results, not the final increment-4 acceptance gate.
- Audited mutation collection ordering, dynamic path scopes, conservative joins,
  and binding-versus-heap facts. Proper-list shape is deliberately excluded from
  persistent predicate facts because a stable binding does not prevent cdr mutation.
- Fixed a result-inference gap: a conditional now respects the normal completion
  and outgoing facts of its test, including a test that cannot return.
- Added tests for differing branch facts, transparent annotations, thunk boundaries,
  sibling-branch isolation, and conditional-test flow. The source fixture now also
  checks a concrete fixnum return after an abortive guard and an unknown callback.
- Edited Gerbil files passed baseline/immediate post-edit balance checks and syntax
  validation. MCP could not expand the compiler module without a compilation target;
  full checkout-local expansion with target `C` passed instead.
- Changed-file security scanning found only an inapplicable Qt SIGCHLD warning in
  the existing subprocess test helper; these tests do not use Qt.
- A competing session started an eight-core stdlib build. The next stage1/focused
  gate is waiting for competing builders to exit; do not overlap builds. Final
  focused validation, clean-bootstrap validation, and commits remained pending at
  this checkpoint; see the acceptance record below.

### Stable-Binding Flow Bootstrap Acceptance

- After the competing build finished, rebuilt stage1 with eight cores and ran the
  bounded return-type, nullable-type, control, sugar, and interface suites. All 36
  cases passed, including interpreted diagnostics and fresh-process compiled
  provider/consumer fixtures. Logs: `stage1-flow.log` and `focused-tests.log`.
- Ran rebootstrap, boot-clean, stage0, stage1, stdlib, and tools sequentially with
  `GERBIL_BUILD_CORES=8`. Each stage checked for competing builders before starting;
  all six commands completed with status zero. Logs and status files use
  `/tmp/typed-gerbil/bootstrap-*`.
- After the clean rebuild, repeated all 36 focused cases successfully. Also ran
  `./build.sh test -v 5 gerbil/test/compiler-test.ss`: all 27 cases passed, covering
  specializers, generated-code checks, mutable binding inference, cross-module
  nullable contracts, and negative type/return checks. Inspected harness output,
  not just exit status. Logs: `bootstrap-tests.log` and `compiler-regressions.log`.
  Test invocations used a 2 GiB virtual-memory cap and external timeouts.
- Regeneration changed 70 tracked bootstrap files. Inspected generated flow helper
  metadata and unrelated metadata differences (method-table ordering); remaining
  output includes generated identifier churn. `git diff --check` passed.
- The producing tree is baseline `15c8aa3f` plus the increment-4 source/test changes.
  Source/test/docs and generated bootstrap are committed separately; the bootstrap
  commit records the exact source revision for provenance.
- This is focused semantic and clean-bootstrap acceptance, not a byte-for-byte
  fixed point or a full-distribution regression run. No libgerbil build, SSA, heap
  fact propagation, or check motion was introduced in this increment.

## Increment 5: Experimental Structured Flow IR

Status: experimental structured IR foundation implemented and verified through a
clean bootstrap round trip; all 76 focused/regression cases passed. The pass stays
opt-in; SSA and migration of flow analysis remain follow-on work.
Starting source/bootstrap: `e9962b1a` / `2f938b6a` (pushed before this increment).

- Introduce `compiler/optimize-flow.ss`, as requested by vyzo, with explicit blocks,
  branch joins, normal successors, returns, and abort exits. Initially split only
  sequences and conditionals; retain core binding forms, calls, annotations, tests,
  and procedure values as opaque syntax within each graph.
- Preserve return value bundles without single-value temporaries. Reification
  introduces no procedures or bindings, preserving tail positions and lexical
  locations. An explicit `@abort` has no normal edge but retains its syntactic
  continuation: this experimental pass does not delete unreachable source.
- The structural verifier rejects duplicate/missing blocks, cycles, orphan blocks,
  illegal sharing, premature returns before joins, and abort exits without explicit
  evidence. SSA value dominance, block parameters, memory effects, and arbitrary
  control transfers are not implemented by this first representation.
- Expose an opt-in structural round-trip visitor that enters nested bodies without
  crossing lexical/annotation/phase boundaries. Do not activate it in
  `optimize-source` or migrate increment-4 analysis until semantic gates pass.
- Add the module to optimizer aggregation, stage1, bootstrap generation, bach,
  built-in module registration, and libgerbil inventories. The existing bootstrap
  can compile the new representation.
- Initial tests cover structural edges and malformed graphs, zero/multiple values,
  evaluation order, nested joins, captured mutation and identity, tail recursion,
  case-lambda, catcher recovery, continuable exceptions, continuation escape/cleanup,
  and continuation reentry. A dedicated native fixture is compiled both directly
  and after the IR round trip, then executed in separate fresh processes.
- Baseline/immediate post-edit balance checks and syntax checks passed for changed
  files. Checkout-local expansion with target `C` handles the MCP runtime's unsupported
  target error. Initial expansion also caught two source mistakes (missing `base`
  import for `ast-case`, and a symbolic rather than file-relative test import); both
  were corrected and rechecked before compilation.
- Logs/scripts remain under `/tmp/typed-gerbil`; wait for competing builders before
  each build. The execution record below distinguishes initial failures and passing
  gates.

### IR Foundation Gate

- The eight-core stage1 build passed, including the new module and bach inventory.
  The optimizer imports the module but does not invoke the experimental pass.
- Initial test development exposed a missing `Error?` import and the need to use
  the new compiled library rather than source-import the compiler module from the
  test harness. Direct calls to the compiler's structural visitor also require a
  `current-compile-symbol-table`; test contexts now initialize that normal compiler
  state instead of modifying the visitor's binding semantics.
- An automatically queued test command ran while the suite was still being edited
  and encountered an incomplete form. This was a scheduling mistake: subsequent
  tests were launched separately, only after edits passed balance and expansion.
  The missing delimiter was confined to the new native-test insertion and repaired
  there; no compiler source was built while unbalanced.
- All 13 IR cases now pass, including source/annotation boundaries and a dedicated
  native fixture compiled with and without round-tripping. Native execution uses
  fresh processes, not source contexts cached during compilation.
- The combined IR, return-type, nullable-type, control, sugar, interface, and compiler
  regression run passed all 76 cases. Inspected output for failures, not just the
  harness status. Log: `/tmp/typed-gerbil/ir-focused-tests.log`.
- Security scanning reported only the inapplicable Qt subprocess-status warning
  in the test helper; this is not a Qt executable. `git diff --check` passed.
- Clean-bootstrap validation and promotion remain pending. This gate establishes
  an experimental structured representation, not SSA, a complete CFG for opaque
  operations, optimizer activation, or new analysis precision.

### IR Bootstrap Inventory Repair

- The first regeneration and stage0 build passed, but clean stage1 immediately
  failed because the regenerated optimizer imported `optimize-flow` without a
  generated bootstrap module. The explicit compiler list in `src/bootstrap.sh`
  had been missed. A complete inventory search also found the built-in module
  registration list in `src/gerbil/main.ss`; added the module to both.
- Preserved failed-gate logs and generated diff under
  `/tmp/typed-gerbil/ir-bootstrap-failed/`, then restored only this attempt's
  generated `src/bootstrap/` changes to accepted commit `2f938b6a`. Source/test
  changes were retained. Recovery rebuilds boot-clean, stage0 and stage1 before
  repeating regeneration and the complete gate.
- The main-module edit passed baseline and post-edit balance checks. Boot-clean
  had removed checkout macro metadata, preventing ordinary MCP/local startup.
  Full main-module expansion passed using the checkout binary through `run.sh`
  with the installed metadata directory temporarily supplied as `GERBIL_LOADPATH`.
  This edit only adds a literal module name; repeat full expansion against rebuilt
  checkout metadata before acceptance. `bash -n src/bootstrap.sh` also passed.

### IR Foundation Bootstrap Acceptance

- Recovery from accepted bootstrap `2f938b6a` passed boot-clean, stage0 and stage1.
  Then repeated rebootstrap, boot-clean, stage0, stage1, stdlib and tools with eight
  cores and competing-builder checks before each stage. All commands passed.
  Logs/status files: `/tmp/typed-gerbil/ir-recovery-*` and `ir-bootstrap-*`.
- The regenerated bootstrap now includes all five `optimize-flow` artifacts and
  the optimizer's imports. Inspected the generated loader, exports and helper
  metadata; the bootstrap update changes 68 existing files and adds five files.
  Other differences include generated identifier and method-table ordering churn.
- After the clean rebuild, all 76 cases passed again, including the 13 IR cases,
  native direct-versus-round-trip fixture, and earlier compiler/return/control
  regressions. The test process used a 2 GiB virtual-memory cap and timeout;
  inspected `ir-bootstrap-tests.log` and its zero status, with no error records.
- Repeated full expansion of `gerbil/main.ss` and `compiler/optimize-flow.ss` with
  rebuilt checkout metadata and target `C`; both passed. No installed metadata
  override was needed for this final check. Log: `ir-final-expansion.log`.
- Source/test/inventory/log changes and generated bootstrap are promoted separately;
  the bootstrap commit identifies its exact producing source revision.
- No default pipeline activation, SSA, new optimization, full-distribution test run,
  or libgerbil build is claimed. Next work can migrate the existing stable-binding
  analysis to this representation and extend value/binding/control modeling.

### Typed Flow Contracts and Compiler Bugs

- At vyzo's request, typed the new flow module rather than retaining the surrounding
  compiler's older untyped style. Added checked graph/block function arguments,
  result declarations, typed id/list/nullable-successor fields, and helper argument
  contracts. Dotted field access and typed `using` scopes replace raw accessor
  chains. Contracts replace the manual graph/list/block/fixnum/target shape checks;
  structural invariants remain explicitly checked.
- Added negative coverage for public function, constructor, and setter contracts.
  The first version of the test incorrectly constructed a bad graph outside the
  exception assertion; the typed constructor correctly rejected it early. Moved
  the calls inside a dynamic-apply assertion rather than weakening the contracts.
  Stage1 and all 77 cases passed before the diagnostic addition.
- vyzo requested an explicit internal-bug diagnostic. Added `CompilerBug` and
  `(BUG where message irritants ...)` to `compiler/base`, depending only on the
  runtime Error class, not `std/error`. The macro captures call-site location (or
  expansion-context fallback); the raiser adds `BUG: ` and includes the quoted
  origin plus `current-compile-context` in the irritants. Runtime `raise` supplies
  the normal stack trace. Message and irritants are evaluated exactly once.
- Converted every explicit flow invariant error to `BUG`. Contract violations
  remain contract violations; `raise-compile-error` still reports user syntax
  errors. Tests distinguish these classes and check rendered diagnostics, active
  compilation context, and native execution before/after IR round-tripping.
- All edited Gerbil files passed balance and syntax checks; compiler modules used
  full checkout-local expansion with target `C`. Stage1 passed after each compiler
  change. The combined seven-module regression invocation now passes all 78 cases.
  Logs: `/tmp/typed-gerbil/typed-flow-*` and `compiler-bug-*`.
- Clean-bootstrap validation subsequently passed: rebootstrap, boot-clean, stage0,
  stage1, stdlib and tools completed sequentially with eight cores and competing-
  builder checks. All 78 cases passed again after rebuilding. Logs/status files:
  `/tmp/typed-gerbil/compiler-bug-bootstrap-*`.
- Inspected generated metadata: `raise-compiler-bug` exports an abort result with
  string/list argument contracts, and typed flow fields/entries are serialized.
  Regeneration updates 76 existing bootstrap files. `git diff --check` passed.
- At vyzo's direction, removed `gxc#`/`gx#` qualification from the flow tests,
  which already import the defining modules; the native-compilation subprocess
  now imports `compiler/base` explicitly too. After balance/syntax checks, reran
  the 15-case flow suite successfully without another build. Log:
  `/tmp/typed-gerbil/compiler-bug-unqualified-tests.log`.
- Source/test/log and generated-bootstrap changes are promoted separately. This
  refinement does not activate the IR pass or claim full-distribution/libgerbil
  validation.

## Increment 6: IR-Backed Stable-Binding Analysis

Status: IR analysis activated after the differential gate and verified through a
clean bootstrap round trip; all 83 cases passed. Starting source/bootstrap:
`5c134fa7` / `001cba7b`.

- Added typed `flow-analysis` results with per-block entry/exit facts and the
  expression's normal-completion facts. The structured-region evaluator verifies
  its graph, follows normal edges, joins returning arms before their shared
  continuation, and never executes an abort's syntactic resume edge.
- Type-domain transfer, branch splitting, and joining are callbacks from
  `optimize-top`. Inferred aborts are queried against current summaries rather than
  permanently encoded into a graph during lowering. Literal tests select one arm;
  unknown calls, mutable bindings, closures, and opaque binding forms preserve the
  increment-4 conservative behavior. Transparent annotations recursively analyze
  their bodies without moving syntax or checks.
- First kept production consumers on the AST implementation and built the candidate
  IR analyzer. All five new cases passed, including 5,184 differential comparisons
  over a bounded corpus and mutation/shadowing environments. Tests also check block
  facts, no global leakage, dead-edge exclusion, and one visit to shared joins.
- Then switched `expression-normal-path` to the IR-backed transfer entry. Atomic
  transfers avoid graph allocation; sequences/conditionals use the graph analyzer.
  Existing collection, refinement, result inference, return checking, and call
  optimization consumers keep their API. The old AST algorithm now lives only in
  `flow-analysis-test.ss` as a frozen oracle; comparisons include the production
  entry after activation.
- Both stage1 builds passed. The active eight-module regression invocation passed
  all 83 cases, including earlier native fixture and cross-module acceptance tests.
  Logs/status files use `/tmp/typed-gerbil/flow-analysis-*`. Builds checked for
  competing builders; tests used a 2 GiB virtual-memory cap and external timeout.
- All edited Gerbil files passed baseline/post-edit balance and syntax checks, with
  checkout-local target-`C` expansion for compiler modules. Initial expansion caught
  an invalid nullable cast spelling; corrected it to `(:? value :list)` before any
  compilation. No new module inventory entries were needed.
- No SSA, new optimization precision, heap-content facts, IR source rewriting, or
  full-distribution/libgerbil validation is claimed by this migration.

### IR Analysis Bootstrap Acceptance

- Sequential rebootstrap, boot-clean, stage0, stage1, stdlib and tools completed
  successfully with eight cores and competing-builder checks before each stage.
  Logs/status files: `/tmp/typed-gerbil/flow-analysis-bootstrap-*`.
- The post-rebuild eight-module test run passed all 83 cases, including the 5,184
  AST/IR comparisons and native/cross-module regressions. Inspected harness output
  for errors as well as the zero process status.
- Regeneration updates 73 tracked bootstrap files. Inspected the new analysis
  exports, result/argument metadata, and optimizer-top dependency on optimize-flow.
  `git diff --check` passed; the changed-source scan found no high-severity issues.
- Per-query graph allocation/verification is intentionally still straightforward.
  Regeneration wall time was 79 seconds, versus 31 in the preceding gate. These
  were not controlled performance comparisons (other sessions were active), so no
  performance-parity claim is made. Profiling and safe reuse of structural graphs
  remain follow-up work; cached facts must never outlive their input environment
  or the procedure summaries used to derive them.
- Source/test/log and generated bootstrap are committed separately, with the
  bootstrap commit identifying its producing source revision.

## IR Performance Follow-up

- Profiled the accepted IR implementation and a bounded structural-cache /
  summary-only prototype. CPU affinity matters on this hybrid-core workstation;
  the earlier unpinned build timings do not establish an IR regression.
- The prototype passed stage1 and focused semantic tests, but isolated measurements
  found no useful speedup. Removed the entire compiler prototype and rebuilt to
  restore the accepted compiler. Compiler and bootstrap sources remain unchanged.
- Retained two tests for fresh callee-summary/mutator/path queries and revalidation
  of caller-mutated graphs. All 85 cases in the eight-module regression set passed
  with the restored compiler, including the existing 5,184 differential cases.
- Source edits and their reversions passed balance and syntax checks; compiler
  expansion used checkout-local target `C` after MCP's environment rejection.
  Builds waited for competing builders and used eight cores. Tests retained the
  memory/time bounds. No additional rebuild was done for the test-only changes.
- Added [performance notes](performance-notes.md) with measurements, a reproducible
  optimizer probe, rejected-prototype details, and artifact paths. On the measured
  compiler module, annotation optimization dominated; investigate it before adding
  graph caching or claiming a compiler-wide performance change.

## Annotation Block Lookup Normalization

- Profiling a separate native copy of the annotation optimizer isolated repeated
  block-name comparisons. `assoc` with `runtime-identifier=?` removed a predicate
  closure but remained slower than the original lookup: resolving runtime names
  inside every comparison outweighed that saving. Comparison-probe results agreed
  for all 18,059 queries; the rejected direct replacement also passed 85 cases.
- `optimize-match-block` now computes an ordered alist of runtime names once per
  invocation and uses `agetq` with `identifier-symbol` for queries. Candidate lists
  are fixed during that invocation. This preserves first-match ordering and runtime
  aliases, without any persistent cache or cached type/flow facts.
- Added four focused tests for lexical hygiene, aliases/duplicates, missing targets,
  independent candidate sets, and nonlinear-block behavior. Compiler/test edits
  passed balance and syntax checks; compiler expansion used the checkout-local
  target-`C` fallback for the MCP environment mismatch.
- Eight-core stage1 and the clean rebootstrap/boot-clean/stage0/stage1/stdlib/tools
  gate passed. Every build checked for competing builders first. All 89 cases in
  the nine-module regression set passed under the memory/time bounds; harness
  output and process statuses were inspected. No test-only rebuild was needed.
- Pinned optimizer-only median on `optimize-ann.ss` fell from 1.796s to 1.289s after
  the clean bootstrap, approximately 28%, with allocation essentially unchanged.
  This is a self-compilation workload measurement, not a distribution-wide claim.
  Details and artifacts are in [performance notes](performance-notes.md).
- Source/tests/notes and 69 regenerated bootstrap files are committed separately.
  No module inventories changed. Full-distribution tests and libgerbil remain
  outside the completed validation.

## Annotation Raw Substitution Reuse

- With the lookup fix active, the instrumented probe found 12,918 of 14,340
  parameterized inlinings repeated the last arguments for the same block. Only
  444 were identity substitutions, so retaining the last raw substitution was
  the useful target rather than a separate identity-only shortcut.
- Added an invocation-local, identity-keyed table retaining one raw substituted
  body per used candidate block. Argument identifiers must match element-wise by
  `eq?`; changed arguments replace the entry. Empty formals retain their existing
  direct-body fast path. This is not the discarded general IR cache.
- Candidate bodies and binding context are fixed during this invocation. The
  subsequent branch-sensitive `optimize-e` / `optimize-f` work always runs afresh;
  no optimized body, runtime value, path fact, or procedure summary is cached.
  Retention is one additional raw body per used block, not an absolute byte cap.
- Added six cases covering branch-fact isolation, argument changes, hygienically
  distinct actuals, distinct callees, assignments, and mutation between separate
  invocations. All ten focused annotation cases passed, then all 95 cases across
  ten regression modules passed after the clean bootstrap gate.
- Stage1 and sequential rebootstrap/boot-clean/stage0/stage1/stdlib/tools builds
  passed with eight cores and competing-builder checks before every build.
  Balance/syntax checks passed (checkout-local target `C` for compiler expansion),
  and high-severity source/test scans found no issues. No test-only rebuild was
  performed. Status files and harness output were both inspected.
- Pinned post-bootstrap optimizer median on `optimize-ann.ss` fell from 1.289s to
  0.831s, about 36%, with allocation falling from 496.2 MB to 431.0 MB. `gxpkg` stayed
  around 0.09s and 89.64 MB. Whole-probe RSS remained roughly unchanged; this is not
  an isolated optimizer peak-memory measurement or a distribution-wide gain.
  See [performance notes](performance-notes.md) for methodology and artifacts.
- Source/tests/notes and 69 regenerated bootstrap files are committed separately.
  No inventories changed; full-distribution tests and libgerbil remain unrun.

## Increment 7: Experimental Whole-Bundle Value Routes

- Baseline: source `0e96d3b1`, bootstrap `8312c66a`. Resumed IR development after
  the measured annotation optimizations rather than adding speculative caches.
- Added an opt-in result-routing view in `compiler/optimize-flow`: opaque bundle
  producers, guarded logical joins, explicit discards, and a returned bundle ID.
  Zero/multiple values remain whole bundles. There are no new temporaries,
  closures, individual-value definitions, arity inference, or SSA claims.
- A tail conditional has a logical join without inventing a physical continuation.
  Nested arm results feed their parent join before the enclosing nonfinal result
  is discarded. Abort resumes retain syntax but never supply normal result inputs.
- The representation records potential structural routes. An opaque producer is
  not proof of normal completion; current call-summary/abort analysis remains
  separate and unchanged. No inferred facts or call summaries are retained here.
- The verifier checks definitions by control origin and result uses by structured
  region. IDs can be renumbered and definitions reordered, but missing, duplicate,
  crossed, dangling, stale, and orphan routes are rejected. Checked contracts
  enforce record shapes; invariant violations use `CompilerBug`.
- Added `flow-values-test.ss` with eleven cases, including an independently checked
  nested-join/discard example, adversarial mutations, and 108 nested corpus shapes.
  Extended existing semantic round trips to direct/control-only/value-view modes,
  including native compilation, zero/multiple values, lexical locations, tail
  recursion, exceptions, cleanup, and continuation reentry. Source-origin checks
  also cover the value view.
- Source balance and syntax checks passed. MCP could not expand the compiler
  module because its default target was unsupported; explicit checkout-local
  target-`C` module expansion passed. Stage1 passed, followed by the sequential
  rebootstrap / boot-clean / stage0 / stage1 / stdlib / tools gate at eight cores.
  Competing builders were checked before builds; none were observed at the checks.
- All **106 cases across eleven modules** passed after the clean bootstrap, then
  passed again after the final test-only source-origin assertion. No product
  rebuild was done for test-only changes. Exit statuses, case counts, and harness
  diagnostics were inspected. Tests used the 2 GiB cap and 300-second timeout.
- High-severity scans were clean for the compiler and new test module. The existing
  native-test `process-status` call triggered a Qt-specific scanner rule; this
  harness runs non-Qt `gxi` processes, so the rule is inapplicable and the necessary
  child-status check was retained.
- Pinned post-bootstrap default optimizer medians were 0.828s / 431.2 MB on
  unchanged `optimize-ann.ss`, and 0.091s / 89.64 MB on `gxpkg`: comparable to the
  preceding 0.831s and 0.091s probes. These are limited regression probes, not a
  distribution-wide performance claim. The new view is not activated by normal
  optimization consumers.
- Source/tests/notes and the 70 regenerated bootstrap files form separate promotion
  units. No module inventories changed. Full-distribution tests and libgerbil
  remain unrun.
- [Representation and next boundary](flow-values.md): expose bundle consumption
  by binding forms and call operand sequencing before scalar/block-parameter SSA.
  Preserve lexical locations and arity-check placement at that boundary.

### Increment 7 Artifacts

- `/tmp/typed-gerbil/flow-values/expansion.log`, `stage1.{log,status}`.
- `flow-values/{tests,routes-tests,nested-tests,regressions}.log`: development gates.
- `flow-values/bootstrap.sh`, `bootstrap.log`, `bootstrap-*.{log,status}`:
  sequential clean gate and 106-case regression run.
- `flow-values/final-tests.{log,status}`: repeated 106-case gate after the final
  source-origin assertion.
- `/tmp/typed-gerbil/flow-profile/flow-values-{ann,gxpkg}-[123].log`: fresh-process,
  CPU-0-pinned, capped post-bootstrap optimizer probes.
